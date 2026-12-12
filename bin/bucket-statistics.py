#!/usr/bin/env python3
"""Publish offline manifest statistics and badges."""

import argparse
import hashlib
import json
from pathlib import Path
import re
import runpy
from architecture_metrics import ARCHITECTURES, summarize_architectures
from license_metrics import summarize_licenses
from metric_badge import badge, ratio_color, ratio_message

ROOT = Path(__file__).resolve().parents[1]
DUMMY = re.compile(r'https://raw\.githubusercontent\.com/ges4/bucket/[0-9a-f]{40}/'
                   r'(?:LICENSE|docs/packages/[a-z0-9._-]+\.md#/README\.md)', re.I)
GLOBAL_GUARD = re.compile(r'if\s*\(\s*!\s*\$global\s*\)\s*\{\s*error\s+"'
                          r'(?:[^"$`\r\n]|\$app)*"\s*;\s*break\s*\}', re.I)


def guard_only(hook):
  # The existing global-install guard refuses a local install; it installs nothing.
  if not hook:
    return True
  if isinstance(hook, list) and len(hook) == 1:
    hook = hook[0]
  return isinstance(hook, str) and bool(GLOBAL_GUARD.fullmatch(hook.strip()))


def is_alias(manifest):
  # Dependency-only packages may have a pinned LICENSE or README placeholder.
  return (bool(manifest.get('depends')) and isinstance(manifest.get('url'), str)
          and bool(DUMMY.fullmatch(manifest['url']))
          and guard_only(manifest.get('pre_install'))
          and not any(manifest.get(k) for k in ('architecture', 'bin', 'shortcuts', 'persist',
                      'installer', 'uninstaller', 'post_install', 'pre_uninstall',
                      'post_uninstall', 'checkver', 'autoupdate')))


TIER_NAMES = ('frequent', 'daily', 'eol')


def tier_statistics(eligible, aliases, tiers):
  if tiers is None:
    return {tier: None for tier in TIER_NAMES}
  names = eligible + aliases
  keys = {name.casefold() for name in names}
  if len(keys) != len(names) or set(tiers) != keys:
    raise ValueError('Tier classifications do not match active manifests')
  if any(tier not in TIER_NAMES for tier in tiers.values()):
    raise ValueError('Unknown Excavator tier')
  result = {}
  for tier in TIER_NAMES:
    apps = sorted(name for name in eligible if tiers[name.casefold()] == tier)
    meta = sorted(name for name in aliases if tiers[name.casefold()] == tier)
    result[tier] = {'manifests': len(apps) + len(meta), 'applications': len(apps),
                    'aliases': len(meta), 'application_names': apps, 'alias_names': meta,
                    'application_percent': round(100 * len(apps) / len(eligible), 1) if eligible else None}
  return result


def calculate(bucket, *, deprecated=None, tiers=None):
  paths = sorted(bucket.glob('*.json'))
  if not paths:
    raise ValueError('No manifests found')
  digest = hashlib.sha256()
  aliases, eligible, checkver, autoupdate = [], [], [], []
  applications = {}
  for path in paths:
    data = path.read_bytes()
    digest.update(path.name.encode('utf-8') + b'\0' + hashlib.sha256(data).digest())
    manifest = json.loads(data.decode('utf-8-sig'))
    if not isinstance(manifest, dict):
      raise ValueError(f'{path.name}: expected a JSON object')
    name = path.stem
    if is_alias(manifest):
      aliases.append(name)
      continue
    eligible.append(name)
    applications[name] = manifest
    cv = manifest.get('checkver')
    if isinstance(cv, (str, dict)) and bool(cv.strip() if isinstance(cv, str) else cv):
      checkver.append(name)
      if isinstance(manifest.get('autoupdate'), dict) and manifest['autoupdate']:
        autoupdate.append(name)
  total = len(eligible)
  deprecated = bucket.parent / 'deprecated' if deprecated is None else deprecated
  retired = sorted(path.stem for path in deprecated.glob('*.json') if path.is_file())
  return {'snapshot_sha256': digest.hexdigest(), 'manifests': len(paths),
          'applications': total, 'aliases': len(aliases), 'deprecated': len(retired),
          'eligible': total, 'deprecated_names': retired,
          'deprecated_percent': round(100 * len(retired) / total, 1) if total else None,
          'tiers': tier_statistics(eligible, aliases, tiers),
          'architectures': summarize_architectures(applications),
          'licenses': summarize_licenses(applications),
          'checkver': len(checkver), 'autoupdate': len(autoupdate),
          'checkver_percent': round(100 * len(checkver) / total, 1) if total else None,
          'autoupdate_percent': round(100 * len(autoupdate) / total, 1) if total else None,
          'alias_names': aliases,
          'missing_checkver': sorted(set(eligible) - set(checkver)),
          'missing_autoupdate': sorted(set(eligible) - set(autoupdate))}


