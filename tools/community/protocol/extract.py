"""Turn decompiled message (de)serializers into structured field layouts.

Input: a directory of decompiled functions (one <addr>.c per function, produced by
DecompMessageTree.java) plus tables.tsv (union dispatch tables).
Output: dict addr -> StructDef (JSON-able), built lazily by Extractor.struct(addr, role).

The interpretation is symbolic: addresses are tracked as (base, offset) where base is the
function's destination/source struct ('S') or an array element reached through a pointer
field ('P'). Every call to a bit-stream primitive becomes a field; calls to other
functions become nested structures; loops become arrays (count = a previously read field
or a constant); indirect calls through pointer tables become unions.
"""
import os
import re

import cparse

# ---------------------------------------------------------------- primitive catalogue
# unpack (server->client) readers: addr -> (kind, type, fixed_bits|None, dst_arg, bits_arg)
READ_PRIMS = {
    0x14006c090: ('field', 'uint', None, 1, 2),
    0x14006bf60: ('field', 'uint16', None, 1, 2),
    0x14006be30: ('field', 'uint8', None, 1, 2),
    0x14006c120: ('field', 'uint64', 64, 1, None),
    0x14006c1c0: ('field', 'float32', 32, 1, None),
    0x140336c60: ('field', 'uint', None, 1, 2),
    0x140336d60: ('field', 'uint', None, 1, 2),
    0x14006bff0: ('field', 'uint16', 16, 1, None),
    0x14006bec0: ('field', 'uint8', 8, 1, None),
    0x1400a80f0: ('field', 'uint', 32, 1, None),
    0x140336a40: ('wstring', None, None, 2, None),
    0x140336980: ('string', None, None, 2, None),
    0x140337160: ('bytes', None, None, 1, 2),
    0x140337250: ('bytes_aligned', None, None, 1, 2),
}
ALLOC = 0x1403374e0
# pack (client->server) writers: addr -> (kind, fixed_bits|None, val_arg, bits_arg)
WRITE_PRIMS = {
    0x140336470: ('field', None, 1, 2),
    0x140336380: ('field', None, 1, 2),
    0x1400a7110: ('field', None, 1, 2),
    0x1400a7250: ('field', None, 1, 2),
    0x14006bd80: ('field', 32, 1, None),
    0x1400a72a0: ('field', 32, 1, None),
    0x1400a7160: ('field', 64, 1, None),
    0x1400a7360: ('field', 16, 1, None),
    0x1400a7300: ('field', 3, 1, None),
    0x1400a73c0: ('field', 4, 1, None),
    0x1400a74e0: ('field', 5, 1, None),
    0x1400a7420: ('field', 2, 1, None),
    0x1400a7480: ('field', 8, 1, None),
    0x140336040: ('wstring', None, 1, None),
    0x140335fb0: ('string', None, 1, None),
    0x1400c2f70: ('wstring_z', None, 1, 2),
    0x1403360d0: ('bytes', None, 1, 2),
    0x1403365e0: ('bytes_aligned', None, 1, 2),
}
# writers whose value argument is a float passed in XMM1 (x64 calling convention)
FLOAT_WRITERS = {0x14006bd80}
# helpers that do not touch the bit stream (or are the inlined fast path of a write that
# also has a slow-path call): ignored.
IGNORE = {0x1400a7540, 0x140336b00, 0x1400a71c0, 0x1403374c0}
# well-known nested structures
KNOWN_STRUCTS = {0x1400a8a30: 'Vector3'}

ERR_CONST = {0x80004005, -0x7fffbffb, 0x80070057, 0x80070026}


class Sym:
    """Symbolic value."""
    __slots__ = ('k', 'a', 'b')

    def __init__(self, k, a=None, b=None):
        self.k, self.a, self.b = k, a, b

    def __repr__(self):
        return f'{self.k}({self.a},{self.b})'

    def __eq__(self, o):
        return isinstance(o, Sym) and (self.k, self.a, self.b) == (o.k, o.a, o.b)

    def __hash__(self):
        return hash((self.k, self.a, self.b))


# address bases: Sym('S') = current struct; Sym('P', addr) = element of array whose pointer
# lives at struct address addr.  An address is Sym('ADDR', base, off).
# Loaded value: Sym('LOAD', addr, size).  Constant: Sym('C', n).  Call result: Sym('RES').
# Allocation: Sym('ALLOC', size_sym).  Reader/arena/writer: Sym('R')/Sym('A').


