"""Align client layouts with NexusForever models to borrow field names and find discrepancies.

Both sides are flattened to leaf sequences (nested structures expanded in place; arrays,
unions and conditions kept as groups that are aligned recursively) and aligned with a
Needleman-Wunsch style dynamic program. Matched leaves give names; width/kind mismatches
and unmatched leaves become discrepancy records.
"""
import re

GAP = 1.0
LEAF_KINDS = ('field', 'wstring', 'string', 'wstring_z', 'bytes', 'align')
GROUP_KINDS = ('array', 'union', 'cond', 'switch')


# ------------------------------------------------------------------ flattening
def flat_client(items, structs, owner, path=(), depth=0):
    out = []
    for it in items:
        k = it['kind']
        if k == 'struct':
            s = structs.get(it['ref'])
            if s is None or depth > 25:
                out.append({'kind': 'opaque', 'owner': owner, 'index': it['index']})
                continue
            sub = flat_client(s['items'], structs, it['ref'], path + ((owner, it['index'], it['ref']),), depth + 1)
            out.extend(sub)
        elif k in LEAF_KINDS:
            out.append({'kind': k, 'bits': it.get('bits'), 'owner': owner, 'index': it['index'], 'path': path,
                        'item': it})
        elif k == 'array':
            out.append({'kind': 'array', 'owner': owner, 'index': it['index'], 'path': path, 'item': it,
                        'items': flat_client(it['items'], structs, owner, path, depth + 1)})
        elif k == 'union':
            cases = {}
            for cv, c in it['cases'].items():
                if isinstance(c, dict):
                    s = structs.get(c['ref'])
                    cases[cv] = flat_client(s['items'], structs, c['ref'],
                                            path + ((owner, it['index'], c['ref']),), depth + 1) if s else []
                else:
                    cases[cv] = flat_client(c, structs, owner, path, depth + 1)
            out.append({'kind': 'union', 'owner': owner, 'index': it['index'], 'path': path, 'item': it,
                        'cases': cases})
        elif k == 'cond':
            out.append({'kind': 'cond', 'owner': owner, 'index': it['index'], 'path': path, 'item': it,
                        'then': flat_client(it['then'], structs, owner, path, depth + 1),
                        'else': flat_client(it['else'], structs, owner, path, depth + 1)})
        else:
            out.append({'kind': 'opaque', 'owner': owner, 'index': it.get('index')})
    return out


def flat_nf(ops, chain=(), depth=0):
    out = []
    for o in ops:
        k = o['kind']
        if k in ('struct', 'vector3', 'packed_vector3') and depth < 25:
            items = o.get('items')
            cls = o.get('class') or ''
            if k == 'packed_vector3' or (k == 'vector3' and not items):
                bits = 16 if k == 'packed_vector3' else 32
                for ax in 'XYZ':
                    out.append({'kind': 'field', 'bits': bits, 'name': f'{o.get("name")}.{ax}',
                                'chain': chain + ((cls or 'Vector3', o.get('name')),), 'nftype': 'float',
                                'default_bits': False})
                continue
            if not items:
                out.append({'kind': 'nfstruct_opaque', 'name': o.get('name'), 'class': cls,
                            'chain': chain + ((cls, o.get('name')),)})
                continue
            out.extend(flat_nf(items, chain + ((cls, o.get('name')),), depth + 1))
        elif k == 'field':
            out.append(dict(o, chain=chain))
        elif k in ('wstring', 'string', 'wstring_z', 'bytes', 'align'):
            out.append(dict(o, chain=chain))
        elif k == 'array':
            out.append({'kind': 'array', 'name': o.get('name'), 'chain': chain,
                        'items': flat_nf(o['items'], chain, depth + 1), 'count': o.get('count')})
        elif k == 'cond':
            out.append({'kind': 'cond', 'text': o['text'], 'chain': chain,
                        'then': flat_nf(o['then'], chain, depth + 1), 'else': flat_nf(o['else'], chain, depth + 1)})
        elif k == 'switch':
            out.append({'kind': 'switch', 'text': o['text'], 'chain': chain,
                        'cases': [(lab, flat_nf(c, chain, depth + 1)) for lab, c in o['cases']]})
        else:
            out.append({'kind': 'unknown', 'text': o.get('text', ''), 'chain': chain})
    return out


# ------------------------------------------------------------------ alignment
def pair_cost(c, n):
    ck, nk = c['kind'], n['kind']
    if ck == 'field' and nk == 'field':
        if n.get('bits') is None or n['bits'] == c['bits']:
            return 0.0
        return 0.55
    if ck in ('wstring', 'string', 'wstring_z', 'bytes') and nk == ck:
        return 0.0
    if ck in ('wstring', 'string', 'wstring_z') and nk in ('wstring', 'string', 'wstring_z'):
        return 0.5
    if ck == 'array' and nk == 'array':
        return 0.1
    if ck == 'bytes' and nk == 'array':
        return 0.4      # client reads an integer array as raw bit-packed bytes: same wire format
    if ck == 'union' and nk in ('switch', 'cond', 'nfstruct_opaque'):
        return 0.3
    if ck == 'cond' and nk in ('cond', 'switch'):
        return 0.2
    if ck == 'opaque' or nk in ('unknown',):
        return 1.5
    return 3.0


