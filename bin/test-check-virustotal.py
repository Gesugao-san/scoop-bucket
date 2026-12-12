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

  def check(self, groups, cache, responses=(), limit=480, refresh=False, tiers=None):
    with patch.object(vt, 'lookup', side_effect=responses) as lookup, contextlib.redirect_stdout(io.StringIO()) as log:
      rows = vt.run(groups, 'test-key', limit, None, sleep=lambda _: None,
                    cache=cache, cache_path=self.path, refresh=refresh, tiers=tiers)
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

  def test_tier_selection_intersects_patterns_and_shares_hashes(self):
    sums = Path(self.directory.name) / 'SHA256SUMS'
    sums.write_text(f'{A}  Foo@1/64bit/a.zip\n{A}  Bar@1/arm64/a.zip\n{B}  Baz@1/b.zip\n')
    tiers = vt.parse_tiers([{'Name': 'Foo', 'Tier': 'Frequent'}, {'Name': 'Bar', 'Tier': 'EOL'},
                           {'Name': 'Baz', 'Tier': 'Daily'}])
    self.assertEqual(vt.select_hashes(sums, ['*'], tiers=tiers, tier='eol'), {A: ['Bar@1/arm64/a.zip']})
    self.assertEqual(vt.select_hashes(sums, ['b*'], tiers=tiers, tier='daily'), {B: ['Baz@1/b.zip']})
    self.assertEqual(len(vt.select_hashes(sums, ['*'], tiers=tiers)[A]), 2)
    self.assertEqual(vt.select_hashes(sums, ['Foo'], tiers=tiers, tier='daily'), {})
    with self.assertRaises(ValueError):
      vt.select_hashes(sums, ['*'], tiers={'foo': 'frequent'}, tier='eol')

  def test_invalid_tier_data(self):
    for data in ([], {}, [{'Name': 'A', 'Tier': 'other'}],
                 [{'Name': 'A', 'Tier': 'Daily'}, {'Name': 'a', 'Tier': 'EOL'}]):
      with self.subTest(data=data), self.assertRaises(ValueError):
        vt.parse_tiers(data)

  def test_priority_uses_risk_then_highest_selected_tier(self):
    D, E, F = ('d' * 64, 'e' * 64, 'f' * 64)
    groups = {A: ['slow@1/a'], B: ['fast@1/b', 'slow@1/b'], C: ['daily@1/c'],
              D: ['slow@1/d'], E: ['slow@1/e'], F: ['slow@1/f']}
    tiers = {'slow': 'eol', 'fast': 'frequent', 'daily': 'daily'}
    cache = {A: entry(CLEAN, 9 * 86400), B: entry(CLEAN, 7 * 86400), C: entry(CLEAN, 8 * 86400),
             D: entry(DETECTED, 86400), E: entry(UNKNOWN, 172800)}
    rows, calls, _ = self.check(groups, cache, [(CLEAN, False)] * 6, tiers=tiers)
    self.assertEqual(calls, [F, D, E, B, C, A])
    self.assertEqual(rows[3]['tiers'], ['frequent', 'eol'])

  def test_classifier_uses_existing_script_and_rejects_shallow_history(self):
    import subprocess
    outputs = [subprocess.CompletedProcess([], 0, stdout='false\n'),
               subprocess.CompletedProcess([], 0, stdout='[{"Name":"Foo","Tier":"Daily"}]')]
    with patch.object(vt.subprocess, 'run', side_effect=outputs) as run:
      self.assertEqual(vt.get_tiers(), {'foo': 'daily'})
    self.assertIn('Watch-Tiers.ps1', run.call_args.args[0][-1])
    with patch.object(vt.subprocess, 'run', return_value=subprocess.CompletedProcess([], 0, stdout='true\n')) as run:
      with self.assertRaises(ValueError):
        vt.get_tiers()
    self.assertEqual(run.call_count, 1)

  def test_quota_snapshot_and_shared_limits(self):
    payload = {'data': {'api_requests_daily': {'user': {'allowed': 500, 'used': 450},
                       'group': {'allowed': 500, 'used': 478, 'inherited_from': 'private'}},
                       'api_requests_monthly': {'user': {'allowed': 15500, 'used': 100}}}}
    snapshot = vt.quota_snapshot(payload)
    self.assertNotIn('inherited_from', str(snapshot))
    budget = vt.QuotaBudget()
    with patch.object(vt, 'fetch_quota', return_value=snapshot):
      budget.update(None, 'key')
      self.assertEqual(budget.remaining, 2)
      budget.remaining -= 1
      budget.update(None, 'key')
      self.assertEqual(budget.remaining, 1)

  def test_quota_malformed_and_failure_redaction(self):
    with self.assertRaises((ValueError, KeyError)):
      vt.quota_snapshot({'data': {'api_requests_daily': {'user': {'allowed': True, 'used': 0}}}})
    with patch('urllib.request.OpenerDirector.open', side_effect=HTTPError('secret-key', 403, '', {}, None)):
      with self.assertRaisesRegex(ValueError, '^Quota lookup failed: HTTP 403$'):
        vt.fetch_quota(vt.build_opener(vt.NoRedirect()), 'secret-key')

  def test_quota_reserve_and_cached_results(self):
    budget = vt.QuotaBudget()
    snapshot = {'daily_user': {'allowed': 500, 'used': 479},
                'monthly_user': {'allowed': 15500, 'used': 0}}
    delays = []
    with patch.object(vt, 'fetch_quota', return_value=snapshot) as fetch, patch.object(vt, 'lookup', return_value=(CLEAN, False)) as lookup, contextlib.redirect_stdout(io.StringIO()):
      rows = vt.run({A: ['A'], B: ['B'], C: ['C']}, 'key', 480, None, sleep=delays.append,
                    cache={C: entry(CLEAN)}, quota=budget)
    self.assertEqual(fetch.call_count, 1)
    self.assertEqual(lookup.call_count, 1)
    self.assertEqual(delays, [16])
    self.assertEqual([r['source'] for r in rows], ['api', 'none', 'cache'])
    self.assertEqual(vt.exit_code(rows), 1)

  def test_quota_failure_stops_network_but_not_cache(self):
    budget = vt.QuotaBudget()
    with patch.object(vt, 'fetch_quota', side_effect=ValueError('Quota lookup failed')) as fetch, patch.object(vt, 'lookup') as lookup, contextlib.redirect_stdout(io.StringIO()):
      rows = vt.run({A: ['A'], B: ['B']}, 'key', 480, None, cache={B: entry(CLEAN)}, quota=budget)
    self.assertEqual(fetch.call_count, 1)
    lookup.assert_not_called()
    self.assertEqual([r['source'] for r in rows], ['none', 'cache'])
    self.assertEqual(budget.error, 'Quota lookup failed')

  def test_all_cache_needs_no_quota_request(self):
    budget = vt.QuotaBudget()
    with patch.object(vt, 'fetch_quota') as fetch, patch.object(vt, 'lookup') as lookup, contextlib.redirect_stdout(io.StringIO()):
      rows = vt.run({A: ['A']}, 'key', 480, None, cache={A: entry(CLEAN)}, quota=budget)
    fetch.assert_not_called()
    lookup.assert_not_called()
    self.assertEqual(vt.exit_code(rows), 0)

  def test_periodic_quota_check_can_reduce_budget(self):
    budget = vt.QuotaBudget()
    first = {'daily_user': {'allowed': 500, 'used': 0}, 'monthly_user': {'allowed': 15500, 'used': 0}}
    second = {'daily_user': {'allowed': 500, 'used': 480}, 'monthly_user': {'allowed': 15500, 'used': 0}}
    with patch.object(vt, 'QUOTA_INTERVAL', 1), patch.object(vt, 'fetch_quota', side_effect=[first, second]) as fetch, patch.object(vt, 'lookup', return_value=(CLEAN, False)) as lookup, contextlib.redirect_stdout(io.StringIO()):
      rows = vt.run({A: ['A'], B: ['B']}, 'key', 480, None, sleep=lambda _: None, quota=budget)
    self.assertEqual(fetch.call_count, 2)
    self.assertEqual(lookup.call_count, 1)
    self.assertEqual(rows[1]['status'], 'NOT_CHECKED')

  def test_scheduled_index_validation_skips_stale_and_missing_packages(self):
    root = Path(self.directory.name)
    bucket = root / 'bucket'
    bucket.mkdir()
    sums = root / 'SHA256SUMS'
    sums.write_text(f'{A}  Good@1/64bit/a.zip\n{B}  Stale@1/b.zip\n{A}  Old@0/a.zip\n{A}  Removed@1/a.zip\n')
    manifests = {
      'Good': {'version': '1', 'architecture': {'64bit': {'url': 'a.zip', 'hash': 'sha256:' + A}}},
      'Stale': {'version': '1', 'url': 'b.zip', 'hash': C},
      'Old': {'version': '1', 'url': 'a.zip', 'hash': A},
      'Missing': {'version': '1', 'url': 'a.zip', 'hash': A},
      'Daily': {'version': '1', 'url': 'a.zip', 'hash': A},
    }
    for name, manifest in manifests.items():
      (bucket / (name + '.json')).write_text(json.dumps(manifest), encoding='utf-8')
    tiers = {name.lower(): 'frequent' for name in manifests}
    tiers['daily'] = 'daily'
    groups, issues = vt.current_hashes(sums, bucket, ['*'], tiers, 'frequent')
    self.assertEqual(groups, {A: ['Good@1/64bit/a.zip']})
    self.assertEqual(set(issues), {'stale', 'old', 'missing'})

  def test_scheduled_index_validation_counts_non_sha256_and_shared_files(self):
    root = Path(self.directory.name)
    bucket = root / 'bucket'
    bucket.mkdir()
    sums = root / 'SHA256SUMS'
    sums.write_text(f'{A}  Foo@1/a.zip\n{B}  Foo@1/b.zip\n{A}  Bar@1/c.zip\n')
    (bucket / 'Foo.json').write_text(json.dumps({'version': '1', 'url': ['a.zip', 'b.zip'],
                                                'hash': [A, 'sha1:' + 'b' * 40]}))
    (bucket / 'Bar.json').write_text(json.dumps({'version': '1', 'url': 'c.zip', 'hash': A}))
    tiers = {'foo': 'daily', 'bar': 'daily'}
    groups, issues = vt.current_hashes(sums, bucket, ['*'], tiers, 'daily')
    self.assertEqual(issues, {})
    self.assertEqual(set(groups[A]), {'Foo@1/a.zip', 'Bar@1/c.zip'})
    self.assertEqual(groups[B], ['Foo@1/b.zip'])
    self.assertEqual(vt.current_hashes(sums, bucket, ['*'], tiers, 'eol'), ({}, {}))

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
