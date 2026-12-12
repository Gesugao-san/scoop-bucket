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
import subprocess
import sys
import time
from urllib.error import HTTPError, URLError
from urllib.parse import quote
from urllib.request import HTTPRedirectHandler, Request, build_opener

ROOT = Path(__file__).resolve().parents[1]
API = 'https://www.virustotal.com/api/v3/files/'
GUI = 'https://www.virustotal.com/gui/file/'
CACHE_TTL = {'NO_DETECTIONS': 7 * 86400, 'DETECTED': 86400, 'NO_REPORT': 86400}
TIER_RANK = {'frequent': 0, 'daily': 1, 'eol': 2}
QUOTA_API = 'https://www.virustotal.com/api/v3/users/'
QUOTA_RESERVE = 20
QUOTA_INTERVAL = 20


class NoRedirect(HTTPRedirectHandler):
  """Do not forward the API key to a redirected host."""

  def redirect_request(self, *args, **kwargs):
    return None


def app_name(name):
  return name.split('/', 1)[0].split('@', 1)[0].casefold()


def parse_tiers(data):
  if not isinstance(data, list) or not data:
    raise ValueError('Watch-Tiers returned no manifest classifications')
  tiers = {}
  for row in data:
    if not isinstance(row, dict):
      raise ValueError('Invalid tier record')
    name, tier = row.get('Name'), row.get('Tier')
    if not isinstance(name, str) or not name or not isinstance(tier, str) or tier.casefold() not in TIER_RANK:
      raise ValueError('Invalid manifest name or tier')
    name = name.casefold()
    if name in tiers:
      raise ValueError(f'Duplicate tier for {name}')
    tiers[name] = tier.casefold()
  return tiers


def get_tiers():
  shallow = subprocess.run(['git', 'rev-parse', '--is-shallow-repository'], cwd=ROOT,
                           check=True, capture_output=True, text=True)
  if shallow.stdout.strip() != 'false':
    raise ValueError('Tier classification requires full git history')
  command = "$ErrorActionPreference = 'Stop'; ConvertTo-Json -InputObject @(& './bin/Watch-Tiers.ps1' -Show | Select-Object Name,Tier) -Compress"
  result = subprocess.run(['pwsh', '-NoLogo', '-NoProfile', '-NonInteractive', '-Command', command],
                          cwd=ROOT, check=True, capture_output=True, encoding='utf-8')
  return parse_tiers(json.loads(result.stdout))


def select_hashes(path, patterns, *, tiers=None, tier='all'):
  groups = {}
  for line in path.read_text(encoding='utf-8-sig').splitlines():
    if not line.strip():
      continue
    match = re.fullmatch(r'([0-9a-fA-F]{64})  (.+)', line)
    if not match:
      raise ValueError('Malformed SHA256SUMS entry')
    digest, name = match.groups()
    app = app_name(name)
    if not any(fnmatchcase(app, pattern.casefold()) for pattern in patterns):
      continue
    if tiers is not None and app not in tiers:
      raise ValueError(f'No tier for {app}; update SHA256SUMS and check the tier list')
    if tier != 'all' and (tiers is None or tiers[app] != tier):
      continue
    groups.setdefault(digest.lower(), []).append(name)
  return groups


def current_hashes(path, bucket, patterns, tiers, tier):
  """Skip stale or missing index entries without downloading any files."""
  indexed = select_hashes(path, patterns)
  files = {f.stem.casefold(): f for f in bucket.glob('*.json')}
  selected = {name for name, value in tiers.items()
              if (tier == 'all' or value == tier)
              and any(fnmatchcase(name, pattern.casefold()) for pattern in patterns)}
  by_app = {name: [] for name in selected}
  for digest, names in indexed.items():
    for name in names:
      app = app_name(name)
      if app in by_app:
        by_app[app].append((digest, name))

  groups = {}
  issues = {}
  for app, entries in sorted(by_app.items()):
    try:
      manifest = json.loads(files[app].read_text(encoding='utf-8-sig'))
      version = str(manifest['version'])
      counts = Counter()
      expected = Counter()
      nodes = [('', manifest), *manifest.get('architecture', {}).items()]
      for arch, node in nodes:
        if 'url' not in node or 'hash' not in node:
          continue
        urls, hashes = node['url'], node['hash']
        urls = urls if isinstance(urls, list) else [urls]
        hashes = hashes if isinstance(hashes, list) else [hashes]
        for digest in hashes[:len(urls)]:
          if not digest:
            continue
          counts[arch] += 1
          value = digest.lower().removeprefix('sha256:')
          if re.fullmatch(r'[0-9a-f]{64}', value):
            expected[arch, value] += 1
      actual_counts = Counter()
      actual = Counter()
      for digest, name in entries:
        prefix, _, filename = name.partition('/')
        if prefix.partition('@')[2] != version:
          raise ValueError('Indexed version differs from manifest')
        first, sep, _ = filename.partition('/')
        arch = first if sep and first in ('32bit', '64bit', 'arm64') else ''
        actual_counts[arch] += 1
        actual[arch, digest] += 1
      if counts != actual_counts or expected - actual:
        raise ValueError('Indexed file counts or manifest SHA-256 hashes differ')
      # Non-SHA-256 entries can only be checked for version and count offline.
      for digest, name in entries:
        groups.setdefault(digest, []).append(name)
    except (OSError, ValueError, KeyError, TypeError, AttributeError) as exc:
      issues[app] = str(exc)
  return groups, issues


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


