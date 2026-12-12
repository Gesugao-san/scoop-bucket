#!/usr/bin/env python3
"""Look up existing VirusTotal reports for the bucket's SHA256SUMS snapshot.

Uses only the standard library. Never downloads, uploads or executes packages.
Set VIRUSTOTAL_API_KEY in the environment. Public API limits: 4/min, 500/day.
"""

import argparse
from collections import Counter
from datetime import datetime, timezone
from fnmatch import fnmatchcase
import json
import os
from pathlib import Path
import re
import sys
import time
from urllib.error import HTTPError, URLError
from urllib.request import HTTPRedirectHandler, Request, build_opener

ROOT = Path(__file__).resolve().parents[1]
API = 'https://www.virustotal.com/api/v3/files/'
GUI = 'https://www.virustotal.com/gui/file/'
CACHE_TTL = {'NO_DETECTIONS': 7 * 86400, 'DETECTED': 86400, 'NO_REPORT': 86400}


class NoRedirect(HTTPRedirectHandler):
  """Do not forward the API key to a redirected host."""

  def redirect_request(self, *args, **kwargs):
    return None


def select_hashes(path, patterns):
  groups = {}
  for line in path.read_text(encoding='utf-8-sig').splitlines():
    if not line.strip():
      continue
    match = re.fullmatch(r'([0-9a-fA-F]{64})  (.+)', line)
    if not match:
      raise ValueError('Malformed SHA256SUMS entry')
    digest, name = match.groups()
    app = name.split('/', 1)[0].split('@', 1)[0]
    if any(fnmatchcase(app.casefold(), pattern.casefold()) for pattern in patterns):
      groups.setdefault(digest.lower(), []).append(name)
  return groups


def lookup(opener, key, digest):
  request = Request(API + digest, headers={'x-apikey': key, 'Accept': 'application/json'})
  try:
    with opener.open(request, timeout=30) as response:
      attrs = json.load(response)['data']['attributes']
    stats = attrs.get('last_analysis_stats') or {}
    if attrs.get('sha256', '').lower() != digest:
      return {'status': 'ERROR', 'note': 'Report SHA256 mismatch'}, False
    if not all(type(stats.get(k)) is int and stats[k] >= 0
               for k in ('malicious', 'suspicious', 'undetected', 'harmless')):
      return {'status': 'INCOMPLETE', 'note': 'No usable analysis statistics'}, False
    analyzed = sum(stats[k] for k in ('malicious', 'suspicious', 'undetected', 'harmless'))
    date = attrs.get('last_analysis_date')
    status = ('DETECTED' if stats['malicious'] or stats['suspicious'] else
              'NO_DETECTIONS' if analyzed and date else 'INCOMPLETE')
    return {'status': status, 'stats': stats,
            'analysis_date': datetime.fromtimestamp(date, timezone.utc).isoformat() if date else None}, False
  except HTTPError as exc:
    if exc.code == 404:
      return {'status': 'NO_REPORT'}, False
    return {'status': 'ERROR', 'note': f'HTTP {exc.code}'}, exc.code in (401, 403, 429)
  except (URLError, TimeoutError, ValueError, KeyError, TypeError, AttributeError, OSError):
    return {'status': 'ERROR', 'note': 'Request or report parsing failed'}, False


def load_cache(path):
  if path is None or not path.exists():
    return {}
  try:
    data = json.loads(path.read_text(encoding='utf-8'))
    if data['version'] != 1 or not isinstance(data['reports'], dict):
      raise ValueError('Unsupported cache format')
    cache = {}
    for digest, entry in data['reports'].items():
      if not re.fullmatch(r'[0-9a-f]{64}', digest) or not isinstance(entry, dict):
        continue
      checked = entry.get('checked_at')
      report = entry.get('report')
      if type(checked) is not int or not 0 < checked <= time.time():
        continue
      if not isinstance(report, dict) or report.get('status') not in CACHE_TTL:
        continue
      if report['status'] != 'NO_REPORT':
        stats = report.get('stats')
        if not isinstance(stats, dict) or not all(type(stats.get(k)) is int and stats[k] >= 0
                                                for k in ('malicious', 'suspicious', 'undetected', 'harmless')):
          continue
        detected = bool(stats['malicious'] or stats['suspicious'])
        if detected != (report['status'] == 'DETECTED'):
          continue
        if not detected and (not (stats['undetected'] or stats['harmless']) or not report.get('analysis_date')):
          continue
      cache[digest] = {'checked_at': checked, 'report': {k: report[k] for k in
                       ('status', 'stats', 'analysis_date') if k in report}}
    return cache
  except (OSError, ValueError, KeyError, TypeError, AttributeError):
    print('Warning: unreadable VirusTotal cache; starting empty.', file=sys.stderr)
    return {}


def save_cache(path, cache):
  if path is None:
    return
  path.parent.mkdir(parents=True, exist_ok=True)
  temporary = path.with_suffix(path.suffix + '.tmp')
  temporary.write_text(json.dumps({'version': 1, 'reports': cache}, indent=2) + '\n', encoding='utf-8')
  temporary.replace(path)


