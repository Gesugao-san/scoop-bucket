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


def run(groups, key, limit, opener, sleep=time.sleep):
  results = []
  stop = False
  requests = 0
  for digest, names in groups.items():
    if stop or requests >= limit:
      report = {'status': 'NOT_CHECKED', 'note': 'API stopped or request limit reached'}
    else:
      if requests:
        sleep(16)
      report, stop = lookup(opener, key, digest)
      requests += 1
    row = {'sha256': digest, 'files': names, 'url': GUI + digest, **report}
    results.append(row)
    print(f"{row['status']}: {', '.join(names)} | {row['url']}", flush=True)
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
  results = run(groups, key, args.max_requests, build_opener(NoRedirect()))
  counts = Counter(row['status'] for row in results)
  args.output.write_text(json.dumps({'source': 'SHA256SUMS', 'results': results, 'counts': counts}, indent=2) + '\n', encoding='utf-8')
  summary = ['## VirusTotal report lookup', '', f'Unique hashes: {len(results)}', '']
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