def align(cs, ns):
    """Return list of (client_item|None, nf_item|None, cost)."""
    m, n = len(cs), len(ns)
    if m * n > 250000:
        # very large: positional pairing
        out = []
        for i in range(max(m, n)):
            a = cs[i] if i < m else None
            b = ns[i] if i < n else None
            out.append((a, b, pair_cost(a, b) if a and b else GAP))
        return out
    INF = float('inf')
    D = [[0.0] * (n + 1) for _ in range(m + 1)]
    for i in range(1, m + 1):
        D[i][0] = i * GAP
    for j in range(1, n + 1):
        D[0][j] = j * GAP
    for i in range(1, m + 1):
        ci = cs[i - 1]
        row, prev = D[i], D[i - 1]
        for j in range(1, n + 1):
            row[j] = min(prev[j - 1] + pair_cost(ci, ns[j - 1]), prev[j] + GAP, row[j - 1] + GAP)
    out = []
    i, j = m, n
    while i > 0 or j > 0:
        if i > 0 and j > 0 and abs(D[i][j] - (D[i - 1][j - 1] + pair_cost(cs[i - 1], ns[j - 1]))) < 1e-9:
            out.append((cs[i - 1], ns[j - 1], pair_cost(cs[i - 1], ns[j - 1])))
            i, j = i - 1, j - 1
        elif i > 0 and abs(D[i][j] - (D[i - 1][j] + GAP)) < 1e-9:
            out.append((cs[i - 1], None, GAP))
            i -= 1
        else:
            out.append((None, ns[j - 1], GAP))
            j -= 1
    out.reverse()
    return out


def nf_case_value(label, enums):
    label = label.strip()
    try:
        return int(label, 0)
    except ValueError:
        pass
    m = re.match(r'([\w\.]+)\.(\w+)$', label)
    if m and enums is not None:
        ev = enums.get(m.group(1).split('.')[-1], {}).get(m.group(2))
        if ev is not None:
            return ev
    return None