def run(groups, key, limit, opener, sleep=time.sleep, *, cache=None, cache_path=None, refresh=False):
  cache = {} if cache is None else cache
  results = []
  stop = False
  requests = 0
  now = time.time()

  def fresh(digest):
    entry = cache.get(digest)
    return (not refresh and entry is not None and
            0 <= now - entry['checked_at'] < CACHE_TTL[entry['report']['status']])

  # New hashes first, then oldest expired reports, then fresh cache hits.
  def priority(digest):
    if digest not in cache:
      return (0, 0)
    return (2 if fresh(digest) else 1, cache[digest]['checked_at'])

  for digest in sorted(groups, key=priority):
    names = groups[digest]
    checked = None
    if fresh(digest):
      report = cache[digest]['report']
      checked = cache[digest]['checked_at']
      source = 'cache'
    elif stop or requests >= limit:
      report = {'status': 'NOT_CHECKED', 'note': 'API stopped or request limit reached'}
      source = 'none'
    else:
      if requests:
        sleep(16)
      report, stop = lookup(opener, key, digest)
      requests += 1
      checked = int(time.time())
      source = 'api'
      if report['status'] in CACHE_TTL:
        cache[digest] = {'checked_at': checked, 'report': report}
        # Preserve successful lookups even when the run later fails or is interrupted.
        save_cache(cache_path, cache)
    row = {'sha256': digest, 'files': names, 'url': GUI + digest, 'source': source,
           'checked_at': datetime.fromtimestamp(checked, timezone.utc).isoformat() if checked else None,
           **report}
    results.append(row)
    print(f"{row['status']} [{source}]: {', '.join(names)} | {row['url']}", flush=True)
    if row['status'] == 'NO_REPORT' and os.environ.get('GITHUB_ACTIONS') == 'true':
      message = f"No VirusTotal report for {', '.join(names)} | {row['url']}"
      message = message.replace('%', '%25').replace('\r', '%0D').replace('\n', '%0A')
      print(f'::warning title=VirusTotal report unavailable::{message}', flush=True)
  return results


def exit_code(results):
  """Unknown hashes are warnings; detections and failed checks remain errors."""
  return 0 if results and all(row['status'] in ('NO_DETECTIONS', 'NO_REPORT')
                              for row in results) else 1


def main():
  parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
  parser.add_argument('--app', default='*', help='Comma-separated manifest names or wildcards')
  parser.add_argument('--max-requests', type=int, default=480)
  parser.add_argument('--output', type=Path, default=Path('virustotal-results.json'))
  parser.add_argument('--cache', type=Path, help='Optional persistent JSON report cache')
  parser.add_argument('--refresh', action='store_true', help='Ignore cache freshness for selected hashes')
  args = parser.parse_args()
  if not 1 <= args.max_requests <= 480:
    parser.error('--max-requests must be between 1 and 480')
  patterns = [p.strip() for p in args.app.split(',') if p.strip()]
  if not patterns:
    parser.error('--app must select at least one package')
  key = os.environ.get('VIRUSTOTAL_API_KEY', '').strip()
  if not key:
    print('VIRUSTOTAL_API_KEY is missing; configure the repository secret.', file=sys.stderr)
    return 2
  groups = select_hashes(ROOT / 'SHA256SUMS', patterns)
  if not groups:
    print('No matching SHA256SUMS entries.', file=sys.stderr)
    return 2
  cache = load_cache(args.cache)
  results = run(groups, key, args.max_requests, build_opener(NoRedirect()),
                cache=cache, cache_path=args.cache, refresh=args.refresh)
  sources = Counter(row['source'] for row in results)
  counts = Counter(row['status'] for row in results)
  args.output.write_text(json.dumps({'source': 'SHA256SUMS', 'results': results, 'counts': counts, 'sources': sources}, indent=2) + '\n', encoding='utf-8')
  summary = ['## VirusTotal report lookup', '', f'Unique hashes: {len(results)}',
             f"API requests: {sources['api']}", f"Cache hits: {sources['cache']}",
             f"Not queried: {sources['none']}", '']
  summary.extend(f'- {status}: {count}' for status, count in sorted(counts.items()))
  if counts['NO_REPORT']:
    summary.extend(['', f"Warning: {counts['NO_REPORT']} unique hash(es) have no VirusTotal report.",
                    'These files are unknown, not cleared by the check.'])
  summary.extend(['', 'No file uploads or new scans. No detections does not prove safety.', ''])
  print('\n'.join(summary))
  if os.environ.get('GITHUB_STEP_SUMMARY'):
    with open(os.environ['GITHUB_STEP_SUMMARY'], 'a', encoding='utf-8') as stream:
      stream.write('\n'.join(summary))
  return exit_code(results)


if __name__ == '__main__':
  sys.exit(main())
