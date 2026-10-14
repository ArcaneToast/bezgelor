#!/usr/bin/env python3
"""Write docs/community/wildstar-delta.md: how Bezgelor differs from retail WildStar.

    python -I tools/provenance/report.py            # (re)write the document
    python -I tools/provenance/report.py --check    # exit 1 when the committed copy is stale

Reads, with the same rules as BezgelorData.Provenance (apps/bezgelor_data):
  * apps/bezgelor_data/priv/provenance.json and the data files it classifies
    (every record with a `provenance` field; see docs/design/provenance.md);
  * docs/design/designed-values.md (behaviour and numbers chosen in code).
The output has no timestamps: the same inputs give the same bytes.
"""
import collections
import json
import os
import re
import sys

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
DATA = os.path.join(ROOT, 'apps', 'bezgelor_data', 'priv', 'data')
REGISTRY = os.path.join(ROOT, 'apps', 'bezgelor_data', 'priv', 'provenance.json')
DESIGNED = os.path.join(ROOT, 'docs', 'design', 'designed-values.md')
OUT = os.path.join(ROOT, 'docs', 'community', 'wildstar-delta.md')

CLASSES = ('reference', 'derived', 'guess')
MAX_BASIS = 300

THEMES = [
    'Instances and bosses', 'Open world and spawns', 'Quests, paths and progression',
    'New player experience', 'PvP', 'Housing', 'Crafting', 'Economy and items',
    'Combat and classes', 'Social', 'Server and tooling',
]
THEME_ALIAS = {'Quests and paths': 'Quests, paths and progression', 'Economy': 'Economy and items'}

# designed-values.md area heading (prefix) -> theme
DESIGNED_THEME = [
    ('Combat', 'Combat and classes'), ('Spells', 'Combat and classes'), ('Death', 'Combat and classes'),
    ('Classes', 'Combat and classes'), ('Abilities', 'Combat and classes'), ('Encounter simulator', 'Instances and bosses'),
    ('Experience', 'Quests, paths and progression'), ('Quests', 'Quests, paths and progression'),
    ('Paths', 'Quests, paths and progression'), ('Challenges', 'Quests, paths and progression'),
    ('Achievements', 'Quests, paths and progression'), ('Lore', 'Quests, paths and progression'),
    ('Loot', 'Economy and items'), ('Inventory', 'Economy and items'), ('Bank', 'Economy and items'),
    ('Economy', 'Economy and items'), ('Trade', 'Economy and items'), ('Marketplace', 'Economy and items'),
    ('Storefront', 'Economy and items'), ('Account layer', 'Economy and items'), ('Mail', 'Social'),
    ('Designed spawns', 'Open world and spawns'), ('Travel', 'Open world and spawns'), ('Mounts', 'Open world and spawns'),
    ('Public events', 'Open world and spawns'),
    ('Combat Training Room', 'Instances and bosses'), ('Instances', 'Instances and bosses'),
    ('Instanced maps', 'Instances and bosses'), ('Zone scripting', 'Instances and bosses'),
    ('Matching', 'Instances and bosses'), ('Ruins of Kel Voreth', 'Instances and bosses'),
    ('New player experience', 'New player experience'),
    ('Battlegrounds', 'PvP'), ('Duels', 'PvP'),
    ('Housing', 'Housing'), ('Tradeskills', 'Crafting'),
    ('Groups', 'Social'), ('Chat', 'Social'), ('Social', 'Social'), ('Guilds', 'Social'),
]


def theme_of_designed(area):
    for prefix, theme in sorted(DESIGNED_THEME, key=lambda p: -len(p[0])):
        if area.startswith(prefix):
            return theme
    return 'Server and tooling'


def nonempty(v):
    return isinstance(v, str) and v.strip() != ''


# -- data files ----------------------------------------------------------------------

def own_name(m):
    for k in ('name', 'ability', 'id', 'text', 'title'):
        v = m.get(k)
        if isinstance(v, (str, int)) and not isinstance(v, bool):
            return str(v)
    return None


def citation(m):
    s = m.get('source')
    return s if isinstance(s, str) and s not in CLASSES else None


