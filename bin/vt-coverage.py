#!/usr/bin/env python3
"""Publish VirusTotal coverage from the existing report cache, without API calls."""

import argparse
from collections import Counter
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import runpy
import time
from metric_badge import badge, ratio_color, ratio_message

ROOT = Path(__file__).resolve().parents[1]


def coverage(groups, cache, ttl, now, snapshot):
  counts = Counter()
  ages = Counter()
  checked = []
  analysis_dates = []
  for digest in groups:
    entry = cache.get(digest)
    if entry is None:
      counts['not_cached'] += 1
      continue
    report = entry['report']
    status = report['status']
    counts[status] += 1
    checked.append(entry['checked_at'])
    if now - entry['checked_at'] >= ttl[status]:
      ages[status] += 1
    if status in ('NO_DETECTIONS', 'DETECTED') and report.get('analysis_date'):
      analysis_dates.append(report['analysis_date'])
  total = len(groups)
  covered = counts['NO_DETECTIONS'] + counts['DETECTED']
  stale = ages['NO_DETECTIONS'] + ages['DETECTED']
  return {
    'source': 'SHA256SUMS', 'snapshot_sha256': snapshot,
    'total': total, 'covered': covered,
    'coverage_percent': round(100 * covered / total, 1) if total and checked else None,
    'fresh_reports': covered - stale, 'stale_reports': stale,
    'no_detections': counts['NO_DETECTIONS'], 'detected': counts['DETECTED'],
    'no_report': counts['NO_REPORT'], 'stale_no_report': ages['NO_REPORT'],
    'not_cached': counts['not_cached'],
    'last_lookup': datetime.fromtimestamp(max(checked), timezone.utc).isoformat() if checked else None,
    'oldest_analysis_date': min(analysis_dates, default=None),
    'newest_analysis_date': max(analysis_dates, default=None),
  }


def coverage_color(report):
  return ratio_color(report.get('covered'), report.get('total'), report['coverage_percent'])


def svg(report):
  message = ratio_message(report['covered'], report['total'], report['coverage_percent'])
  return badge('VT coverage', message, coverage_color(report),
               f"{report['covered']}/{report['total']} known reports", left=96)


def main():
  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument('--cache', type=Path, default=ROOT / '.cache/virustotal/reports.json')
  parser.add_argument('--sums', type=Path, default=ROOT / 'SHA256SUMS')
  parser.add_argument('--output-dir', type=Path, default=ROOT / 'misc/metrics')
  args = parser.parse_args()
  # Reuse the lookup tool's validation and deduplication; its main() is not run.
  vt = runpy.run_path(str(ROOT / 'bin/check-virustotal.py'))
  groups = vt['select_hashes'](args.sums, ['*'])
  cache = vt['load_cache'](args.cache)
  report = coverage(groups, cache, vt['CACHE_TTL'], time.time(),
                    hashlib.sha256(args.sums.read_bytes()).hexdigest())
  args.output_dir.mkdir(parents=True, exist_ok=True)
  (args.output_dir / 'vt-coverage.json').write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
  (args.output_dir / 'vt-coverage.svg').write_text(svg(report), encoding='utf-8')
  print(json.dumps(report, indent=2))


if __name__ == '__main__':
  main()
