#!/usr/bin/env python3
"""Offline regression tests for manifest statistics."""

import json
from pathlib import Path
import runpy
import tempfile
import unittest
from xml.etree import ElementTree

stats = runpy.run_path(str(Path(__file__).with_name('bucket-statistics.py')))


class StatisticsTests(unittest.TestCase):
  def test_counts_and_aliases(self):
    with tempfile.TemporaryDirectory() as directory:
      bucket = Path(directory) / 'bucket'
      bucket.mkdir()
      samples = {
        'A': {'checkver': 'github', 'autoupdate': {'url': 'https://example.org/$version.zip'}},
        'B': {'checkver': {'url': 'https://example.org'}, 'depends': 'gesu/A'},
        'C': {'checkver': '', 'autoupdate': {'url': 'x'}},
        'D': {'url': 'https://raw.githubusercontent.com/ges4/bucket/' + 'a' * 40 + '/LICENSE', 'depends': 'gesu/A'},
      }
      for name, manifest in samples.items():
        (bucket / f'{name}.json').write_text(json.dumps(manifest), encoding='utf-8')
      report = stats['calculate'](bucket)
      self.assertEqual([report[k] for k in ('manifests', 'aliases', 'eligible', 'checkver', 'autoupdate')], [4, 1, 3, 2, 1])
      self.assertEqual(report['checkver_percent'], 66.7)
      self.assertEqual(report['autoupdate_percent'], 33.3)
      self.assertEqual(report['alias_names'], ['D'])
      self.assertEqual(report['missing_autoupdate'], ['B', 'C'])
      self.assertEqual(report, stats['calculate'](bucket))
      for svg in stats['badges'](report).values():
        ElementTree.fromstring(svg)

  def test_empty_and_invalid_input(self):
    with tempfile.TemporaryDirectory() as directory:
      bucket = Path(directory)
      with self.assertRaises(ValueError):
        stats['calculate'](bucket)
      (bucket / 'bad.json').write_text('[]', encoding='utf-8')
      with self.assertRaises(ValueError):
        stats['calculate'](bucket)

  def test_no_eligible_packages(self):
    with tempfile.TemporaryDirectory() as directory:
      bucket = Path(directory)
      (bucket / 'alias.json').write_text(json.dumps({'depends': 'gesu/A', 'url': 'https://raw.githubusercontent.com/ges4/bucket/' + 'a' * 40 + '/LICENSE'}), encoding='utf-8')
      report = stats['calculate'](bucket)
      self.assertIsNone(report['autoupdate_percent'])
      self.assertIn('unknown', stats['badges'](report)['autoupdate'])


if __name__ == '__main__':
  unittest.main()
