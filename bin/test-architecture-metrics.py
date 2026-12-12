#!/usr/bin/env python3
"""Offline tests for declared architecture metrics."""

import unittest
from architecture_metrics import classify_architectures, summarize_architectures


class ArchitectureTests(unittest.TestCase):
  def test_explicit_downloads(self):
    manifest = {'architecture': {'32bit': {'url': 'https://example.org/x86.zip'},
                                 'arm64': {'url': ['https://example.org/arm.zip']}}}
    self.assertEqual(classify_architectures(manifest),
                     {'x86': 'declared', 'x64': 'not_declared', 'arm64': 'declared'})

  def test_shared_download_is_not_native_support(self):
    manifest = {'url': 'https://example.org/app.zip'}
    self.assertEqual(set(classify_architectures(manifest).values()), {'unknown'})

  def test_explicit_override_and_shared_fallback(self):
    manifest = {'url': ['https://example.org/shared.zip'],
                'architecture': {'64bit': {'bin': 'app.exe'}, '32bit': {}}}
    self.assertEqual(classify_architectures(manifest),
                     {'x86': 'unknown', 'x64': 'declared', 'arm64': 'unknown'})

  def test_missing_and_invalid_urls(self):
    manifest = {'architecture': {'32bit': {'url': []}, '64bit': {'url': ['']},
                                 'arm64': {'url': 42}}}
    self.assertEqual(set(classify_architectures(manifest).values()), {'not_declared'})

  def test_overlapping_counts_and_complete_partitions(self):
    applications = {
      'A': {'architecture': {'32bit': {'url': 'x86.zip'}, '64bit': {'url': 'x64.zip'}}},
      'B': {'url': 'shared.zip'},
      'C': {'architecture': {'arm64': {'url': 'arm.zip'}}},
    }
    report = summarize_architectures(applications)
    self.assertEqual(report['x86']['declared_names'], ['A'])
    self.assertEqual(report['x64']['declared_names'], ['A'])
    self.assertEqual(report['arm64']['declared_names'], ['C'])
    for row in report.values():
      self.assertEqual(row['unknown_names'], ['B'])
      self.assertEqual(row['declared'] + row['unknown'] + row['not_declared'], 3)
    self.assertEqual(summarize_architectures({})['arm64']['declared'], 0)


if __name__ == '__main__':
  unittest.main()