def walk(o, path, name, basis, out):
    if isinstance(o, dict):
        name = own_name(o) or name
        for b in (o.get('basis'), citation(o)):
            if nonempty(b):
                basis = b
                break
        if 'provenance' in o:
            out.append((join(path), name, o, basis))
        for k, v in o.items():
            walk(v, path + [k], name, basis, out)
    elif isinstance(o, list):
        for i, v in enumerate(o):
            walk(v, path + ['[%d]' % i], name, basis, out)


def join(path):
    s = ''
    for p in path:
        if p.startswith('['):
            s += p
        else:
            s = p if not s else s + '.' + p
    return s


def data_records(reg):
    recs = []
    names = {}
    files = []
    for root, _, fs in os.walk(DATA):
        for fn in fs:
            if fn.endswith('.json'):
                files.append(os.path.relpath(os.path.join(root, fn), DATA))
    files.sort()
    record_files = sorted(list(reg['records']) + [f for f in files if f.startswith('instances/')])
    for f in record_files:
        with open(os.path.join(DATA, f)) as fh:
            doc = json.load(fh)
        if f in reg['records']:
            area = reg['records'][f]['area']
        else:
            area = reg['instance_areas'].get(doc.get('kind'), reg['instance_default_area'])
        names[f] = doc.get('name') if isinstance(doc, dict) else None
        found = []
        walk(doc, [], None, None, found)
        for path, name, rec, basis in found:
            recs.append(dict(file=f, area=area, path=path, name=name, provenance=rec['provenance'], basis=basis))
    for f, c in sorted(reg['files'].items()):
        recs.append(dict(file=f, area=c['area'], path='(whole file)', name=None, provenance=c['provenance'], basis=c['basis']))
    return recs, names


def split_area(area):
    theme, _, sub = area.partition(': ')
    return THEME_ALIAS.get(theme, theme), (sub or theme)


# -- designed-values.md ---------------------------------------------------------------

def parse_designed():
    area = None
    entries = []
    cur = None
    for ln in open(DESIGNED).read().split('\n'):
        if ln.startswith('## '):
            if cur:
                entries.append(cur)
            cur = None
            area = ln[3:].strip()
            continue
        if ln.startswith('### '):
            continue
        if ln.startswith('- ') and area and area != 'How to change a value':
            if cur:
                entries.append(cur)
            cur = {'area': area, 'text': ln[2:]}
        elif cur is not None and ln.startswith('  '):
            cur['text'] += ' ' + ln.strip()
        elif cur is not None:
            entries.append(cur)
            cur = None
    if cur:
        entries.append(cur)
    for e in entries:
        t = e['text']
        m = re.findall(r'Status:\s*(.*?)\.?\s*$', t)
        if m:
            st = m[-1]
        else:
            parts = t.split(' — ')
            st = parts[-1] if len(parts) >= 4 else ''
        e['status'] = st
        low = st.lower()
        if 'guess' in low or 'basis unknown' in low or 'to tune' in low:
            e['kind'] = 'guess'
        elif low.startswith('nf deviation') or 'nf deviation' in low:
            e['kind'] = 'nf deviation'
        elif low.startswith(('derived', 'reference', 'client', 'from the client')):
            e['kind'] = 'derived'
        else:
            e['kind'] = 'designed'
        e['title'] = entry_title(t)
    return entries


def entry_title(t):
    m = re.match(r'\*\*(.+?)\*\*', t) or re.match(r'`(.+?)`', t)
    s = m.group(1) if m else t
    s = re.sub(r'\s+', ' ', s).strip().rstrip(':')
    return s if len(s) <= 160 else s[:157] + '...'


# -- output ---------------------------------------------------------------------------

def md_escape(s):
    """Escape square brackets outside code spans.

    Names and bases come from client strings such as `[M][TELEGRAPH](at) Humanoid ...`; left as they
    are, Markdown reads `[TELEGRAPH](at)` as a link and drops the brackets. Code spans (between
    backticks) show a backslash literally, so they are left alone.
    """
    parts = re.split(r'(`[^`\n]*`)', s)
    return ''.join(p if p.startswith('`') and p.endswith('`') and len(p) > 1
                   else p.replace('[', '\\[').replace(']', '\\]') for p in parts)


