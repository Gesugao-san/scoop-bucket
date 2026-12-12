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


if __name__ == '__main__':
  unittest.main()