def quota_snapshot(payload):
  """Keep only numeric allowance and usage fields, never account identifiers."""
  data = payload['data']
  snapshot = {}
  for period in ('daily', 'monthly', 'hourly'):
    scopes = data.get(f'api_requests_{period}')
    if scopes is None and period == 'hourly':
      continue
    if not isinstance(scopes, dict):
      raise ValueError('Missing quota period')
    for scope in ('user', 'group'):
      entry = scopes.get(scope)
      if entry is None:
        continue
      allowed, used = entry['allowed'], entry['used']
      if any(type(n) is not int or n < 0 for n in (allowed, used)):
        raise ValueError('Invalid quota counters')
      snapshot[f'{period}_{scope}'] = {'allowed': allowed, 'used': used}
    if not any(k.startswith(period + '_') for k in snapshot):
      raise ValueError('Missing quota counters')
  return snapshot


def fetch_quota(opener, key, user_id=None):
  # The documented endpoint accepts the API key as an ID. Never log the URL.
  url = QUOTA_API + quote(user_id or key, safe='') + '/overall_quotas'
  request = Request(url, headers={'x-apikey': key, 'Accept': 'application/json'})
  try:
    with opener.open(request, timeout=30) as response:
      return quota_snapshot(json.load(response))
  except HTTPError as exc:
    raise ValueError(f'Quota lookup failed: HTTP {exc.code}') from None
  except (OSError, ValueError, KeyError, TypeError, AttributeError):
    raise ValueError('Quota lookup or parsing failed') from None


class QuotaBudget:
  """Conservative per-run budget based on current server-side counters."""

  def __init__(self):
    self.remaining = None
    self.checks = 0
    self.snapshot = {}
    self.error = None

  def update(self, opener, key, user_id=None):
    self.checks += 1
    try:
      self.snapshot = fetch_quota(opener, key, user_id)
      available = min(max(0, v['allowed'] - v['used'] -
                          (QUOTA_RESERVE if k.startswith(('daily_', 'monthly_')) else 0))
                      for k, v in self.snapshot.items())
      # Do not regain budget from delayed counters or a reset during this run.
      self.remaining = available if self.remaining is None else min(self.remaining, available)
    except ValueError as exc:
      self.error = str(exc)
      self.remaining = 0

  def report(self):
    return {'checks': self.checks, 'reserve': QUOTA_RESERVE, 'snapshot': self.snapshot,
            'remaining_budget': self.remaining, 'error': self.error}


