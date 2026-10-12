"""Canonical provenance fields for generated data (docs/design/provenance.md).

Every record in a generated data file carries

    "provenance": "reference" | "derived" | "guess"
    "basis":      free text (required for guess and reference)

Older generators wrote the class as `source` (instances) or as a free-text
`label` ("derived (spell) / guess (cadence)", "designed. ..."). `canonicalise`
rewrites those in place; generators call it just before writing, so
regeneration keeps the canonical fields. A `source` that is not a class (a URL,
a file name) is a citation and is left alone.
"""
import json
import re

CLASSES = ('reference', 'derived', 'guess')
_LABEL_RE = re.compile(r'^\s*(derived|guess|reference|designed|partly|started by)\b', re.I)


def classify(text):
    """Free-text label -> reference | derived | guess.

    A label naming a guess anywhere is a guess; otherwise the first class named
    wins; `designed` (a choice with no source) and anything unrecognised is a guess.
    """
    t = (text or '').lower()
    if 'guess' in t:
        return 'guess'
    for c in ('reference', 'derived'):
        if t.lstrip().startswith(c):
            return c
    return 'guess'


def canonicalise(obj):
    """Rewrite class-valued `source` and class-like `label` to `provenance` + `basis`, in place."""
    if isinstance(obj, list):
        for x in obj:
            canonicalise(x)
        return obj
    if not isinstance(obj, dict):
        return obj
    label = obj.get('label')
    if 'provenance' in obj and isinstance(label, str) and _LABEL_RE.match(label):
        obj.pop('label')  # a class-word label next to a provenance repeats it
        if label.strip().lower() not in CLASSES:
            basis = obj.get('basis')
            obj['basis'] = f'{label}; {basis}' if basis else label
    if 'provenance' not in obj:
        src = obj.get('source')
        if isinstance(src, str) and src in CLASSES:
            obj['provenance'] = obj.pop('source')
        elif isinstance(label, str) and _LABEL_RE.match(label):
            obj.pop('label')
            obj['provenance'] = classify(label)
            if label.strip().lower() not in CLASSES:
                basis = obj.get('basis')
                obj['basis'] = f'{label}; {basis}' if basis else label
    if obj.get('provenance') in ('guess', 'reference') and not _nonempty(obj.get('basis')):
        for k in ('note', 'text', 'description'):  # the record's own words are its basis
            if _nonempty(obj.get(k)):
                obj['basis'] = obj[k]
                break
        else:
            if obj.get('provenance') == 'guess':
                vals = ', '.join(f'{k}={v}' for k, v in obj.items()
                                 if k not in ('provenance', 'basis') and isinstance(v, (str, int, float)))
                obj['basis'] = 'no published value, extrapolated (' + vals + ')'
    for v in obj.values():
        if isinstance(v, (dict, list)):
            canonicalise(v)
    encounters = obj.get('encounters')
    if isinstance(encounters, list):
        for e in encounters:  # an encounter known only from a cited page
            if isinstance(e, dict) and not _has_provenance(e) and _nonempty(e.get('notes')):
                e['provenance'] = 'reference' if '(reference' in e['notes'] else 'guess'
                e['basis'] = e['notes']
    return obj


def _nonempty(v):
    return isinstance(v, str) and v.strip() != ''


def _has_provenance(o):
    if isinstance(o, dict):
        return 'provenance' in o or any(_has_provenance(v) for v in o.values())
    if isinstance(o, list):
        return any(_has_provenance(v) for v in o)
    return False


def dump_like(path, doc, original_text):
    """Write `doc` to `path` with the indent/ascii style of `original_text`."""
    lines = original_text.split('\n', 2)
    m = re.match(r'^( +)"', lines[1]) if len(lines) > 1 else None
    indent = len(m.group(1)) if m else None
    ascii_ = '\\u' in original_text
    sep = (',', ':') if indent is None else None
    out = json.dumps(doc, indent=indent, ensure_ascii=ascii_, separators=sep)
    if original_text.endswith('\n'):
        out += '\n'
    with open(path, 'w') as f:
        f.write(out)


if __name__ == '__main__':
    import sys
    for p in sys.argv[1:]:
        text = open(p).read()
        doc = json.loads(text)
        canonicalise(doc)
        dump_like(p, doc, text)
        print('canonicalised', p)
