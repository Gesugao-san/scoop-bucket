"""Conservative manifest-declared architecture metrics (no package execution)."""

ARCHITECTURES = {'x86': '32bit', 'x64': '64bit', 'arm64': 'arm64'}
STATES = ('declared', 'unknown', 'not_declared')


def has_urls(value):
  if isinstance(value, str):
    return bool(value.strip())
  return isinstance(value, list) and bool(value) and all(
      isinstance(url, str) and bool(url.strip()) for url in value)


def classify_architectures(manifest):
  # Scoop resolves a missing architecture-specific URL through the top-level
  # URL. A shared URL alone is not evidence that the binary supports every CPU.
  variants = manifest.get('architecture')
  variants = variants if isinstance(variants, dict) else {}
  shared = has_urls(manifest.get('url'))
  result = {}
  for label, key in ARCHITECTURES.items():
    variant = variants.get(key)
    if isinstance(variant, dict) and variant and (
        has_urls(variant.get('url')) or (shared and not variant.get('url'))):
      result[label] = 'declared'
    elif shared:
      result[label] = 'unknown'
    else:
      result[label] = 'not_declared'
  return result


def summarize_architectures(applications):
  names = {arch: {state: [] for state in STATES} for arch in ARCHITECTURES}
  for name in sorted(applications):
    for arch, state in classify_architectures(applications[name]).items():
      names[arch][state].append(name)
  return {arch: {**{state: len(values) for state, values in groups.items()},
                 **{state + '_names': values for state, values in groups.items()}}
          for arch, groups in names.items()}