class Joiner:
    def __init__(self, enums=None):
        self.enums = enums or {}

    def run(self, client_flat, nf_flat, where):
        """Align and collect (names, discrepancies, stats)."""
        res = {'names': [], 'disc': [], 'matched': 0, 'exact': 0, 'client_leaves': 0, 'nf_leaves': 0,
               'struct_map': [], 'notes': [], 'opaque_used': 0}
        self._align(client_flat, nf_flat, where, res)
        return res

    @staticmethod
    def solid_flags(pairs):
        """A matched leaf is 'solid' when its level aligns perfectly or it sits in a run of at
        least three consecutive exact matches; only solid matches lend names."""
        st = []
        for c, n, cost in pairs:
            if c is None or n is None:
                st.append('X')
            elif c['kind'] == 'bytes' and n['kind'] == 'array':
                st.append('E')
            elif c['kind'] in LEAF_KINDS:
                exact = (c['kind'] == n['kind'] and (c['kind'] != 'field' or n.get('bits') is None
                                                       or n['bits'] == c['bits']))
                st.append('E' if exact else 'X')
            elif cost < 3.0:
                st.append('G')
            else:
                st.append('X')
        if 'X' not in st:
            return [True] * len(st)
        flags = [False] * len(st)
        i = 0
        while i < len(st):
            if st[i] == 'X':
                i += 1
                continue
            j = i
            while j < len(st) and st[j] != 'X':
                j += 1
            ne = sum(1 for k in range(i, j) if st[k] == 'E')
            widths = {pairs[k][0].get('bits') for k in range(i, j) if st[k] == 'E'}
            anchored = i == 0 or j == len(st)
            ok = ne >= 4 or (ne >= 3 and len(widths) > 1) or (anchored and ne >= 2)
            for k in range(i, j):
                flags[k] = ok
            i = j
        return flags

    def _align(self, cs, ns, where, res):
        pairs = align(cs, ns)
        # adjacent fields whose widths are swapped: an order disagreement, not two width errors
        k = 0
        while k + 1 < len(pairs):
            (c1, n1, _), (c2, n2, _) = pairs[k], pairs[k + 1]
            if (c1 and n1 and c2 and n2 and c1['kind'] == n1['kind'] == c2['kind'] == n2['kind'] == 'field'
                    and c1['bits'] != c2['bits'] and n1.get('bits') == c2['bits'] and n2.get('bits') == c1['bits']):
                pairs[k], pairs[k + 1] = (c1, n2, 0.0), (c2, n1, 0.0)
                res['disc'].append({'type': 'order', 'where': where, 'first': nf_name(n2), 'second': nf_name(n1),
                                    'first_bits': c1['bits'], 'second_bits': c2['bits'],
                                    'owner': c1['owner'], 'index': c1['index']})
                k += 2
            else:
                k += 1
        solid = self.solid_flags(pairs)
        for (c, n, cost), is_solid in zip(pairs, solid):
            if c is not None and c['kind'] in LEAF_KINDS:
                res['client_leaves'] += 1
            if n is not None and n['kind'] in LEAF_KINDS:
                res['nf_leaves'] += 1
            if c is None:
                if n['kind'] in LEAF_KINDS:
                    res['disc'].append({'type': 'extra_in_nf', 'where': where, 'nf': nf_desc(n)})
                elif n['kind'] not in ('unknown',):
                    res['disc'].append({'type': 'extra_in_nf', 'where': where, 'nf': nf_desc(n)})
                continue
            if n is None:
                res['disc'].append({'type': 'missing_in_nf', 'where': where, 'client': client_desc(c),
                                    'owner': c.get('owner'), 'index': c.get('index')})
                continue
            ck, nk = c['kind'], n['kind']
            if cost >= 3.0 or (ck == 'opaque' or nk == 'unknown'):
                res['disc'].append({'type': 'kind', 'where': where, 'client': client_desc(c), 'nf': nf_desc(n),
                                    'owner': c.get('owner'), 'index': c.get('index')})
                continue
            if ck == 'bytes' and nk == 'array':
                res['matched'] += 1
                res['exact'] += 1
                res['names'].append((c['owner'], c['index'], n.get('name'), nf_path(n), is_solid))
                res['notes'].append({'where': where, 'note': f'client reads {n.get("name")} as raw bytes'})
                continue
            if ck in LEAF_KINDS:
                res['matched'] += 1
                name = nf_name(n)
                exact = not (ck == 'field' and n.get('bits') is not None and n['bits'] != c['bits']) and ck == nk
                res['names'].append((c['owner'], c['index'], name, nf_path(n), exact and is_solid))
                if ck == 'field' and n.get('bits') is not None and n['bits'] != c['bits']:
                    res['disc'].append({'type': 'width', 'where': where, 'name': name, 'client_bits': c['bits'],
                                        'nf_bits': n['bits'], 'nf_default': n.get('default_bits', False),
                                        'nftype': n.get('nftype'), 'owner': c['owner'], 'index': c['index']})
                elif ck != nk:
                    res['disc'].append({'type': 'kind', 'where': where, 'client': client_desc(c),
                                        'nf': nf_desc(n), 'owner': c['owner'], 'index': c['index']})
                else:
                    res['exact'] += 1
                continue
            # groups
            if ck == 'array' and nk == 'array':
                if n.get('name'):
                    res['names'].append((c['owner'], c['index'], n['name'], nf_path(n), True))
                self._align(c['items'], n['items'], where + f' > {n.get("name") or "array"}[]', res)
            elif ck == 'cond' and nk == 'cond':
                self._align(c['then'], n['then'], where + ' > if', res)
                self._align(c['else'], n['else'], where + ' > else', res)
            elif ck == 'cond' and nk == 'switch':
                pass
            elif ck == 'union' and nk == 'nfstruct_opaque':
                res['opaque_used'] += 1
                if n.get('name'):
                    res['names'].append((c['owner'], c['index'], n['name'], nf_path(n), True))
            elif ck == 'union' and nk == 'switch':
                chain = n.get('chain') or ()
                if chain and chain[-1][1]:
                    res['names'].append((c['owner'], c['index'], chain[-1][1], nf_path(n), True))
                nf_cases = {}
                for lab, body in n['cases']:
                    v = nf_case_value(lab, self.enums)
                    if v is not None:
                        nf_cases[v] = body
                for cv, body in c['cases'].items():
                    try:
                        iv = int(cv)
                    except ValueError:
                        continue
                    if iv in nf_cases:
                        self._align(body, nf_cases[iv], where + f' > case {iv}', res)
            elif ck == 'union' and nk == 'cond':
                # 'if (x == 1) ... else ...' style unions: only two-way
                if set(c['cases']) <= {'0', '1'}:
                    m = re.search(r'==\s*(\d+)', n['text'])
                    if m:
                        one = int(m.group(1))
                        if str(one) in c['cases']:
                            self._align(c['cases'][str(one)], n['then'], where + f' > case {one}', res)
                        other = '0' if one == 1 else '1'
                        if other in c['cases']:
                            self._align(c['cases'][other], n['else'], where + f' > case {other}', res)


def nf_name(n):
    name = n.get('name') or ''
    return name


def nf_path(n):
    chain = n.get('chain') or ()
    parts = [p for _, p in chain if p and p not in ('o', 'u', 'i', 'x', 'member', 'markerInfo')]
    nm = n.get('name') or ''
    return '.'.join(parts + [nm]) if parts else nm


def nf_desc(n):
    k = n['kind']
    if k == 'field':
        return f'{n.get("name")}: {n.get("bits")} bits{" (implicit default)" if n.get("default_bits") else ""}'
    if k in ('array', 'cond', 'switch'):
        return f'{k} {n.get("name") or n.get("text") or ""}'.strip()
    return f'{k} {n.get("name") or n.get("text") or ""}'.strip()


def client_desc(c):
    k = c['kind']
    if k == 'field':
        return f'{c["bits"]}-bit field'
    return k