def addr(base, off):
    return Sym('ADDR', base, off)


S = Sym('S')
UNKNOWN = Sym('?')


def fmt_addr(a):
    if a is None or a.k != 'ADDR':
        return '?'
    base = 'S' if a.a == S else f'P[{fmt_addr(a.a.a)}]'
    return f'{base}+0x{a.b:x}'


class Unsupported(Exception):
    pass


class FnInterp:
    """Interprets one function body; emits a node list."""

    def __init__(self, ex, fnaddr, role):
        self.ex = ex
        self.fnaddr = fnaddr
        self.role = role  # 'unpack' | 'pack'
        self.issues = []
        self.bounds = {}  # LOAD addr -> max valid (exclusive)
        self.alloc_fields = {}  # ptr-field addr -> count sym (from allocation size)

    # ---------------- types
    def var_type(self, name):
        if name in self.types:
            return self.types[name]
        return ('undefined8', 0)

    def run(self, src):
        fn = cparse.parse_function(src)
        self.types = {}
        for ty, depth, name in fn['params']:
            self.types[name] = (ty, depth)
        for name, (ty, depth, arr) in fn['locals'].items():
            self.types[name] = (ty, depth + (1 if arr is not None else 0))
        params = [p[2] for p in fn['params']]
        self.env = {}
        if not params:
            # e.g. 'undefined8 Msg_x_pack(void) { return 0; }' : empty message
            if fn['body'][0] == 'block' and all(x[0] in ('return', 'decl') for x in fn['body'][1]):
                return []
            raise Unsupported('no parameters')
        self.env[params[0]] = Sym('R')
        if self.role == 'unpack':
            if len(params) >= 3:
                self.env[params[1]] = Sym('A')
                self.env[params[2]] = addr(S, 0)
            elif len(params) == 2:
                self.env[params[1]] = addr(S, 0)
        else:
            if len(params) >= 2:
                self.env[params[1]] = addr(S, 0)
            for p in params[2:]:
                self.env[p] = UNKNOWN
        # local arrays (stack buffers) are their own address bases
        self.local_scalars = set()
        for name, (ty, depth, arr) in fn['locals'].items():
            if arr is not None:
                self.env[name] = addr(Sym('LOC', name), 0)
            else:
                self.local_scalars.add(name)
        out = []
        self.stmt(fn['body'], out)
        return out

    # ---------------- expression evaluation -> (Sym, ctype)
    def ev(self, e, out):
        k = e[0]
        if k == 'num':
            return Sym('C', e[1]), ('longlong', 0)
        if k == 'char':
            v = e[1][1:-1]
            n = 0 if v in ('\\0', '') else (ord(v) if len(v) == 1 else 0)
            return Sym('C', n), ('char', 0)
        if k == 'var':
            name = e[1]
            if name in self.env:
                return self.env[name], self.var_type(name)
            if name.startswith('PTR_'):
                return Sym('TABLE', name), ('undefined8', 1)
            return UNKNOWN, self.var_type(name)
        if k == 'cast':
            v, _ = self.ev(e[3], out)
            return v, (e[1].split()[-1], e[2])
        if k == 'deref':
            v, t = self.ev(e[1], out)
            size = cparse.pointee_size(t[0], t[1]) if t[1] > 0 else 8
            nt = (t[0], max(t[1] - 1, 0))
            if v.k == 'ADDR':
                return Sym('LOAD', v, size), nt
            if v.k == 'IDX_TABLE':
                return v, nt
            return UNKNOWN, nt
        if k == 'addr':
            if e[1][0] == 'var' and e[1][1] in getattr(self, 'local_scalars', ()):
                t = self.var_type(e[1][1])
                return addr(Sym('LOC', e[1][1]), 0), (t[0], t[1] + 1)
            v, t = self.ev(e[1], out)
            if v.k == 'LOAD':
                return v.a, (t[0], t[1] + 1)
            if v.k == 'TABLE':
                return v, t
            return UNKNOWN, (t[0], t[1] + 1)
        if k == 'idx':
            base, t = self.ev(e[1], out)
            idx, _ = self.ev(e[2], out)
            if base.k == 'TABLE':
                return Sym('IDX_TABLE', base.a, idx), t
            return self.ev(('deref', ('bin', '+', e[1], e[2])), out)
        if k == 'bin':
            op = e[1]
            if op in ('&&', '||'):
                self.ev(e[2], out)
                self.ev(e[3], out)
                return UNKNOWN, ('bool', 0)
            a, ta = self.ev(e[2], out)
            b, tb = self.ev(e[3], out)
            if op in ('+', '-'):
                return self.arith(op, a, ta, b, tb)
            if op == '*' or op == '<<':
                if a.k == 'C' and b.k == 'C' and isinstance(a.a, int) and isinstance(b.a, int):
                    return Sym('C', a.a * b.a if op == '*' else a.a << b.a), ta
                # count * elemsize
                if b.k == 'C' and a.k in ('LOAD', 'MUL'):
                    m = b.a if op == '*' else (1 << b.a)
                    return Sym('MUL', a if a.k == 'LOAD' else a.a, m), ta
                if a.k == 'C' and b.k == 'LOAD':
                    return Sym('MUL', b, a.a), tb
                return UNKNOWN, ta
            if op in ('&',):
                if a.k == 'LOAD' and b.k == 'C':
                    return Sym('MASK', a, b.a), ta
                return (a if b.k == 'C' else UNKNOWN), ta
            if op in ('>>',):
                return (a if a.k == 'LOAD' else UNKNOWN), ta
            if op in ('|', '^'):
                return UNKNOWN, ta
            if op in ('==', '!=', '<', '>', '<=', '>='):
                return Sym('CMP', op, (a, b)), ('bool', 0)
            return UNKNOWN, ta
        if k == 'un':
            v, t = self.ev(e[2], out)
            if e[1] == '-' and v.k == 'C':
                return Sym('C', -v.a), t
            if e[1] == '!':
                return Sym('NOT', v), ('bool', 0)
            return UNKNOWN, t
        if k == 'assign':
            rhs, t = self.ev(e[3], out)
            lhs = e[2]
            if lhs[0] == 'var':
                if e[1] == '=':
                    self.env[lhs[1]] = rhs
                elif e[1] in ('+=', '-='):
                    cur, ct = self.ev(lhs, out)
                    self.env[lhs[1]] = self.arith(e[1][0], cur, ct, rhs, t)[0]
                else:
                    self.env[lhs[1]] = UNKNOWN
            elif lhs[0] == 'deref' or lhs[0] == 'idx':
                # store into struct memory: remember pointer fields that receive allocations
                target, _ = self.ev(lhs if lhs[0] == 'idx' else lhs[1], out) if lhs[0] == 'deref' else (None, None)
                if lhs[0] == 'deref' and target is not None and target.k == 'ADDR' and rhs.k == 'ALLOC':
                    self.alloc_fields[target] = rhs.a
            return rhs, t
        if k == 'call':
            return self.call(e, out)
        if k == 'comma':
            self.ev(e[1], out)
            return self.ev(e[2], out)
        if k == 'tern':
            self.ev(e[1], out)
            self.ev(e[2], out)
            self.ev(e[3], out)
            return UNKNOWN, ('undefined8', 0)
        if k in ('postinc', 'preinc'):
            return UNKNOWN, ('int', 0)
        if k == 'member':
            v, t = self.ev(e[1], out)
            return (v if v.k == 'LOAD' else UNKNOWN), t
        return UNKNOWN, ('undefined8', 0)

    def arith(self, op, a, ta, b, tb):
        sgn = 1 if op == '+' else -1
        if a.k == 'C' and b.k == 'C' and isinstance(a.a, int) and isinstance(b.a, int):
            return Sym('C', a.a + sgn * b.a), ta
        # pointer + index
        for p, tp, q, tq in ((a, ta, b, tb), (b, tb, a, ta)):
            if p.k == 'ADDR' and q.k != 'ADDR':
                scale = cparse.pointee_size(tp[0], tp[1]) if tp[1] > 0 else 1
                if q.k == 'C' and isinstance(q.a, int):
                    return addr(p.a, p.b + sgn * q.a * scale), tp
                # unknown index term (loop counter * stride): element 0
                return addr(p.a, p.b), tp
            if p.k == 'LOAD' and tp[1] == 0 and q.k != 'ADDR' and p.b == 8:
                # pointer value loaded from struct + index -> array element
                off = q.a if q.k == 'C' and isinstance(q.a, int) else 0
                return addr(Sym('P', p.a), off), (tp[0], 0)
            if p.k == 'LOAD' and tp[1] > 0 and q.k != 'ADDR':
                scale = cparse.pointee_size(tp[0], tp[1])
                off = q.a * scale if q.k == 'C' and isinstance(q.a, int) else 0
                return addr(Sym('P', p.a), off), tp
        if a.k == 'ALLOC' or b.k == 'ALLOC':
            return UNKNOWN, ta
        return UNKNOWN, ta

    def call_target(self, f):
        """Return int address of a direct call target, or None."""
        if f[0] == 'var':
            n = f[1]
            m = re.match(r'(?:FUN|LAB)_([0-9a-f]+)$', n)
            if m:
                return int(m.group(1), 16)
            if n in self.ex.name_to_addr:
                return self.ex.name_to_addr[n]
            m = re.match(r'switchD_[0-9a-f]+::caseD_[0-9a-f]+$', n)
            if m and n in self.ex.name_to_addr:
                return self.ex.name_to_addr[n]
        return None

    def call(self, e, out):
        f, args = e[1], e[2]
        tgt = self.call_target(f)
        if tgt is None and f[0] == 'var' and not f[1].startswith(('PTR_', 'DAT_')):
            # decompiler builtins (CONCAT44, SUB84, ZEXT, memcpy, ...)
            for a in args:
                self.ev(a, out)
            return UNKNOWN, ('undefined8', 0)
        if tgt is None:
            # indirect call: union dispatch table?
            fv, _ = self.ev(f, out)
            if fv.k == 'IDX_TABLE' or (fv.k == 'LOAD' and False):
                pass
            tab = self.find_table(f)
            if tab is not None:
                tname, idx_e = tab
                idx, _ = self.ev(idx_e, out)
                dst = self.dst_of(args, out)
                disc = self.load_of(idx)
                taddr = int(tname.split('_')[-1], 16)
                out.append({'k': 'union', 'table': taddr, 'disc': disc, 'addr': dst,
                            'bound': self.bounds.get(disc)})
                return Sym('RES'), ('int', 0)
            self.issues.append('indirect call not understood: ' + cparse.expr_str(e)[:120])
            out.append({'k': 'opaque', 'text': 'indirect call ' + cparse.expr_str(e)[:200]})
            return Sym('RES'), ('int', 0)
        argv = [self.ev(a, out) for a in args]
        if tgt == ALLOC:
            size = argv[1][0] if len(argv) > 1 else UNKNOWN
            return Sym('ALLOC', size), ('undefined8', 1)
        if tgt in IGNORE:
            return Sym('RES'), ('int', 0)
        if self.role == 'unpack' and tgt in READ_PRIMS:
            kind, ty, fixed, da, ba = READ_PRIMS[tgt]
            dst = argv[da][0] if len(argv) > da else UNKNOWN
            if kind == 'field':
                bits = fixed
                if bits is None:
                    bv = argv[ba][0] if len(argv) > ba else UNKNOWN
                    bits = bv.a if bv.k == 'C' else None
                if bits is None:
                    self.issues.append('field with non-constant width')
                out.append({'k': 'field', 'type': ty, 'bits': bits, 'addr': dst if dst.k == 'ADDR' else None})
                if dst.k == 'ADDR' and dst.a.k == 'LOC' and dst.a.a in self.local_scalars and dst.b == 0:
                    self.env[dst.a.a] = Sym('LOAD', dst, 4)
            elif kind in ('wstring', 'string'):
                out.append({'k': kind, 'addr': dst if dst.k == 'ADDR' else None})
            else:
                n = argv[ba][0] if len(argv) > ba else UNKNOWN
                out.append({'k': kind, 'addr': dst if dst.k == 'ADDR' else None, 'count': n})
            return Sym('RES'), ('int', 0)
        if self.role == 'pack' and tgt in WRITE_PRIMS:
            kind, fixed, va, ba = WRITE_PRIMS[tgt]
            val = argv[va][0] if len(argv) > va else UNKNOWN
            if kind == 'field':
                bits = fixed
                if bits is None:
                    bv = argv[ba][0] if len(argv) > ba else UNKNOWN
                    bits = bv.a if bv.k == 'C' else None
                if bits is None:
                    self.issues.append('field with non-constant width')
                src = self.load_of(val)
                is_bool = False
                if src is None and val.k == 'CMP' and val.a == '!=':
                    a_, b_ = val.b
                    if b_.k == 'C' and b_.a == 0:
                        src = self.load_of(a_)
                        is_bool = src is not None
                node = {'k': 'field', 'type': 'float32' if tgt in FLOAT_WRITERS else 'uint', 'bits': bits,
                        'addr': src.a if src is not None else None}
                if is_bool:
                    node['bool'] = True
                if val.k == 'C':
                    node['const'] = val.a
                out.append(node)
            elif kind == 'wstring_z':
                mx = argv[ba][0] if len(argv) > ba else UNKNOWN
                out.append({'k': 'wstring_z', 'addr': val if val.k == 'ADDR' else None,
                            'max': mx.a if mx.k == 'C' else None})
            elif kind in ('wstring', 'string'):
                src = self.load_of(val)
                out.append({'k': kind, 'addr': src.a if src is not None else (val if val.k == 'ADDR' else None)})
            else:
                beg = val
                end = argv[ba][0] if len(argv) > ba else UNKNOWN
                count = end
                via_ptr = beg.k == 'LOAD'
                if via_ptr and len(args) > ba:
                    # end = begin + n  (pointer arithmetic on the begin pointer type)
                    e2 = args[ba]
                    while e2[0] == 'cast':
                        e2 = e2[3]
                    if e2[0] == 'bin' and e2[1] == '+':
                        for x, y in ((e2[2], e2[3]), (e2[3], e2[2])):
                            xv, xt = self.ev(x, [])
                            if xv == beg:
                                yv, _ = self.ev(y, [])
                                scale = cparse.pointee_size(xt[0], xt[1]) if xt[1] > 0 else 1
                                ld = self.load_of(yv)
                                if ld is not None:
                                    m = scale * (yv.b if yv.k == 'MUL' else 1)
                                    count = Sym('MUL', ld, m) if m != 1 else ld
                                elif yv.k == 'C':
                                    count = Sym('C', yv.a * scale)
                out.append({'k': kind, 'addr': beg if beg.k == 'ADDR' else (beg.a if beg.k == 'LOAD' else None),
                            'count': count, 'via_ptr': via_ptr})
            return Sym('RES'), ('int', 0)
        # nested structure?
        if self.ex.has_fn(tgt) and argv and argv[0][0].k == 'R':
            dst = self.dst_of(args, out, argv)
            out.append({'k': 'struct', 'fn': tgt, 'addr': dst})
            return Sym('RES'), ('int', 0)
        if argv and argv[0][0].k == 'R':
            self.issues.append(f'call to undecompiled function 0x{tgt:x} with reader')
            out.append({'k': 'opaque', 'text': f'call 0x{tgt:x} (not decompiled)'})
        return Sym('RES'), ('int', 0)

    def dst_of(self, args, out, argv=None):
        if argv is None:
            argv = [self.ev(a, out) for a in args]
        for v, _ in reversed(argv[1:]):
            if v.k == 'ADDR':
                return v
        for v, _ in reversed(argv[1:]):
            if v.k == 'LOAD' and self.role == 'pack':
                return v.a
        return None

    def find_table(self, f):
        """(*(code *)(&PTR_x)[idx])  -> ('PTR_x', idx_expr)"""
        def walk(x):
            if not isinstance(x, tuple):
                return None
            if x[0] == 'idx':
                base = x[1]
                while base[0] in ('cast', 'addr'):
                    base = base[3] if base[0] == 'cast' else base[1]
                if base[0] == 'var' and base[1].startswith('PTR_'):
                    return (base[1], x[2])
            for y in x[1:]:
                r = walk(y) if isinstance(y, tuple) else None
                if r:
                    return r
            return None
        return walk(f)

    @staticmethod
    def load_of(v):
        """Strip masks/multiplies to find the struct load a value derives from."""
        while v is not None and v.k in ('MASK', 'MUL'):
            v = v.a
        if v is not None and v.k == 'LOAD':
            return v
        return None

    # ---------------- conditions
    def classify_cond(self, c):
        """Return ('flow'|'struct'|'bound'|'nonnull'|'null', info)."""
        if c.k == 'NOT':
            r = self.classify_cond(c.a)
            if r[0] == 'nonnull':
                return ('null', None)
            if r[0] == 'null':
                return ('nonnull', None)
            if r[0] == 'struct':
                return ('struct', {'neg': True, **r[1]})
            return r
        if c.k == 'LOAD':
            return ('struct', {'load': c, 'op': '!=', 'val': 0})
        if c.k == 'ADDR':
            return ('nonnull', None)
        if c.k != 'CMP':
            return ('flow', None)
        op, (a, b) = c.a, c.b
        if a.k in ('RES', 'ALLOC') or b.k in ('RES', 'ALLOC'):
            return ('flow', None)
        # address null tests
        if a.k == 'ADDR' and b.k == 'C' and b.a == 0:
            return ('null', None) if op == '==' else ('nonnull', None)
        la, lb = self.load_of(a), self.load_of(b)
        if la is not None and b.k == 'C' or lb is not None and a.k == 'C':
            load = la if la is not None else lb
            const = b.a if la is not None else a.a
            if op in ('==', '!='):
                return ('struct', {'load': load, 'op': op, 'val': const,
                                   'mask': a.b if a.k == 'MASK' else (b.b if b.k == 'MASK' else None)})
            # relational: bound / validation
            if la is not None:  # load OP const
                if op == '<':
                    return ('bound', (load, const))
                if op == '<=':
                    return ('bound', (load, const + 1))
                if op == '>':
                    return ('bound_rev', (load, const + 1))
                if op == '>=':
                    return ('bound_rev', (load, const))
            else:  # const OP load
                if op == '<':
                    return ('bound_rev', (load, const + 1))
                if op == '<=':
                    return ('bound_rev', (load, const))
                if op == '>':
                    return ('bound', (load, const))
                if op == '>=':
                    return ('bound', (load, const + 1))
        if la is not None or lb is not None:
            return ('struct', {'load': la or lb, 'op': op, 'val': None, 'text': None})
        return ('flow', None)

    # ---------------- statements
    def stmt(self, s, out):
        k = s[0]
        if k == 'block':
            for x in s[1]:
                self.stmt(x, out)
        elif k == 'decl':
            if s[5] is not None:
                self.ev(('assign', '=', ('var', s[3]), s[5]), out)
        elif k == 'expr':
            self.ev(s[1], out)
        elif k == 'return':
            if s[1] is not None:
                self.ev(s[1], out)
        elif k == 'if':
            pre = []
            cv, _ = self.ev(s[1], pre)
            out.extend(pre)
            cls, info = self.classify_cond(cv)
            if cls in ('null',):
                if s[3] is not None:
                    self.stmt(s[3], out)
                return
            if cls == 'nonnull':
                self.stmt(s[2], out)
                return
            if cls in ('bound', 'bound_rev'):
                load, n = info
                self.bounds[load] = n
                self.stmt(s[2], out)
                if s[3] is not None:
                    self.stmt(s[3], out)
                return
            if cls == 'struct':
                th, el = [], []
                self.stmt(s[2], th)
                if s[3] is not None:
                    self.stmt(s[3], el)
                if not th and not el:
                    return
                if self.is_error_branch(s[2]) and not th:
                    out.extend(el)
                    return
                out.append({'k': 'cond', 'load': info.get('load'), 'op': info.get('op'),
                            'val': info.get('val'), 'mask': info.get('mask'), 'neg': info.get('neg', False),
                            'then': th, 'else': el, 'text': cparse.expr_str(s[1])[:160]})
                return
            self.stmt(s[2], out)
            if s[3] is not None:
                self.stmt(s[3], out)
        elif k in ('do', 'while', 'for'):
            self.loop(s, out)
        elif k == 'switch':
            pre = []
            v, _ = self.ev(s[1], pre)
            out.extend(pre)
            load = self.load_of(v)
            cases = []
            for cv, body in s[2]:
                sub = []
                for x in body:
                    self.stmt(x, sub)
                if cv == 'default' or cv == 'pre':
                    cases.append((cv, sub))
                else:
                    c, _ = self.ev(cv, [])
                    cases.append((c.a if c.k == 'C' else cparse.expr_str(cv), sub))
            if load is None:
                if any(sub for _, sub in cases):
                    self.issues.append('switch on non-field value')
                    out.append({'k': 'opaque', 'text': 'switch(' + cparse.expr_str(s[1]) + ')'})
                return
            out.append({'k': 'switch', 'load': load, 'cases': cases})
        elif k in ('goto', 'label', 'break', 'continue'):
            pass
        else:
            self.issues.append('unhandled statement ' + k)

    @staticmethod
    def first_addr(nodes):
        for n in nodes:
            a = n.get('addr')
            if a is not None and a.k == 'ADDR':
                return a
            for key in ('elem', 'then', 'else'):
                if key in n:
                    r = FnInterp.first_addr(n[key])
                    if r is not None:
                        return r
        return None

    def loop_geometry(self, body, sub, pre):
        """Run the body a second time (index advanced by one) to measure the element stride."""
        a1 = self.first_addr(sub)
        if a1 is None:
            return {}
        saved_env, saved_issues = dict(self.env), list(self.issues)
        saved_bounds, saved_alloc = dict(self.bounds), dict(self.alloc_fields)
        sub2 = []
        try:
            if pre is not None:
                self.ev(pre, sub2)
            self.stmt(body, sub2)
        except Exception:
            sub2 = []
        self.env, self.issues = saved_env, saved_issues
        self.bounds, self.alloc_fields = saved_bounds, saved_alloc
        a2 = self.first_addr(sub2)
        geom = {'base': a1.a}
        if a2 is not None and a2.a == a1.a and a2.b != a1.b:
            geom['stride'] = a2.b - a1.b
        return geom

    def exit_count(self, body, env_before):
        """'v = v + 1; if (N < v) return;' at the end of a loop body -> N + 1 iterations."""
        stmts = body[1] if body[0] == 'block' else [body]
        incremented = set()
        for st in stmts:
            if st[0] == 'expr' and st[1][0] == 'assign':
                lhs, rhs = st[1][2], st[1][3]
                if lhs[0] == 'var':
                    r = rhs
                    while r[0] == 'cast':
                        r = r[3]
                    if r[0] == 'bin' and r[1] == '+' and r[3] == ('num', 1):
                        a = r[2]
                        while a[0] == 'cast':
                            a = a[3]
                        if a[0] == 'var':
                            incremented.add(lhs[1])
                            incremented.add(a[1])
            if st[0] == 'if' and st[3] is None and self.is_error_branch(st[2]) and incremented:
                c = st[1]
                if c[0] != 'bin' or c[1] not in ('<', '<=', '==', '>', '>='):
                    continue
                op, a, b = c[1], c[2], c[3]

                def strip(x):
                    while x[0] == 'cast':
                        x = x[3]
                    return x
                sa, sb = strip(a), strip(b)
                if sb[0] == 'var' and sb[1] in incremented:      # N op v
                    other, flip = a, False
                elif sa[0] == 'var' and sa[1] in incremented:    # v op N
                    other, flip = b, True
                    op = {'<': '>', '<=': '>=', '>': '<', '>=': '<=', '==': '=='}[op]
                else:
                    continue
                saved = self.env
                self.env = dict(env_before)
                v, _ = self.ev(other, [])
                self.env = saved
                # now the test reads 'N op v'
                if v.k == 'C' and isinstance(v.a, int):
                    n = {'<': v.a + 1, '<=': v.a, '==': v.a}.get(op)
                    if n is not None:
                        return {'const': n}
                ld = self.load_of(v)
                if ld is not None and op in ('<=', '=='):
                    return {'load': ld}
        return None

    def alloc_count(self, sub):
        """Array count recovered from the allocation of the pointer the loop body writes through."""
        def first_addr(nodes):
            for n in nodes:
                a = n.get('addr')
                if a is not None and a.k == 'ADDR':
                    return a
                for key in ('elem', 'then', 'else'):
                    if key in n:
                        r = first_addr(n[key])
                        if r is not None:
                            return r
            return None
        a = first_addr(sub)
        if a is None or a.a.k != 'P':
            return None
        size = self.alloc_fields.get(a.a.a)
        if size is None:
            return None
        ld = self.load_of(size)
        if ld is not None:
            return {'load': ld}
        if size.k == 'C':
            return None
        return None

    @staticmethod
    def is_error_branch(s):
        """Branch that only returns / jumps (error path)."""
        if s[0] == 'block':
            return all(FnInterp.is_error_branch(x) for x in s[1])
        return s[0] in ('return', 'goto') or (s[0] == 'expr' and s[1][0] == 'assign'
                                               and s[1][3][0] in ('num', 'un'))

    def loop(self, s, out):
        k = s[0]
        if k == 'for':
            if s[1] is not None:
                self.ev(s[1], out)
            cond_e, body = s[2], s[4]
        elif k == 'while':
            cond_e, body = s[1], s[2]
        else:
            cond_e, body = s[2], s[1]
        if cond_e is None or (cond_e[0] == 'num' and cond_e[1] != 0):
            sub = []
            self.stmt(body, sub)
            count = self.alloc_count(sub)
            if count is None:
                count = self.exit_count(body, dict(self.env))
            if count is None:
                self.issues.append('unbounded loop (while(true)) with no recoverable count')
                out.append({'k': 'opaque', 'text': 'unbounded loop', 'body': sub})
            elif sub:
                out.append({'k': 'array', 'count': count, 'elem': sub, **self.loop_geometry(body, sub, None)})
            return
        env_before = dict(self.env)
        sub = []
        pre = cond_e if k in ('while', 'for') else None
        if pre is not None:
            self.ev(pre, sub)          # 'while (p = base + i*n, p != 0)' sets p before the body
        self.stmt(body, sub)
        if k == 'for' and s[3] is not None:
            self.ev(s[3], [])
        geom = self.loop_geometry(body, sub, pre)
        # evaluate condition with the pre-loop environment for the bound side
        self.env, env_after = env_before, self.env
        cv, _ = self.ev(cond_e, [])
        self.env = env_after
        count = None
        if cv.k == 'CMP' and (any(x.k == 'ADDR' for x in cv.b)
                              or (cv.a == '!=' and cv.b[1].k == 'C' and cv.b[1].a == 0)):
            cv = UNKNOWN               # pointer non-null test / unknown, not a bound
        if cv.k == 'CMP' and cv.a in ('<', '!=', '<=', '>'):
            a, b = cv.b
            if cv.a == '>':
                a, b = b, a
            lb = self.load_of(b)
            if b.k == 'C':
                count = {'const': b.a + (1 if cv.a == '<=' else 0)}
            elif lb is not None:
                count = {'load': lb}
            elif a.k == 'C' and a.a == 0 and cv.a == '!=':
                count = None
        if count is None:
            count = self.alloc_count(sub)
        if count is None:
            count = self.exit_count(body, env_before)
        if count is None:
            # 'do { ... } while (idx < cnt)' where cnt is a local copy
            self.issues.append('loop count not understood: ' + cparse.expr_str(cond_e)[:100])
            count = {'text': cparse.expr_str(cond_e)[:100]}
        if not sub:
            return
        out.append({'k': 'array', 'count': count, 'elem': sub, **geom})