def run(groups, key, limit, opener, sleep=time.sleep, *, cache=None, cache_path=None, refresh=False, tiers=None, quota=None, user_id=None):
  cache = {} if cache is None else cache
  results = []
  stop = False
  requests = 0
  now = time.time()
  network_calls = 0

  def pace():
    nonlocal network_calls
    if network_calls:
      sleep(16)
    network_calls += 1

  def fresh(digest):
    entry = cache.get(digest)
    return (not refresh and entry is not None and
            0 <= now - entry['checked_at'] < CACHE_TTL[entry['report']['status']])

  def rank(digest):
    if tiers is None:
      return 0
    return min(TIER_RANK[tiers[app_name(name)]] for name in groups[digest])

  # New hashes, expired detections, expired unknowns, then other expired reports.
  # Within each class use the highest selected package tier, then oldest lookup.
  def priority(digest):
    if digest not in cache:
      return (0, rank(digest), 0)
    entry = cache[digest]
    category = (4 if fresh(digest) else
                1 if entry['report']['status'] == 'DETECTED' else
                2 if entry['report']['status'] == 'NO_REPORT' else 3)
    return (category, rank(digest), entry['checked_at'])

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
      if quota is not None and quota.remaining != 0 and requests % QUOTA_INTERVAL == 0:
        pace()
        quota.update(opener, key, user_id)
      if quota is not None and quota.remaining == 0:
        report = {'status': 'NOT_CHECKED', 'note': quota.error or 'Shared quota reserve reached'}
        source = 'none'
      else:
        pace()
        if quota is not None:
          quota.remaining -= 1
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
    if tiers is not None:
      row['tiers'] = sorted({tiers[app_name(name)] for name in names}, key=TIER_RANK.__getitem__)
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
  parser.add_argument('--tier', choices=('all', *TIER_RANK), help='Use Excavator tiers (requires pwsh and full git history)')
  parser.add_argument('--max-requests', type=int, default=480)
  parser.add_argument('--output', type=Path, default=Path('virustotal-results.json'))
  parser.add_argument('--cache', type=Path, help='Optional persistent JSON report cache')
  parser.add_argument('--refresh', action='store_true', help='Ignore cache freshness for selected hashes')
  parser.add_argument('--validate-index', action='store_true', help='Skip stale or missing manifest index entries')
  args = parser.parse_args()
  if not 1 <= args.max_requests <= 480:
    parser.error('--max-requests must be between 1 and 480')
  patterns = [p.strip() for p in args.app.split(',') if p.strip()]
  if not patterns:
    parser.error('--app must select at least one package')
  if args.validate_index and args.tier is None:
    parser.error('--validate-index requires --tier')
  key = os.environ.get('VIRUSTOTAL_API_KEY', '').strip()
  if not key:
    print('VIRUSTOTAL_API_KEY is missing; configure the repository secret.', file=sys.stderr)
    return 2
  issues = {}
  try:
    tiers = get_tiers() if args.tier is not None else None
    if args.validate_index:
      groups, issues = current_hashes(ROOT / 'SHA256SUMS', ROOT / 'bucket', patterns, tiers, args.tier)
    else:
      groups = select_hashes(ROOT / 'SHA256SUMS', patterns, tiers=tiers, tier=args.tier or 'all')
  except (OSError, ValueError, subprocess.SubprocessError) as exc:
    print(f'Tier or hash selection failed: {exc}', file=sys.stderr)
    return 2
  if not groups and not args.validate_index:
    print('No matching SHA256SUMS entries for the selected app and tier.', file=sys.stderr)
    return 2
  cache = load_cache(args.cache)
  quota = QuotaBudget()
  results = run(groups, key, args.max_requests, build_opener(NoRedirect()),
                cache=cache, cache_path=args.cache, refresh=args.refresh, tiers=tiers,
                quota=quota, user_id=os.environ.get('VIRUSTOTAL_USER_ID', '').strip() or None)
  sources = Counter(row['source'] for row in results)
  counts = Counter(row['status'] for row in results)
  args.output.write_text(json.dumps({'source': 'SHA256SUMS', 'tier': args.tier, 'results': results, 'counts': counts, 'sources': sources, 'quota': quota.report(), 'index_issues': issues}, indent=2) + '\n', encoding='utf-8')
  summary = ['## VirusTotal report lookup', '', f"Tier: {args.tier or 'unclassified'}", f'Unique hashes: {len(results)}',
             f"API requests: {sources['api']}", f"Cache hits: {sources['cache']}",
             f"Not queried: {sources['none']}", '']
  if args.validate_index:
    summary.extend([f'Index issues: {len(issues)}', ''])
    summary.extend(f'- {app}: {note}' for app, note in sorted(issues.items()))
    if issues:
      summary.extend(['', 'Affected packages were skipped; refresh SHA256SUMS before retrying.', ''])
    if not groups and not issues:
      summary.extend(['No indexed files in this tier.', ''])
  summary.extend([f'Quota checks: {quota.checks}', f'Request reserve: {QUOTA_RESERVE}'])
  if quota.snapshot:
    summary.extend(f'- {k}: {v["used"]}/{v["allowed"]} used at last quota check'
                   for k, v in sorted(quota.snapshot.items()))
  if quota.remaining is not None:
    summary.append(f'Conservative remaining budget: {quota.remaining}')
  if quota.error:
    summary.append(f'Quota error: {quota.error}')
  summary.append('')
  summary.extend(f'- {status}: {count}' for status, count in sorted(counts.items()))
  if counts['NO_REPORT']:
    summary.extend(['', f"Warning: {counts['NO_REPORT']} unique hash(es) have no VirusTotal report.",
                    'These files are unknown, not cleared by the check.'])
  summary.extend(['', 'No file uploads or new scans. No detections does not prove safety.', ''])
  print('\n'.join(summary))
  if os.environ.get('GITHUB_STEP_SUMMARY'):
    with open(os.environ['GITHUB_STEP_SUMMARY'], 'a', encoding='utf-8') as stream:
      stream.write('\n'.join(summary))
  if issues:
    return 1
  return exit_code(results) if results else 0


if __name__ == '__main__':
  sys.exit(main())
