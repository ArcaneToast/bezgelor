"""Normalise raw extractor output into a clean, JSON-serialisable layout tree.

A layout is a list of items:
  {"kind": "field", "type": "uint", "bits": 14, "offset": 4}
  {"kind": "wstring", "offset": 8}
  {"kind": "bytes", "count": <countref>, "aligned": bool}
  {"kind": "struct", "ref": "S_14008c0d0"}                 (nested structure, by name)
  {"kind": "array", "count": <countref>, "items": [...]}
  {"kind": "union", "discriminant": <ref>, "cases": {"0": [...] | {"ref":..}}, "bound": n}
  {"kind": "cond", "ref": <ref>, "test": "== 3", "then": [...], "else": [...]}
  {"kind": "opaque", "note": "..."}
countref / ref: {"field": <index path string e.g. "3">} | {"const": n} | {"text": "..."}
Field references are resolved from struct byte offsets to the index of the field that
was read into that offset earlier in the same structure.
"""
from extract import S


def addr_key(a):
    """Hashable key for a symbolic address."""
    if a is None or a.k != 'ADDR':
        return None
    if a.a == S:
        return ('S', a.b)
    if a.a.k == 'P':
        return ('P', addr_key(a.a.a), a.b)
    if a.a.k == 'LOC':
        return ('L', a.a.a, a.b)
    return None


