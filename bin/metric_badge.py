"""Shared SVG renderer for repository metrics (standard library only)."""

from xml.sax.saxutils import escape, quoteattr


def ratio_color(covered, total, percent):
  if percent is None:
    return '#9f9f9f'
  if covered == total:
    return '#1a7f37'
  percent = 100 * covered / total
  if percent < 25:
    return '#d1242f'
  if percent < 50:
    return '#bc4c00'
  if percent < 75:
    return '#9a6700'
  return '#2e7d32'


def ratio_message(covered, total, percent):
  if percent is None:
    return 'unknown'
  if covered != total and f'{percent:.1f}%' == '100.0%':
    return '<100%'
  return f'{percent:.1f}%'


def badge(label, message, color, detail, *, left=None):
  title = escape(f'{label}: {message} ({detail})')
  left = 26 + len(label) * 7 if left is None else left
  label_center = (left + 18) / 2
  right = 12 + len(message) * 7
  width = left + right
  center = left + right / 2
  # Octicons mark-github-16, MIT, copyright GitHub Inc. See licenses/octicons.txt.
  mark = ('M6.766 11.328c-2.063-.25-3.516-1.734-3.516-3.656 0-.781.281-1.625.75-2.188'
          '-.203-.515-.172-1.609.063-2.062.625-.078 1.468.25 1.968.703.594-.187 1.219-.281 1.985-.281'
          '.765 0 1.39.094 1.953.265.484-.437 1.344-.765 1.969-.687.218.422.25 1.515.046 2.047'
          '.5.593.766 1.39.766 2.203 0 1.922-1.453 3.375-3.547 3.64.531.344.89 1.094.89 1.954'
          'v1.625c0 .468.391.734.86.547C13.781 14.359 16 11.53 16 8.03 16 3.61 12.406 0 7.984 0'
          ' 3.563 0 0 3.61 0 8.031a7.88 7.88 0 0 0 5.172 7.422c.422.156.828-.125.828-.547v-1.25'
          'c-.219.094-.5.156-.75.156-1.031 0-1.64-.562-2.078-1.609-.172-.422-.36-.672-.719-.719'
          '-.187-.015-.25-.093-.25-.187 0-.188.313-.328.625-.328.453 0 .844.281 1.25.86'
          '.313.452.64.655 1.031.655s.641-.14 1-.5c.266-.265.47-.5.657-.656')
  return (f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="20" role="img" '
          f'aria-label={quoteattr(f"{label}: {message}")}>\n'
          f'  <title>{title}</title>\n'
          '  <!-- GitHub Octicons mark, MIT; copyright (c) 2026 GitHub Inc. See licenses/octicons.txt. -->\n'
          f'  <clipPath id="r"><rect width="{width}" height="20" rx="3"/></clipPath>\n'
          '  <linearGradient id="s" x1="0%" y1="0%" x2="0%" y2="100%"><stop offset="0%" stop-color="#fff" stop-opacity=".18"/>'
          '<stop offset="100%" stop-color="#000" stop-opacity=".16"/></linearGradient>\n'
          '  <linearGradient id="label" x1="0%" y1="0%" x2="0%" y2="100%">'
          '<stop offset="0%" stop-color="#434b51"/><stop offset="50%" stop-color="#33393e"/>'
          '<stop offset="100%" stop-color="#262c31"/></linearGradient>\n'
          '  <g clip-path="url(#r)">\n'
          f'    <rect width="{left}" height="20" fill="url(#label)"/>\n'
          f'    <rect x="{left}" width="{right}" height="20" fill="{color}"/>\n'
          f'    <rect x="{left}" width="{right}" height="20" fill="url(#s)"/>\n'
          '  </g>\n'
          f'  <path d="{mark}" transform="translate(5 3) scale(.875)" fill="#949ca5"/>\n'
          '  <g text-anchor="middle" font-family="Verdana,Geneva,DejaVu Sans,sans-serif" '
          'font-size="11" text-rendering="geometricPrecision">\n'
          f'    <text x="{label_center:g}" y="15" fill="#010101" fill-opacity=".3" aria-hidden="true">{escape(label)}</text>\n'
          f'    <text x="{label_center:g}" y="14" fill="#fff">{escape(label)}</text>\n'
          f'    <text x="{center:g}" y="15" fill="#010101" fill-opacity=".3" aria-hidden="true">{escape(message)}</text>\n'
          f'    <text x="{center:g}" y="14" fill="#fff">{escape(message)}</text>\n'
          '  </g>\n</svg>\n')

