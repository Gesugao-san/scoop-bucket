#!/usr/bin/env python3
"""Offline licence-policy regression tests."""

import unittest
from license_metrics import classify_license, summarize_licenses


class LicenseTests(unittest.TestCase):
  def test_free_licenses(self):
    for identifier in ('MIT', 'GPL-3.0-only', 'Apache-2.0', 'PSF-2.0', 'WTFPL', 'mit'):
      with self.subTest(identifier=identifier):
        self.assertEqual(classify_license(identifier), 'floss')
        self.assertEqual(classify_license({'identifier': identifier, 'url': 'https://example.org/license'}), 'floss')

  def test_explicit_nonfree_labels(self):
    for identifier in ('Freeware', 'Proprietary', 'All Rights Reserved'):
      self.assertEqual(classify_license(identifier), 'proprietary')
    for identifier in ('SSPL-1.0', 'BUSL-1.1', 'Elastic-2.0', 'Source Available'):
      self.assertEqual(classify_license(identifier), 'source_available')

  def test_expressions_are_conservative(self):
    for expression in ('MIT OR Apache-2.0', '(MIT AND GPL-3.0-only) OR BSD-3-Clause'):
      self.assertEqual(classify_license(expression), 'floss')
    for expression in ('MIT AND Proprietary', 'MIT OR SSPL-1.0', 'Mixed'):
      self.assertEqual(classify_license(expression), 'mixed')
    for expression in ('MIT OR LicenseRef-Unreviewed', 'GPL-2.0-only WITH Unknown-exception',
                       'MIT AND', '(MIT OR Apache-2.0', 'MIT Apache-2.0', 'MIT / GPL-3.0-only'):
      self.assertEqual(classify_license(expression), 'unknown')

  def test_unknown_is_not_proprietary(self):
    for value in (None, '', 'Unknown', 'LicenseRef-NetTime', 'CC-BY-NC-4.0',
                  {'url': 'https://example.org/MIT'}, ['MIT'], 'some GPL-looking text'):
      self.assertEqual(classify_license(value), 'unknown')

  def test_complete_breakdown(self):
    report = summarize_licenses({'A': {'license': 'MIT'}, 'B': {'license': 'Freeware'},
                                 'C': {'license': 'BUSL-1.1'}, 'D': {'license': 'MIT AND Proprietary'},
                                 'E': {}})
    self.assertEqual([report[k] for k in ('floss', 'proprietary', 'source_available', 'mixed', 'unknown')], [1, 1, 1, 1, 1])
    self.assertEqual(report['floss_percent'], 20.0)
    self.assertEqual(report['unknown_names'], ['E'])
    self.assertIsNone(summarize_licenses({})['floss_percent'])


if __name__ == '__main__':
  unittest.main()