def inverse_ratio_color(count, total):
  # Invert the coverage palette; ratios above 100% stay red.
  if count is None or not total:
    return '#9f9f9f'
  return ratio_color(max(total - count, 0), total, 100 * (total - count) / total)


def badges(report):
  result = {}
  for key, label, detail in [
      ('manifests', 'Manifests', 'all active manifests'),
      ('applications', 'Applications', 'active non-alias manifests'),
      ('aliases', 'Aliases', 'active dependency-only metapackages')]:
    count = report[key]
    result[key] = badge(label, str(count) if count is not None else 'unknown',
                        '#007ec6' if count is not None else '#9f9f9f', detail)
  count, total, percent = report['deprecated'], report['applications'], report['deprecated_percent']
  color = inverse_ratio_color(count, total)
  detail = (f'{count}/{total} active applications ({percent:.1f}%)'
            if percent is not None else 'no active applications; ratio unknown')
  result['deprecated'] = badge('Deprecated', str(count), color, detail)
  for tier in TIER_NAMES:
    row = report['tiers'][tier]
    count = row['manifests'] if row is not None else None
    detail = (f"{row['applications']} applications, {row['aliases']} aliases"
              if row is not None else 'tier not calculated')
    color = '#007ec6' if count is not None else '#9f9f9f'
    if tier != 'frequent' and row is not None:
      total = report['applications']
      percent = row['application_percent']
      color = inverse_ratio_color(row['applications'], total)
      detail += (f"; {row['applications']}/{total} active applications ({percent:.1f}%)"
                 if percent is not None else '; no active applications; ratio unknown')
    result[tier] = badge(tier.upper() if tier == 'eol' else tier.capitalize(),
                         str(count) if count is not None else 'unknown',
                         color, detail)
  for arch in ARCHITECTURES:
    row = report['architectures'][arch]
    label = 'ARM64' if arch == 'arm64' else arch
    count = row['declared'] if row is not None else None
    detail = (f"{count} explicitly configured; {row['unknown']} unknown; "
              f"{row['not_declared']} not declared; excludes aliases and emulation"
              if row is not None else 'architecture statistics not calculated')
    result[arch] = badge(label, str(count) if count is not None else 'unknown',
                         '#007ec6' if count is not None else '#9f9f9f', detail)
  row = report['licenses']
  total = report['applications']
  count = row['floss'] if row is not None else None
  percent = row['floss_percent'] if row is not None else None
  detail = (f"{count}/{total} declared FLOSS; {row['proprietary']} proprietary/freeware; "
            f"{row['source_available']} source-available; {row['mixed']} mixed; {row['unknown']} unknown"
            if row is not None else 'licence statistics not calculated')
  result['floss'] = badge('FLOSS', ratio_message(count, total, percent),
                         ratio_color(count, total, percent), detail)
  for key, label in [('checkver', 'Checkver'), ('autoupdate', 'Autoupdate')]:
    count, total, percent = report[key], report['eligible'], report[key + '_percent']
    result[key] = badge(label, ratio_message(count, total, percent), ratio_color(count, total, percent),
                        f'{count}/{total} non-alias manifests' if total is not None else 'not calculated')
  return result


def main():
  parser = argparse.ArgumentParser(description=__doc__)
  parser.add_argument('--bucket', type=Path, default=ROOT / 'bucket')
  parser.add_argument('--output-dir', type=Path, default=ROOT / 'misc/metrics')
  args = parser.parse_args()
  # Reuse the same read-only classification as VirusTotal and Excavator.
  # Alternate fixture directories cannot be classified from this checkout.
  tiers = None
  if args.bucket.resolve() == ROOT / 'bucket':
    vt = runpy.run_path(str(ROOT / 'bin/check-virustotal.py'))
    tiers = vt['get_tiers']()
  report = calculate(args.bucket, tiers=tiers)
  args.output_dir.mkdir(parents=True, exist_ok=True)
  for key, value in badges(report).items():
    (args.output_dir / f'{key}.svg').write_text(value, encoding='utf-8')
  (args.output_dir / 'statistics.json').write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
  print(json.dumps(report, indent=2))


if __name__ == '__main__':
  main()