# files whose records are a long generated list with one shared basis: listed as one line per basis
GROUPED_FILES = {'vendor_inventories.json'}
GROUP_MIN = 25  # ... when more than this many records share it


def clip(s, n=MAX_BASIS):
    s = re.sub(r'\s+', ' ', s or '').strip()
    return s if len(s) <= n else s[:n - 3].rstrip() + '...'


def counts_of(recs):
    c = collections.Counter(r['provenance'] for r in recs)
    return [c[k] for k in CLASSES]


def fmt_counts(c):
    return 'reference %d, derived %d, guess %d' % tuple(c)


def render():
    reg = json.load(open(REGISTRY))
    recs, names = data_records(reg)
    dv = parse_designed()

    total = counts_of(recs)
    by_theme = collections.defaultdict(lambda: collections.defaultdict(list))
    for r in recs:
        theme, sub = split_area(r['area'])
        by_theme[theme][sub].append(r)
    dv_theme = collections.defaultdict(lambda: collections.defaultdict(list))
    for e in dv:
        dv_theme[theme_of_designed(e['area'])][e['area']].append(e)

    L = []
    w = L.append
    w('# Bezgelor and WildStar: where we differ')
    w('')
    w('<!-- Generated by tools/provenance/report.py from the data files and docs/design/designed-values.md; do not edit by hand. -->')
    w('<!-- provenance-counts: reference=%d derived=%d guess=%d -->' % tuple(total))
    w('')
    w('Bezgelor is a WildStar server built from what the game client and earlier community work left behind. '
      'The client gives us tables, models, text and rules; it does not give us what the live servers knew: '
      'where most creatures stood, how every boss fought, what each vendor sold, what dropped from what. '
      'Where that is missing we fill the gap, and this document says where and how sure we are. '
      'It is for players who want to know what to expect, for contributors who want to improve a gap, '
      'and for testers who want to check the weakest parts first. '
      'How instances and bosses are tested and tuned, with results, is in [instance-testing.md](instance-testing.md). '
      'How our data compares with the facts harvested from archived retail sources is in '
      '[ground-truth-reconciliation.md](ground-truth-reconciliation.md).')
    w('')
    w('## How to read it')
    w('')
    w('Every piece of generated data carries one of three labels, and a short note on its basis:')
    w('')
    w('* **reference**: taken straight from a retail source. A client table row used as it is, the '
      'NexusForever world database (built from retail captures), or a cited public record such as an official '
      'patch note, a wiki page or a recorded guide. The citation is in the basis.')
    w('* **derived**: computed from client data by a rule we wrote. A spawn placed on a quest marker the client '
      'tables hold, a boss ability list read from the spell tables that name it, a position from a '
      'WorldLocation2 row. The inputs are retail; the combination is ours.')
    w('* **guess**: extrapolated or designed. Nothing retail says how it was. A boss ability cadence '
      'nobody published, a pack placed around a quest giver, a vendor stock list, a drop rate. '
      'The reasoning is in the basis, and it is open to correction.')
    w('')
    w('Raw client-table extracts are reference by definition and are not counted. '
      'Behaviour and numbers chosen in code rather than data (a swing timer, a respawn delay, a price formula) '
      'are listed in [docs/design/designed-values.md](../design/designed-values.md); '
      'the entries marked guess, basis unknown or to tune are included below. '
      'The convention is defined in [docs/design/provenance.md](../design/provenance.md). '
      'If you have retail knowledge that settles a guess, please say so: a screenshot, a video timestamp or '
      'a patch note is enough to turn a guess into a reference.')
    w('')
    w('## Summary')
    w('')
    w('Data records: **%s** (%d records).' % (fmt_counts(total), sum(total)))
    w('')
    w('| Game area | reference | derived | guess | chosen in code (guess / all) |')
    w('|---|---:|---:|---:|---:|')
    for theme in THEMES:
        subs = by_theme.get(theme, {})
        c = counts_of([r for rs in subs.values() for r in rs])
        es = [e for ee in dv_theme.get(theme, {}).values() for e in ee]
        w('| %s | %d | %d | %d | %d / %d |' % (theme, c[0], c[1], c[2], sum(1 for e in es if e['kind'] == 'guess'), len(es)))
    dvall = [e for e in dv]
    w('| **All** | %d | %d | %d | %d / %d |' % (total[0], total[1], total[2], sum(1 for e in dvall if e['kind'] == 'guess'), len(dvall)))
    w('')

    for theme in THEMES:
        subs = by_theme.get(theme, {})
        dvs = dv_theme.get(theme, {})
        if not subs and not dvs:
            continue
        w('## %s' % theme)
        w('')
        if subs:
            c = counts_of([r for rs in subs.values() for r in rs])
            w('Data: %s.' % fmt_counts(c))
            w('')
            for sub in sorted(subs):
                rs = subs[sub]
                w('### %s' % sub)
                w('')
                w('Guesses (%d of %d records; %s):' % (sum(1 for r in rs if r['provenance'] == 'guess'), len(rs), fmt_counts(counts_of(rs))))
                w('')
                guesses = [r for r in rs if r['provenance'] == 'guess']
                if not guesses:
                    w('None.')
                    w('')
                    continue
                by_file = collections.defaultdict(list)
                for r in guesses:
                    by_file[r['file']].append(r)
                for f in sorted(by_file):
                    label = names.get(f) or f
                    w('**%s** (`%s`):' % (md_escape(label), f))
                    w('')
                    # records that share one basis, in numbers (a generated list of hundreds): one line, with a sample
                    by_basis = collections.defaultdict(list)
                    for r in by_file[f]:
                        by_basis[r['basis']].append(r)
                    for r in by_file[f]:
                        group = by_basis[r['basis']]
                        if f in GROUPED_FILES and len(group) > GROUP_MIN:
                            if group[0] is r:
                                sample = ', '.join(md_escape(x['name'].replace('\n', ' ')) for x in group[:5] if x['name'])
                                w('* %d records (`%s` ... `%s`)%s: %s' % (
                                    len(group), group[0]['path'], group[-1]['path'], ' such as ' + sample if sample else '',
                                    md_escape(clip(r['basis'])) or 'no basis recorded'))
                            continue
                        rec = '`%s`' % r['path']
                        if r['name']:
                            rec += ' %s' % md_escape(r['name'].replace('\n', ' '))
                        w('* %s: %s' % (rec, md_escape(clip(r['basis'])) or 'no basis recorded'))
                    w('')
        if dvs:
            es = [e for ee in dvs.values() for e in ee]
            kinds = collections.Counter(e['kind'] for e in es)
            w('### Chosen in code')
            w('')
            w('%d entries in the designed-values register: %d guess or to tune, %d designed with a stated basis, '
              '%d deviations from NexusForever, %d taken from the client.' % (
                  len(es), kinds['guess'], kinds['designed'], kinds['nf deviation'], kinds['derived']))
            w('')
            for area in sorted(dvs):
                gs = [e for e in dvs[area] if e['kind'] == 'guess']
                w('**%s**: %d entries, %d guess or to tune.' % (area, len(dvs[area]), len(gs)))
                w('')
                for e in gs:
                    w('* %s (%s)' % (md_escape(e['title']), md_escape(clip(e['status'], 80))))
                if gs:
                    w('')
    return '\n'.join(L).rstrip('\n') + '\n'


def guess_index():
    """tools/provenance/guess_index.py: the compact copy of the same labels that `!guess` reads."""
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    import guess_index as gi
    return gi


def main():
    text = render()
    if '--check' in sys.argv:
        cur = open(OUT).read() if os.path.exists(OUT) else ''
        if cur != text:
            print('docs/community/wildstar-delta.md is stale: run python -I tools/provenance/report.py')
            sys.exit(1)
        if guess_index().stale():
            print('apps/bezgelor_data/priv/data/guess_index.json is stale: run python -I tools/provenance/report.py')
            sys.exit(1)
        return
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, 'w') as f:
        f.write(text)
    print('wrote', os.path.relpath(OUT, ROOT))
    guess_index().write()


if __name__ == '__main__':
    main()
