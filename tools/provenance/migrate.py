"""One-shot migration of the generated data files to `provenance` + `basis`.

    python -I tools/provenance/migrate.py

Generated files go through canon.canonicalise (rewritten in the style of the
original). Hand-formatted files are edited as text so their layout survives.
Safe to run again: a file with nothing left to rename is not touched.
"""
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import canon  # noqa: E402

DATA = os.path.join(HERE, '..', '..', 'apps', 'bezgelor_data', 'priv', 'data')
TEXT_EDIT = {'public_event_definitions.json', 'public_event_pvp.json',
             'instances/halls-of-the-bloodsworn.json', 'instances/walatiki-temple.json'}
FILES = ['designed_spawns.json', 'public_event_definitions.json', 'public_event_dungeons.json',
         'public_event_expeditions.json', 'public_event_pvp.json'] + \
        ['instances/' + f for f in sorted(os.listdir(os.path.join(DATA, 'instances')))]

SRC = re.compile(r'"source": "(derived|guess|reference)"')
LABEL = re.compile(r'"label": ("(?:[^"\\]|\\.)*")')


def text_edit(text):
    text = SRC.sub(r'"provenance": "\1"', text)

    def lab(m):
        s = json.loads(m.group(1))
        if not canon._LABEL_RE.match(s):
            return m.group(0)
        return '"provenance": "%s", "basis": %s' % (canon.classify(s), m.group(1))
    return LABEL.sub(lab, text)


def designed_spawns(doc):
    for s in doc['spawns']:
        if 'label' in s:
            s['basis'] = s.pop('label')
            s['provenance'] = 'guess' if s['basis'].endswith(': guess') else 'derived'
    doc['_comment'] = doc['_comment'].replace('its `label` says', 'its `basis` says')
    return doc


def main():
    for f in FILES:
        p = os.path.join(DATA, f)
        text = open(p).read()
        if f in TEXT_EDIT:
            new = text_edit(text)
            if new != text:
                open(p, 'w').write(new)
                print('text-edited', f)
            continue
        doc = json.loads(text)
        if f == 'designed_spawns.json':
            designed_spawns(doc)
        canon.canonicalise(doc)
        canon.dump_like(p, doc, text)
        print('canonicalised', f)


if __name__ == '__main__':
    main()
