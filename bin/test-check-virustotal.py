#!/usr/bin/env python3
"""Offline regression tests for check-virustotal.py (no API calls)."""

import contextlib
import importlib.util
import io
import json
from pathlib import Path
import tempfile
import time
import unittest
from unittest.mock import patch
from urllib.error import HTTPError

SPEC = importlib.util.spec_from_file_location('virustotal', Path(__file__).with_name('check-virustotal.py'))
vt = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(vt)
A, B, C = ('a' * 64, 'b' * 64, 'c' * 64)
NOW = 1800000000
CLEAN = {'status': 'NO_DETECTIONS', 'stats': {'malicious': 0, 'suspicious': 0,
         'undetected': 60, 'harmless': 0}, 'analysis_date': '2026-01-01T00:00:00+00:00'}
UNKNOWN = {'status': 'NO_REPORT'}
DETECTED = {**CLEAN, 'status': 'DETECTED', 'stats': {**CLEAN['stats'], 'malicious': 1}}


def entry(report, age=0):
  return {'checked_at': NOW - age, 'report': report}


class CacheTests(unittest.TestCase):
  def setUp(self):
    self.directory = tempfile.TemporaryDirectory()
    self.addCleanup(self.directory.cleanup)
    self.path = Path(self.directory.name) / 'cache.json'
    self.clock = patch.object(vt.time, 'time', return_value=NOW)
    self.clock.start()
    self.addCleanup(self.clock.stop)

  def check(self, groups, cache, responses=(), limit=480, refresh=False):
    with patch.object(vt, 'lookup', side_effect=responses) as lookup, contextlib.redirect_stdout(io.StringIO()) as log:
      rows = vt.run(groups, 'test-key', limit, None, sleep=lambda _: None,
                    cache=cache, cache_path=self.path, refresh=refresh)
    return rows, [call.args[2] for call in lookup.call_args_list], log.getvalue()

  def test_fresh_results_skip_api_and_keep_detection(self):
    rows, calls, _ = self.check({A: ['A'], B: ['B'], C: ['C']},
                                {A: entry(CLEAN), B: entry(UNKNOWN), C: entry(DETECTED)})
    self.assertEqual(calls, [])
    self.assertTrue(all(row['source'] == 'cache' for row in rows))
    self.assertEqual(vt.exit_code(rows), 1)

  def test_new_hashes_before_expired_then_cached(self):
    rows, calls, _ = self.check({A: ['A'], B: ['B'], C: ['C']},
                                {A: entry(CLEAN, 7 * 86400), C: entry(CLEAN)}, [(CLEAN, False)], limit=1)
    self.assertEqual(calls, [B])
    self.assertEqual([row['sha256'] for row in rows], [B, A, C])
    self.assertEqual([row['status'] for row in rows], ['NO_DETECTIONS', 'NOT_CHECKED', 'NO_DETECTIONS'])
    self.assertEqual(vt.exit_code(rows), 1)

  def test_oldest_expired_first(self):
    _, calls, _ = self.check({A: ['A'], B: ['B']}, {A: entry(UNKNOWN, 86400), B: entry(DETECTED, 172800)},
                              [(CLEAN, False), (UNKNOWN, False)])
    self.assertEqual(calls, [B, A])

  def test_refresh_ignores_freshness(self):
    rows, calls, _ = self.check({A: ['A']}, {A: entry(CLEAN)}, [(UNKNOWN, False)], refresh=True)
    self.assertEqual(calls, [A])
    self.assertEqual(rows[0]['status'], 'NO_REPORT')
    self.assertEqual(vt.exit_code(rows), 0)

  def test_persistence_partial_run_and_quota_stop(self):
    cache = {C: entry(CLEAN)}
    rows, calls, _ = self.check({A: ['A'], B: ['B'], C: ['C']}, cache,
                                [(UNKNOWN, False), ({'status': 'ERROR', 'note': 'HTTP 429'}, True)])
    self.assertEqual(calls, [A, B])
    self.assertEqual(vt.load_cache(self.path), {A: entry(UNKNOWN), C: entry(CLEAN)})
    self.assertEqual(rows[-1]['source'], 'cache')
    self.assertEqual(vt.exit_code(rows), 1)

  def test_bad_cache_is_not_trusted(self):
    self.path.write_text('{broken', encoding='utf-8')
    self.assertEqual(vt.load_cache(self.path), {})
    vt.save_cache(self.path, {A: entry(CLEAN, -1), B: entry({'status': 'ERROR'}), C: entry(CLEAN)})
    self.assertEqual(vt.load_cache(self.path), {C: entry(CLEAN)})

  def test_unknown_cache_hit_warns(self):
    with patch.dict(vt.os.environ, {'GITHUB_ACTIONS': 'true'}):
      rows, calls, log = self.check({A: ['A%']}, {A: entry(UNKNOWN)})
    self.assertEqual(calls, [])
    self.assertIn('::warning title=VirusTotal report unavailable::', log)
    self.assertIn('A%25', log)
    self.assertEqual(vt.exit_code(rows), 0)

  def test_hash_selection_deduplicates_architectures(self):
    sums = Path(self.directory.name) / 'SHA256SUMS'
    sums.write_text(f'{A}  MTKClient@1/64bit/a.zip\n{A}  MTKClient@1/arm64/a.zip\n{B}  Other@1/a.zip\n')
    self.assertEqual(vt.select_hashes(sums, ['mtk*']), {A: ['MTKClient@1/64bit/a.zip', 'MTKClient@1/arm64/a.zip']})

  def test_exit_codes(self):
    for status in ('NO_DETECTIONS', 'NO_REPORT', 'DETECTED', 'ERROR', 'INCOMPLETE', 'NOT_CHECKED'):
      with self.subTest(status=status):
        self.assertEqual(vt.exit_code([{'status': status}]), int(status not in ('NO_DETECTIONS', 'NO_REPORT')))
    self.assertEqual(vt.exit_code([]), 1)

  def test_api_404_and_429(self):
    for code, status, stop in ((404, 'NO_REPORT', False), (429, 'ERROR', True)):
      with patch('urllib.request.OpenerDirector.open', side_effect=HTTPError(vt.API, code, '', {}, None)):
        report, stopped = vt.lookup(vt.build_opener(vt.NoRedirect()), 'test-key', A)
      self.assertEqual((report['status'], stopped), (status, stop))


if __name__ == '__main__':
  unittest.main()
