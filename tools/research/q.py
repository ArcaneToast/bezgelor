import pickle, re, sys
S = __import__('os').environ.get('RESEARCH_CACHE', __import__('os').path.join(__import__('os').path.dirname(__import__('os').path.abspath(__file__)), '.cache')) + '/'
T = pickle.load(open(S + 'tbl.pkl', 'rb'))
TX = T['text']
IDX = {}


def tx(i):
    return TX.get(i, '') if i else ''


def idx(t):
    if t not in IDX:
        rows = T[t]
        k = list(rows[0].keys())[0]
        IDX[t] = {r[k]: r for r in rows}
    return IDX[t]


def row(t, i):
    return idx(t).get(i)


def fields(t):
    return list(T[t][0].keys())


def textfields(r):
    return {k: tx(v) for k, v in r.items() if ('text' in k.lower() or 'name' in k.lower() or 'description' in k.lower() or 'tooltip' in k.lower()) and isinstance(v, int) and v and v in TX}


def find_text(pat, flags=re.I):
    rx = re.compile(pat, flags)
    return {k: v for k, v in TX.items() if rx.search(v)}


def creatures_named(pat):
    rx = re.compile(pat, re.I)
    out = []
    for r in T['Creature2']:
        n = tx(r.get('localizedTextIdName'))
        if n and rx.search(n):
            out.append((r['ID'], n, r))
    return out


def spells_named(pat):
    rx = re.compile(pat, re.I)
    out = []
    for b in T['Spell4Base']:
        n = tx(b.get('localizedTextIdName'))
        if n and rx.search(n):
            out.append((b['ID'], n, b))
    return out
