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

  def test_global_guard_and_readme_placeholder(self):
    base = 'https://raw.githubusercontent.com/ges4/bucket/' + 'a' * 40 + '/'
    guard = 'if (!$global) { error "Install globally: scoop install -g $app"; break }'
    for url in (base + 'LICENSE', base + 'docs/packages/vcredist-all.md#/README.md'):
      for hook in (guard, [guard]):
        manifest = {'depends': ['gesu/A', 'gesu/B'], 'url': url, 'pre_install': hook}
        self.assertTrue(stats['is_alias'](manifest))

  def test_real_installation_is_not_an_alias(self):
    base = {'depends': 'gesu/A', 'url': 'https://raw.githubusercontent.com/ges4/bucket/' + 'a' * 40 + '/LICENSE'}
    guard = 'if (!$global) { error "Install globally: scoop install -g $app"; break }'
    for fields in ({'installer': {'script': 'Install-App'}}, {'shortcuts': [['app.exe', 'App']]},
                   {'pre_install': [guard, 'Install-App']}, {'pre_install': guard + '; Install-App'},
                   {'pre_install': 'if (!$global) { error "$(Install-App)"; break }'},
                   {'url': 'https://example.org/app.zip'}, {'checkver': 'github'},
                   {'url': ['https://example.org/app.zip', base['url']]}):
      with self.subTest(fields=fields):
        self.assertFalse(stats['is_alias']({**base, **fields}))

  def test_guarded_alias_is_excluded_from_both_ratios(self):
    with tempfile.TemporaryDirectory() as directory:
      bucket = Path(directory)
      guard = 'if (!$global) { error "Install globally: scoop install -g $app"; break }'
      samples = {
        'A': {'checkver': 'github', 'autoupdate': {'url': 'https://example.org/$version.zip'}},
        'Bundle': {'depends': 'gesu/A', 'url': 'https://raw.githubusercontent.com/ges4/bucket/' + 'a' * 40 + '/docs/packages/bundle.md#/README.md', 'pre_install': [guard]},
      }
      for name, manifest in samples.items():
        (bucket / f'{name}.json').write_text(json.dumps(manifest), encoding='utf-8')
      report = stats['calculate'](bucket)
      self.assertEqual(report['alias_names'], ['Bundle'])
      self.assertEqual(report['eligible'], 1)
      self.assertEqual(report['checkver_percent'], 100.0)
      self.assertEqual(report['autoupdate_percent'], 100.0)

  def test_deprecated_and_tier_breakdown(self):
    with tempfile.TemporaryDirectory() as directory:
      root = Path(directory)
      bucket, deprecated = root / 'bucket', root / 'deprecated'
      bucket.mkdir()
      deprecated.mkdir()
      alias = {'depends': 'gesu/A', 'url': 'https://raw.githubusercontent.com/ges4/bucket/' + 'a' * 40 + '/LICENSE'}
      for name, manifest in {'A': {}, 'B': {}, 'C': {}, 'Alias': alias}.items():
        (bucket / f'{name}.json').write_text(json.dumps(manifest), encoding='utf-8')
      (deprecated / 'Old.json').write_text('{}', encoding='utf-8')
      (deprecated / 'README.md').write_text('Not a manifest', encoding='utf-8')
      report = stats['calculate'](bucket, tiers={'a': 'frequent', 'alias': 'frequent', 'b': 'daily', 'c': 'eol'})
      self.assertEqual([report[k] for k in ('manifests', 'applications', 'aliases', 'deprecated')], [4, 3, 1, 1])
      self.assertEqual(report['deprecated_names'], ['Old'])
      self.assertEqual(report['deprecated_percent'], 33.3)
      self.assertEqual(report['tiers']['frequent'], {'manifests': 2, 'applications': 1, 'aliases': 1,
                                                    'application_names': ['A'], 'alias_names': ['Alias'],
                                                    'application_percent': 33.3})
      self.assertEqual(report['tiers']['daily']['application_names'], ['B'])
      self.assertEqual(report['tiers']['eol']['application_names'], ['C'])
      self.assertEqual(sum(row['manifests'] for row in report['tiers'].values()), report['manifests'])
      for svg in stats['badges'](report).values():
        ElementTree.fromstring(svg)

  def test_deprecated_badge_inverse_palette(self):
    with tempfile.TemporaryDirectory() as directory:
      bucket = Path(directory)
      (bucket / 'A.json').write_text('{}', encoding='utf-8')
      report = stats['calculate'](bucket)
      ns = {'svg': 'http://www.w3.org/2000/svg'}
      for count, total, color in [(0, 100, '#1a7f37'), (2, 287, '#2e7d32'),
                                  (30, 100, '#9a6700'), (60, 100, '#bc4c00'),
                                  (80, 100, '#d1242f'), (101, 100, '#d1242f'),
                                  (0, 0, '#9f9f9f')]:
        with self.subTest(count=count, total=total):
          report.update(deprecated=count, applications=total,
                        deprecated_percent=round(100 * count / total, 1) if total else None)
          root = ElementTree.fromstring(stats['badges'](report)['deprecated'])
          self.assertEqual(root.get('aria-label'), f'Deprecated: {count}')
          rects = root.findall('svg:g/svg:rect', ns)
          self.assertEqual(rects[1].get('fill'), color)
          if total:
            self.assertIn(f'{count}/{total} active applications', root.find('svg:title', ns).text)

  def test_tier_badges_inverse_palette(self):
    with tempfile.TemporaryDirectory() as directory:
      bucket = Path(directory)
      (bucket / 'A.json').write_text('{}', encoding='utf-8')
      report = stats['calculate'](bucket)
      ns = {'svg': 'http://www.w3.org/2000/svg'}
      for count, total, color in [(0, 100, '#1a7f37'), (4, 287, '#2e7d32'),
                                  (30, 100, '#9a6700'), (60, 100, '#bc4c00'),
                                  (80, 100, '#d1242f'), (0, 0, '#9f9f9f')]:
        report['applications'] = total
        row = {'manifests': count + 5, 'applications': count, 'aliases': 5,
               'application_percent': round(100 * count / total, 1) if total else None}
        report['tiers'] = dict.fromkeys(('frequent', 'daily', 'eol'), row)
        for tier, label in [('frequent', 'Frequent'), ('daily', 'Daily'), ('eol', 'EOL')]:
          with self.subTest(tier=tier, count=count, total=total):
            root = ElementTree.fromstring(stats['badges'](report)[tier])
            self.assertEqual(root.get('aria-label'), f'{label}: {count + 5}')
            self.assertEqual(root.findall('svg:g/svg:rect', ns)[1].get('fill'),
                             '#007ec6' if tier == 'frequent' else color)
            if tier != 'frequent' and total:
              self.assertIn(f'{count}/{total} active applications', root.find('svg:title', ns).text)
      report['tiers'] = dict.fromkeys(('frequent', 'daily', 'eol'))
      for tier in report['tiers']:
        root = ElementTree.fromstring(stats['badges'](report)[tier])
        self.assertEqual(root.findall('svg:g/svg:rect', ns)[1].get('fill'), '#9f9f9f')

  def test_tier_validation_and_unknown(self):
    classify = stats['tier_statistics']
    self.assertEqual(classify(['A'], [], None), {'frequent': None, 'daily': None, 'eol': None})
    for mapping in ({}, {'a': 'daily', 'old': 'eol'}, {'a': 'invalid'}):
      with self.subTest(mapping=mapping), self.assertRaises(ValueError):
        classify(['A'], [], mapping)
    self.assertEqual(classify(['A'], [], {'a': 'daily'})['eol']['manifests'], 0)

  def test_architecture_counts_exclude_aliases(self):
    with tempfile.TemporaryDirectory() as directory:
      bucket = Path(directory)
      samples = {
        'A': {'architecture': {'64bit': {'url': 'app.zip'}}},
        'B': {'url': 'shared.zip'},
        'Alias': {'depends': 'gesu/A', 'url': 'https://raw.githubusercontent.com/ges4/bucket/' + 'a' * 40 + '/LICENSE'},
      }
      for name, manifest in samples.items():
        (bucket / f'{name}.json').write_text(json.dumps(manifest), encoding='utf-8')
      report = stats['calculate'](bucket)
      row = report['architectures']['x64']
      self.assertEqual(row['declared_names'], ['A'])
      self.assertEqual(row['unknown_names'], ['B'])
      self.assertEqual(row['declared'] + row['unknown'] + row['not_declared'], report['applications'])
      svg = ElementTree.fromstring(stats['badges'](report)['x64'])
      self.assertEqual(svg.get('aria-label'), 'x64: 1')

  def test_floss_excludes_aliases_and_keeps_unknown(self):
    with tempfile.TemporaryDirectory() as directory:
      bucket = Path(directory)
      samples = {
        'A': {'license': {'identifier': 'MIT'}},
        'B': {'license': 'Freeware'},
        'C': {'license': 'Unknown'},
        'Alias': {'license': 'MIT', 'depends': 'gesu/A',
                  'url': 'https://raw.githubusercontent.com/ges4/bucket/' + 'a' * 40 + '/LICENSE'},
      }
      for name, manifest in samples.items():
        (bucket / f'{name}.json').write_text(json.dumps(manifest), encoding='utf-8')
      report = stats['calculate'](bucket)
      self.assertEqual(report['licenses']['floss_names'], ['A'])
      self.assertEqual(report['licenses']['unknown_names'], ['C'])
      self.assertEqual(report['licenses']['floss_percent'], 33.3)
      svg = ElementTree.fromstring(stats['badges'](report)['floss'])
      self.assertEqual(svg.get('aria-label'), 'FLOSS: 33.3%')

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