class Builder:
    def __init__(self, ex, role):
        self.ex = ex
        self.role = role
        self.structs = {}      # name -> {"fn":..., "items":..., "status":..., "issues":[...]}
        self.order = []

    def struct_name(self, fnaddr):
        from extract import KNOWN_STRUCTS
        return KNOWN_STRUCTS.get(fnaddr, f'S_{fnaddr:x}')

    def build_struct(self, fnaddr):
        name = self.struct_name(fnaddr)
        if name in self.structs:
            return name
        self.structs[name] = None
        raw = self.ex.struct(fnaddr, self.role)
        if raw is None:  # recursion
            self.structs[name] = {'fn': f'0x{fnaddr:x}', 'items': [], 'status': 'failed',
                                  'issues': ['recursive structure']}
            return name
        ctx = {'fields': {}, 'issues': list(raw['issues']), 'counter': [0], 'alloc': raw.get('alloc', {})}
        items = self.items(raw['nodes'], ctx, prefix='')
        self.structs[name] = {'fn': f'0x{fnaddr:x}', 'items': items, 'status': raw['status'],
                              'issues': ctx['issues']}
        self.order.append(name)
        return name

    def ref(self, load, ctx):
        if load is None:
            return {'text': 'unknown'}
        key = addr_key(load.a)
        if key in ctx['fields']:
            return {'field': ctx['fields'][key]}
        ctx['issues'].append(f'reference to unread offset {key}')
        return {'text': f'value at {key}'}

    def countref(self, c, ctx):
        if c is None:
            return {'text': 'unknown'}
        if 'const' in c:
            return {'const': c['const']}
        if 'load' in c:
            return self.ref(c['load'], ctx)
        return {'text': c.get('text', '?')}

    def symcount(self, sym, ctx, elem=1):
        """Byte count symbol (bytes primitive) -> countref (in bytes)."""
        if sym is None:
            return {'text': '?'}
        if sym.k == 'C':
            return {'const': sym.a}
        if sym.k == 'LOAD':
            r = self.ref(sym, ctx)
            return r
        if sym.k == 'MUL' and sym.a.k == 'LOAD':
            r = dict(self.ref(sym.a, ctx))
            r['times'] = sym.b
            return r
        return {'text': repr(sym)}

    def items(self, nodes, ctx, prefix):
        out = []
        for n in nodes:
            k = n['k']
            idx = str(ctx['counter'][0]) if not prefix else f'{prefix}.{len(out)}'
            if k in ('field', 'wstring', 'string', 'wstring_z', 'bytes', 'bytes_aligned', 'struct'):
                item = {'kind': 'bytes' if k.startswith('bytes') else k}
                if k == 'field':
                    item['type'] = n['type']
                    item['bits'] = n['bits']
                    if n.get('bool'):
                        item['bool'] = True
                    if 'const' in n:
                        item['const'] = n['const']
                if k.startswith('bytes'):
                    item['aligned'] = (k == 'bytes_aligned')
                    if n.get('via_ptr'):
                        item['via_ptr'] = True
                    if self.role == 'pack' and n['count'] is not None and n['count'].k == 'ADDR' and n['addr'] is not None \
                            and n['count'].a == n['addr'].a:
                        item['count'] = {'const': n['count'].b - n['addr'].b}
                    else:
                        item['count'] = self.symcount(n['count'], ctx)
                if k == 'struct':
                    item['ref'] = self.build_struct(n['fn'])
                if k == 'wstring_z':
                    item['max'] = n.get('max')
                a = n.get('addr')
                key = addr_key(a)
                if key is not None:
                    if key[0] != 'L':
                        item['offset'] = key[-1]
                    ctx['fields'][key] = idx
                item['index'] = idx
                out.append(item)
                if not prefix:
                    ctx['counter'][0] += 1
            elif k == 'array':
                item = {'kind': 'array', 'count': self.countref(n['count'], ctx), 'index': idx}
                if n.get('stride'):
                    item['stride'] = n['stride']
                base = n.get('base')
                if base is not None and base.k == 'P':
                    pk = addr_key(base.a)
                    if pk is not None:
                        item['ptr_offset'] = pk[-1]
                        item['ptr_base'] = pk[0]
                sub = {'fields': dict(ctx['fields']), 'issues': ctx['issues'], 'counter': [0], 'alloc': ctx['alloc']}
                item['items'] = self.items(n['elem'], sub, prefix=idx)
                # element-relative offsets
                offs = [i.get('offset') for i in item['items'] if i.get('offset') is not None]
                if offs and 'ptr_offset' not in item:
                    base = min(offs)
                    item['offset'] = base   # inline (fixed) array inside the struct
                    for i in item['items']:
                        if i.get('offset') is not None:
                            i['offset'] -= base
                out.append(item)
                if not prefix:
                    ctx['counter'][0] += 1
            elif k == 'union':
                disc = self.ref(n['disc'], ctx) if n['disc'] is not None else {'text': 'unknown'}
                entries = self.ex.tables.get(n['table'], [])
                bound = n.get('bound')
                if bound is not None:
                    entries = entries[:bound]
                else:
                    ctx['issues'].append('union bound not found; using table length')
                cases = {}
                for i, fa in enumerate(entries):
                    cases[str(i)] = {'ref': self.build_struct(fa)}
                item = {'kind': 'union', 'discriminant': disc, 'cases': cases, 'index': idx,
                        'table': f'0x{n["table"]:x}'}
                key = addr_key(n.get('addr'))
                if key is not None:
                    item['offset'] = key[-1]
                out.append(item)
                if not prefix:
                    ctx['counter'][0] += 1
            elif k == 'switch':
                cases = {}
                for cv, body in n['cases']:
                    sub = {'fields': dict(ctx['fields']), 'issues': ctx['issues'], 'counter': [0], 'alloc': ctx['alloc']}
                    its = self.items(body, sub, prefix=f'{idx}[{cv}]')
                    cases[str(cv)] = its
                out.append({'kind': 'union', 'discriminant': self.ref(n['load'], ctx), 'cases': cases,
                            'index': idx, 'switch': True})
                if not prefix:
                    ctx['counter'][0] += 1
            elif k == 'cond':
                # collapse 'if (count != 0) { array(count) }'
                if (not n['else'] and len(n['then']) == 1 and n['then'][0]['k'] == 'array'
                        and n['op'] == '!=' and n['val'] == 0 and not n['neg']
                        and n['then'][0]['count'].get('load') == n['load']):
                    out.extend(self.items(n['then'], ctx, prefix))
                    continue
                test = n['op'] + ' ' + (hex(n['val']) if isinstance(n['val'], int) and n['val'] > 9 else str(n['val']))
                if n.get('mask') is not None:
                    test = f'& 0x{n["mask"]:x} {test}'
                if n['neg']:
                    test = 'not (' + test + ')'
                sub1 = {'fields': dict(ctx['fields']), 'issues': ctx['issues'], 'counter': [0], 'alloc': ctx['alloc']}
                sub2 = {'fields': dict(ctx['fields']), 'issues': ctx['issues'], 'counter': [0], 'alloc': ctx['alloc']}
                item = {'kind': 'cond', 'ref': self.ref(n['load'], ctx), 'test': test, 'index': idx,
                        'op': n['op'], 'val': n['val'], 'mask': n.get('mask'), 'neg': n['neg'],
                        'then': self.items(n['then'], sub1, prefix=idx + '?'),
                        'else': self.items(n['else'], sub2, prefix=idx + ':')}
                out.append(item)
                if not prefix:
                    ctx['counter'][0] += 1
            elif k == 'opaque':
                out.append({'kind': 'opaque', 'note': n['text'], 'index': idx})
                if not prefix:
                    ctx['counter'][0] += 1
        return out


def flat_bits(items, structs, depth=0):
    """Fixed bit size of a layout, or None if variable."""
    total = 0
    for it in items:
        k = it['kind']
        if k == 'field':
            if it['bits'] is None:
                return None
            total += it['bits']
        elif k == 'struct':
            s = structs.get(it['ref'])
            if s is None or depth > 20:
                return None
            b = flat_bits(s['items'], structs, depth + 1)
            if b is None:
                return None
            total += b
        elif k == 'array' and 'const' in it['count']:
            b = flat_bits(it['items'], structs, depth + 1)
            if b is None:
                return None
            total += b * it['count']['const']
        elif k == 'bytes' and 'const' in it['count'] and not it.get('aligned'):
            total += 8 * it['count']['const']
        else:
            return None
    return total
