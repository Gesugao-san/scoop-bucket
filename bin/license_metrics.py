"""Classify declared package licences using a pinned, offline policy."""

import json
from pathlib import Path
import re

POLICY = json.loads(Path(__file__).with_name('license-policy.json').read_text(encoding='utf-8'))
FREE = {name.casefold() for name in (*POLICY['free_ids'], *POLICY['reviewed_free'])}
SOURCE_AVAILABLE = {name.casefold() for name in POLICY['source_available_ids']}
PROPRIETARY = {name.casefold() for name in POLICY['proprietary_labels']}
STATES = ('floss', 'proprietary', 'source_available', 'mixed', 'unknown')
IDENTIFIER = re.compile(r'[A-Za-z0-9][A-Za-z0-9.+:-]*')


def atom(identifier):
  key = identifier.casefold()
  if key in FREE:
    return 'floss'
  if key in PROPRIETARY:
    return 'proprietary'
  if key in SOURCE_AVAILABLE or key in ('source-available', 'source available'):
    return 'source_available'
  if key == 'mixed':
    return 'mixed'
  return 'unknown'


def expression_states(expression):
  # AND and OR have the same conservative reporting policy: all branches
  # must be known and free to count a package as unambiguously FLOSS.
  # Unreviewed WITH exceptions and non-SPDX syntax remain unknown.
  tokens = re.findall(r'[^\s()]+|[()]', expression)
  if not tokens or len(tokens) > 128:
    raise ValueError('Empty or oversized expression')
  index = 0

  def term():
    nonlocal index
    if index >= len(tokens):
      raise ValueError('Missing licence')
    token = tokens[index]
    index += 1
    if token == '(':
      result = group()
      if index >= len(tokens) or tokens[index] != ')':
        raise ValueError('Unclosed group')
      index += 1
      return result
    if token.upper() in ('AND', 'OR', 'WITH') or not IDENTIFIER.fullmatch(token):
      raise ValueError('Invalid licence identifier')
    result = {atom(token)}
    if index < len(tokens) and tokens[index].upper() == 'WITH':
      index += 1
      if (index >= len(tokens) or tokens[index].upper() in ('AND', 'OR', 'WITH')
          or not IDENTIFIER.fullmatch(tokens[index])):
        raise ValueError('Invalid exception')
      index += 1
      return {'unknown'}
    return result

  def group():
    nonlocal index
    result = term()
    while index < len(tokens) and tokens[index].upper() in ('AND', 'OR'):
      index += 1
      result.update(term())
    return result

  result = group()
  if index != len(tokens):
    raise ValueError('Unexpected token')
  return result


def classify_license(value):
  if isinstance(value, dict):
    value = value.get('identifier')
  if not isinstance(value, str) or not value.strip():
    return 'unknown'
  value = value.strip()
  direct = atom(value)
  if direct != 'unknown':
    return direct
  try:
    states = expression_states(value)
  except ValueError:
    return 'unknown'
  if 'unknown' in states:
    return 'unknown'
  return next(iter(states)) if len(states) == 1 else 'mixed'


def summarize_licenses(applications):
  groups = {state: [] for state in STATES}
  identifiers = {}
  for name in sorted(applications):
    value = applications[name].get('license')
    state = classify_license(value)
    groups[state].append(name)
    identifiers[name] = value.get('identifier') if isinstance(value, dict) else value
  total = len(applications)
  count = len(groups['floss'])
  return {'spdx_version': POLICY['spdx_version'], 'source': POLICY['source'],
          **{state: len(names) for state, names in groups.items()},
          **{state + '_names': names for state, names in groups.items()},
          'floss_percent': round(100 * count / total, 1) if total else None,
          'identifiers': identifiers}
