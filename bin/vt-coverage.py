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
from xml.sax.saxutils import escape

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


def svg(report):
  percent = report['coverage_percent']
  message = 'unknown' if percent is None else f'{percent:.1f}%'
  if percent is not None and report['covered'] != report['total'] and message == '100.0%':
    message = '<100%'
  color = '#9f9f9f' if percent is None else '#007ec6'
  label = 'VT coverage'
  title = escape(f"{label}: {message} ({report['covered']}/{report['total']} known reports)")
  # Blue denotes coverage, not a clean verdict.
  return (f'<svg xmlns="http://www.w3.org/2000/svg" width="145" height="20" role="img" '
          f'aria-label="{escape(label)}: {escape(message)}">\n'
          f'  <title>{title}</title>\n'
          '  <rect width="145" height="20" rx="3" fill="#555"/>\n'
          f'  <path d="M83 0h59a3 3 0 0 1 3 3v14a3 3 0 0 1-3 3H83z" fill="{color}"/>\n'
          '  <g fill="#fff" text-anchor="middle" font-family="Verdana,DejaVu Sans,sans-serif" font-size="11">\n'
          f'    <text x="41.5" y="14">{label}</text>\n'
          f'    <text x="114" y="14">{escape(message)}</text>\n'
          '  </g>\n</svg>\n')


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
