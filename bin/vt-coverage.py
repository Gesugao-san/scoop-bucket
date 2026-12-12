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


def coverage_color(report):
  if report['coverage_percent'] is None:
    return '#9f9f9f'
  if report['covered'] == report['total']:
    return '#1a7f37'
  percent = 100 * report['covered'] / report['total']
  if percent < 25:
    return '#d1242f'
  if percent < 50:
    return '#bc4c00'
  if percent < 75:
    return '#9a6700'
  return '#2e7d32'


def svg(report):
  percent = report['coverage_percent']
  message = 'unknown' if percent is None else f'{percent:.1f}%'
  if percent is not None and report['covered'] != report['total'] and message == '100.0%':
    message = '<100%'
  color = coverage_color(report)
  label = 'VT coverage'
  title = escape(f"{label}: {message} ({report['covered']}/{report['total']} known reports)")
  left = 96
  right = 12 + len(message) * 7
  width = left + right
  center = left + right / 2
  # Octicons mark-github-16, MIT, copyright GitHub Inc. See licenses/octicons.txt.
  mark = ('M6.766 11.328c-2.063-.25-3.516-1.734-3.516-3.656 0-.781.281-1.625.75-2.188'
          '-.203-.515-.172-1.609.063-2.062.625-.078 1.468.25 1.968.703.594-.187 1.219-.281 1.985-.281'
          '.765 0 1.39.094 1.953.265.484-.437 1.344-.765 1.969-.687.218.422.25 1.515.046 2.047'
          '.5.593.766 1.39.766 2.203 0 1.922-1.453 3.375-3.547 3.64.531.344.89 1.094.89 1.954'
          'v1.625c0 .468.391.734.86.547C13.781 14.359 16 11.53 16 8.03 16 3.61 12.406 0 7.984 0'
          ' 3.563 0 0 3.61 0 8.031a7.88 7.88 0 0 0 5.172 7.422c.422.156.828-.125.828-.547v-1.25'
          'c-.219.094-.5.156-.75.156-1.031 0-1.64-.562-2.078-1.609-.172-.422-.36-.672-.719-.719'
          '-.187-.015-.25-.093-.25-.187 0-.188.313-.328.625-.328.453 0 .844.281 1.25.86'
          '.313.452.64.655 1.031.655s.641-.14 1-.5c.266-.265.47-.5.657-.656')
  return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="20" role="img" '
          f'aria-label="{escape(label)}: {escape(message)}">\n'
          f'  <title>{title}</title>\n'
          '  <!-- GitHub Octicons mark, MIT; copyright (c) 2026 GitHub Inc. See licenses/octicons.txt. -->\n'
          f'  <clipPath id="r"><rect width="{width}" height="20" rx="3"/></clipPath>\n'
          '  <linearGradient id="s" x1="0%" y1="0%" x2="0%" y2="100%"><stop offset="0%" stop-color="#fff" stop-opacity=".18"/>'
          '<stop offset="100%" stop-color="#000" stop-opacity=".16"/></linearGradient>\n'
          '  <g clip-path="url(#r)">\n'
          f'    <rect width="{left}" height="20" fill="#1b1b1b"/>\n'
          f'    <rect x="{left}" width="{right}" height="20" fill="{color}"/>\n'
          f'    <rect width="{width}" height="20" fill="url(#s)"/>\n'
          '  </g>\n'
          f'  <path d="{mark}" transform="translate(5 3) scale(.875)" fill="#fff"/>\n'
          '  <g text-anchor="middle" font-family="Verdana,Geneva,DejaVu Sans,sans-serif" '
          'font-size="11" text-rendering="geometricPrecision">\n'
          f'    <text x="57" y="15" fill="#010101" fill-opacity=".3" aria-hidden="true">{label}</text>\n'
          f'    <text x="57" y="14" fill="#fff">{label}</text>\n'
          f'    <text x="{center:g}" y="15" fill="#010101" fill-opacity=".3" aria-hidden="true">{escape(message)}</text>\n'
          f'    <text x="{center:g}" y="14" fill="#fff">{escape(message)}</text>\n'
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
