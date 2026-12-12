#!/usr/bin/env python3
"""Publish offline manifest statistics and badges."""

import argparse
import hashlib
import json
from pathlib import Path
import re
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


def calculate(bucket):
  paths = sorted(bucket.glob('*.json'))
  if not paths:
    raise ValueError('No manifests found')
  digest = hashlib.sha256()
  aliases, eligible, checkver, autoupdate = [], [], [], []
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
    cv = manifest.get('checkver')
    if isinstance(cv, (str, dict)) and bool(cv.strip() if isinstance(cv, str) else cv):
      checkver.append(name)
      if isinstance(manifest.get('autoupdate'), dict) and manifest['autoupdate']:
        autoupdate.append(name)
  total = len(eligible)
  return {'snapshot_sha256': digest.hexdigest(), 'manifests': len(paths),
          'aliases': len(aliases), 'eligible': total,
          'checkver': len(checkver), 'autoupdate': len(autoupdate),
          'checkver_percent': round(100 * len(checkver) / total, 1) if total else None,
          'autoupdate_percent': round(100 * len(autoupdate) / total, 1) if total else None,
          'alias_names': aliases,
          'missing_checkver': sorted(set(eligible) - set(checkver)),
          'missing_autoupdate': sorted(set(eligible) - set(autoupdate))}


def badges(report):
  result = {}
  for key, label in [('manifests', 'Manifests'), ('aliases', 'Aliases')]:
    count = report[key]
    result[key] = badge(label, str(count) if count is not None else 'unknown',
                        '#007ec6' if count is not None else '#9f9f9f', 'active bucket manifests')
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
  report = calculate(args.bucket)
  args.output_dir.mkdir(parents=True, exist_ok=True)
  for key, value in badges(report).items():
    (args.output_dir / f'{key}.svg').write_text(value, encoding='utf-8')
  (args.output_dir / 'statistics.json').write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')
  print(json.dumps(report, indent=2))


if __name__ == '__main__':
  main()
