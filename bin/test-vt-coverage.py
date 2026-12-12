#!/usr/bin/env python3
"""Offline tests for the coverage calculation and SVG rendering."""

from pathlib import Path
import runpy
import unittest
from xml.etree import ElementTree

vt = runpy.run_path(str(Path(__file__).with_name('vt-coverage.py')))
NOW = 1800000000
TTL = {'NO_DETECTIONS': 7 * 86400, 'DETECTED': 86400, 'NO_REPORT': 86400}


def entry(status, age=0):
  return {'checked_at': NOW - age, 'report': {'status': status}}


class CoverageTests(unittest.TestCase):
  def check(self, groups, cache):
    return vt['coverage'](groups, cache, TTL, NOW, 'snapshot')

  def test_unique_hashes_and_partial_run(self):
    groups = {'a': ['app1', 'app2'], 'b': ['app3'], 'c': ['app4'], 'd': ['app5'], 'e': ['app6']}
    result = self.check(groups, {'a': entry('NO_DETECTIONS'), 'b': entry('DETECTED', 86400),
                                 'c': entry('NO_REPORT'), 'z': entry('DETECTED')})
    self.assertEqual((result['total'], result['covered'], result['coverage_percent']), (5, 2, 40.0))
    self.assertEqual((result['fresh_reports'], result['stale_reports'], result['detected']), (1, 1, 1))
    self.assertEqual((result['no_report'], result['not_cached']), (1, 2))
    self.assertIn('40.0%', vt['svg'](result))
    ElementTree.fromstring(vt['svg'](result))

  def test_missing_cache_is_unknown(self):
    result = self.check({'a': ['app']}, {'old': entry('DETECTED')})
    self.assertIsNone(result['coverage_percent'])
    self.assertIn('unknown', vt['svg'](result))
    self.assertIsNone(self.check({}, {})['coverage_percent'])

  def test_no_report_is_zero_not_unknown(self):
    result = self.check({'a': ['app']}, {'a': entry('NO_REPORT', 86400)})
    self.assertEqual(result['coverage_percent'], 0.0)
    self.assertEqual(result['stale_no_report'], 1)

  def test_rounding_does_not_claim_full_coverage(self):
    result = {'total': 10000, 'covered': 9999, 'coverage_percent': 100.0}
    self.assertIn('&lt;100%', vt['svg'](result))
    ElementTree.fromstring(vt['svg'](result))


  def test_color_thresholds(self):
    for count, color in [(0, '#d1242f'), (24, '#d1242f'), (25, '#bc4c00'),
                         (49, '#bc4c00'), (50, '#9a6700'), (74, '#9a6700'),
                         (75, '#2e7d32'), (99, '#2e7d32'), (100, '#1a7f37')]:
      with self.subTest(count=count):
        report = {'total': 100, 'covered': count, 'coverage_percent': float(count)}
        self.assertEqual(vt['coverage_color'](report), color)
        self.assertIn(color, vt['svg'](report))
    self.assertEqual(vt['coverage_color']({'coverage_percent': None}), '#9f9f9f')
    self.assertEqual(vt['coverage_color']({'total': 10000, 'covered': 9999,
                                          'coverage_percent': 100.0}), '#2e7d32')

  def test_badge_gradient_is_vertical_and_contrasting(self):
    root = ElementTree.fromstring(vt['svg']({'total': 100, 'covered': 1, 'coverage_percent': 1.0}))
    ns = {'svg': 'http://www.w3.org/2000/svg'}
    gradient = root.find('svg:linearGradient', ns)
    self.assertEqual([gradient.get(k) for k in ('x1', 'y1', 'x2', 'y2')],
                     ['0%', '0%', '0%', '100%'])
    stops = gradient.findall('svg:stop', ns)
    self.assertEqual([s.get('stop-color') for s in stops], ['#fff', '#000'])
    self.assertEqual([s.get('offset') for s in stops], ['0%', '100%'])
    self.assertEqual([float(s.get('stop-opacity')) for s in stops], [.18, .16])
    overlay = root.find(".//svg:rect[@fill='url(#s)']", ns)
    self.assertEqual(int(overlay.get('x')) + int(overlay.get('width')), int(root.get('width')))
    self.assertEqual(overlay.get('height'), root.get('height'))

  def test_badge_label_background_matches_sample(self):
    root = ElementTree.fromstring(vt['svg']({'total': 100, 'covered': 1, 'coverage_percent': 1.0}))
    ns = {'svg': 'http://www.w3.org/2000/svg'}
    label = root.find(".//svg:g[@clip-path='url(#r)']/svg:rect", ns)
    self.assertEqual(label.get('fill'), 'url(#label)')
    gradient = root.find("svg:linearGradient[@id='label']", ns)
    self.assertEqual([s.get('stop-color') for s in gradient],
                     ['#434b51', '#33393e', '#262c31'])

  def test_badge_width_follows_message(self):
    short = ElementTree.fromstring(vt['svg']({'total': 100, 'covered': 1, 'coverage_percent': 1.0}))
    long = ElementTree.fromstring(vt['svg']({'total': 100, 'covered': 100, 'coverage_percent': 100.0}))
    self.assertEqual(short.attrib['height'], '20')
    self.assertLess(int(short.attrib['width']), int(long.attrib['width']))


if __name__ == '__main__':
  unittest.main()