class Extractor:
    def __init__(self, fndir, tables_tsv):
        self.fndir = fndir
        self.srcs = {}
        self.name_to_addr = {}
        for fn in os.listdir(fndir):
            if not fn.endswith('.c') or 'EXTERNAL' in fn:
                continue
            a = int(fn[2:-2], 16)
            path = os.path.join(fndir, fn)
            with open(path) as fh:
                head = fh.readline()
            m = re.match(r'// (\S+) @', head)
            if m:
                self.name_to_addr[m.group(1)] = a
            self.srcs[a] = path
        self.tables = {}
        if os.path.exists(tables_tsv):
            for line in open(tables_tsv):
                t, _, rest = line.strip().partition('\t')
                if rest:
                    self.tables[int(t, 16)] = [int(x, 16) for x in rest.split(',')]
        self.cache = {}

    def has_fn(self, a):
        return a in self.srcs

    def struct(self, a, role):
        key = (a, role)
        if key in self.cache:
            return self.cache[key]
        self.cache[key] = None  # recursion guard
        res = {'fn': a, 'role': role, 'nodes': [], 'issues': [], 'status': 'failed'}
        if a not in self.srcs:
            res['issues'].append('function not decompiled')
        else:
            src = open(self.srcs[a]).read()
            it = FnInterp(self, a, role)
            try:
                res['nodes'] = it.run(src)
                res['issues'] = it.issues
                res['alloc'] = it.alloc_fields
                res['status'] = 'partial' if it.issues else 'full'
            except (cparse.ParseError, Unsupported, RecursionError, IndexError, KeyError,
                    AttributeError, TypeError, ValueError) as exc:
                res['issues'].append(f'{type(exc).__name__}: {exc}')
                res['status'] = 'failed'
        self.cache[key] = res
        return res
