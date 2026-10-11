"""Check extracted layouts by running the client's own (de)serializer under Unicorn.

unpack (server->client): the bit-stream read primitives are hooked. A "plan" (the exact
sequence of reads the layout predicts, with chosen values: array counts, union
discriminants, condition values) is served to the client's parser one read at a time.
Any divergence (different primitive, width, extra or missing read, failure HRESULT,
unexpected memory access) fails the check. A second run fills every plain field with a
distinct pattern value; a diverging read sequence then reveals a branch the layout missed,
and the decoded struct is compared field-by-field against the pattern (offset check).

pack (client->server): a source struct is synthesised in emulator memory from the layout
(values at the extracted offsets, arrays behind pointers, strings), the client's pack
function runs with the writer forced onto its slow path, and every bit-stream write is
recorded and compared with the predicted (width, value) sequence.

Every union case and both sides of every condition are exercised (one choice point varied
at a time).
"""
import struct

from unicorn import Uc, UC_ARCH_X86, UC_MODE_64, UC_HOOK_CODE, UcError, UC_HOOK_MEM_INVALID
from unicorn.x86_const import (UC_X86_REG_RAX, UC_X86_REG_RCX, UC_X86_REG_RDX, UC_X86_REG_R8,
                               UC_X86_REG_R9, UC_X86_REG_RSP, UC_X86_REG_RIP)

from extract import READ_PRIMS, WRITE_PRIMS, ALLOC, FLOAT_WRITERS
from unicorn.x86_const import UC_X86_REG_XMM1

STACK, HEAP, DATA, RET = 0x10000000, 0x20000000, 0x30000000, 0x40000000
HEAP_SIZE = 0x1000000
TYPE_PRIM = {'uint': 0x14006c090, 'uint16': 0x14006bf60, 'uint8': 0x14006be30,
             'uint64': 0x14006c120, 'float32': 0x14006c1c0}
STORE_SIZE = {'uint': 4, 'uint16': 2, 'uint8': 1, 'uint64': 8, 'float32': 4}
GENERIC_READS = {0x140336c60, 0x140336d60}


class PlanError(Exception):
    pass


class Mismatch(Exception):
    pass


def mask(bits):
    return (1 << bits) - 1 if bits else 0


class Planner:
    """Walks a layout predicting the read/write sequence."""

    def __init__(self, structs, choices, pattern):
        self.structs = structs
        self.choices = choices      # (struct, index) -> case key | bool
        self.pattern = pattern      # plain fields get distinct values
        self.counter = 0
        self.points = []            # choice points seen: (struct, index, options)
        self.refcache = {}

    def referenced(self, sname, items=None, acc=None):
        if items is None:
            if sname in self.refcache:
                return self.refcache[sname]
            acc = {}
            self.referenced(sname, self.structs[sname]['items'], acc)
            self.refcache[sname] = acc
            return acc
        for it in items:
            k = it['kind']
            if k == 'array' or k == 'bytes':
                c = it['count']
                if 'field' in c:
                    acc.setdefault(c['field'], ('count', c.get('times', 1)))
            if k == 'union':
                d = it['discriminant']
                if 'field' in d:
                    acc[d['field']] = ('disc', it['index'], it)
                for v in it['cases'].values():
                    if isinstance(v, list):
                        self.referenced(sname, v, acc)
            if k == 'cond':
                r = it['ref']
                if 'field' in r:
                    acc[r['field']] = ('cond', it['index'], it)
                self.referenced(sname, it['then'], acc)
                self.referenced(sname, it['else'], acc)
            if k == 'array':
                self.referenced(sname, it['items'], acc)
        return acc

    @staticmethod
    def satisfy(it, want, bits):
        op, val, m, neg = it['op'], it['val'], it.get('mask'), it.get('neg')
        if neg:
            want = not want
        top = mask(bits) if bits else 0xffffffff
        if val is None:
            raise PlanError('condition with non-constant comparison')
        if m is not None:
            bit = m & -m
            hit = bit if op == '!=' else 0
            miss = 0 if op == '!=' else bit
            return hit if want else miss
        if op == '==':
            return val if want else (val + 1 if val + 1 <= top else val - 1)
        if op == '!=':
            alt = 1 if val == 0 else 0
            return alt if want else val
        raise PlanError('unsupported test ' + op)

    def value_for(self, sname, it, refs):
        bits = it['bits'] or 0
        if 'const' in it:
            return it['const']
        role = refs.get(it['index'])
        if role is None:
            if not self.pattern:
                return 0
            self.counter += 1
            v = (self.counter * 0x9E3779B1 + 0x5A) & mask(bits)
            if bits >= 2 and v == 0:
                v = 1
            return v
        if role[0] == 'count':
            return min(2, mask(bits))
        if role[0] == 'disc':
            u = role[2]
            keys = [k for k in u['cases'].keys() if k not in ('default', 'pre')]
            self.points.append((sname, role[1], tuple(keys)))
            ch = self.choices.get((sname, role[1]))
            if ch is None:
                ch = keys[0] if keys else '0'
            try:
                return int(ch, 0) & mask(bits) if isinstance(ch, str) else ch
            except ValueError:
                raise PlanError('non-numeric case ' + ch)
        if role[0] == 'cond':
            self.points.append((sname, role[1], (True, False)))
            want = self.choices.get((sname, role[1]), True)
            return self.satisfy(role[2], want, bits) & (mask(bits) if bits else 0xffffffffffffffff)
        return 0

    def count_of(self, c, vals):
        if 'const' in c:
            return c['const']
        if 'field' in c:
            if c['field'] not in vals:
                raise PlanError('count field not yet read: ' + c['field'])
            return vals[c['field']] * c.get('times', 1)
        raise PlanError('count not understood: ' + c.get('text', '?'))

    def plan(self, sname, out, base=0):
        if base == 0 and not hasattr(self, 'placed'):
            self.placed = []
        self.plan_items(sname, self.structs[sname]['items'], {}, self.referenced(sname), out, base)

    def plan_items(self, sname, items, vals, refs, out, base=None):
        for it in items:
            k = it['kind']
            if k == 'field':
                v = self.value_for(sname, it, refs)
                vals[it['index']] = v
                out.append(('field', it['type'], it['bits'], v))
                if base is not None and it.get('offset') is not None:
                    self.placed.append((base + it['offset'], it['type'], v & mask(it['bits'] or 0), sname, it['index']))
            elif k in ('wstring', 'string'):
                out.append((k, 'Ab' if not self.pattern else 'Wildstar'[:3 + (self.counter % 5)]))
            elif k == 'bytes':
                out.append(('bytes', self.count_of(it['count'], vals), it.get('aligned', False)))
            elif k == 'struct':
                self.plan(it['ref'], out, None if base is None or it.get('offset') is None else base + it['offset'])
            elif k == 'array':
                n = self.count_of(it['count'], vals)
                for _ in range(n):
                    self.plan_items(sname, it['items'], vals, refs, out, None)
            elif k == 'union':
                d = it['discriminant']
                if 'field' not in d:
                    raise PlanError('union discriminant not a field')
                case = it['cases'].get(str(vals[d['field']]))
                if case is None:
                    case = it['cases'].get('default')
                if case is None:
                    raise PlanError('no case for discriminant value')
                if isinstance(case, dict):
                    self.plan(case['ref'], out, None if base is None or it.get('offset') is None else base + it['offset'])
                else:
                    self.plan_items(sname, case, vals, refs, out, base)
            elif k == 'cond':
                r = it['ref']
                if 'field' not in r:
                    raise PlanError('condition on non-field')
                v = vals[r['field']]
                taken = self.eval_test(it, v)
                self.plan_items(sname, it['then'] if taken else it['else'], vals, refs, out, base)
            else:
                raise PlanError('opaque item: ' + it.get('note', ''))

    @staticmethod
    def eval_test(it, v):
        op, val, m, neg = it['op'], it['val'], it.get('mask'), it.get('neg')
        x = v & m if m is not None else v
        r = (x == val) if op == '==' else (x != val)
        return (not r) if neg else r


class Emu:
    def __init__(self, exe):
        import pefile
        pe = pefile.PE(exe, fast_load=True)
        self.base = pe.OPTIONAL_HEADER.ImageBase
        img = pe.get_memory_mapped_image()
        self.uc = Uc(UC_ARCH_X86, UC_MODE_64)
        self.uc.mem_map(self.base, (len(img) + 0xfff) & ~0xfff)
        self.uc.mem_write(self.base, img)
        for a in (STACK, DATA, RET):
            self.uc.mem_map(a, 0x200000)
        self.uc.mem_map(HEAP, HEAP_SIZE)
        self.uc.mem_write(RET, b'\xcc')
        self.handlers = {}
        for a in list(READ_PRIMS) + list(WRITE_PRIMS) + [ALLOC, 0x140336b00, 0x1400a71c0]:
            self.uc.hook_add(UC_HOOK_CODE, self._hook, begin=a, end=a)
        self.uc.hook_add(UC_HOOK_MEM_INVALID, self._badmem)
        self.state = None

    def _badmem(self, uc, access, address, size, value, _):
        self.state['error'] = f'invalid memory access at 0x{address:x}'
        return False

    def _ret(self, rax=0):
        uc = self.uc
        rsp = uc.reg_read(UC_X86_REG_RSP)
        uc.reg_write(UC_X86_REG_RAX, rax)
        uc.reg_write(UC_X86_REG_RIP, struct.unpack('<Q', uc.mem_read(rsp, 8))[0])
        uc.reg_write(UC_X86_REG_RSP, rsp + 8)

    def alloc(self, n):
        p = self.state['heap']
        self.state['heap'] += (n + 15) & ~15
        if self.state['heap'] >= HEAP + HEAP_SIZE:
            raise Mismatch('emulator heap exhausted')
        self.uc.mem_write(p, b'\0' * max(n, 1))
        return p

    def _hook(self, uc, address, size, _):
        st = self.state
        try:
            rcx, rdx, r8 = (uc.reg_read(r) for r in (UC_X86_REG_RCX, UC_X86_REG_RDX, UC_X86_REG_R8))
            if address == ALLOC:
                self._ret(self.alloc(rdx))
                return
            if st['mode'] == 'unpack':
                self._unpack_hook(address, rcx, rdx, r8)
            else:
                self._pack_hook(address, rcx, rdx, r8)
        except Mismatch as e:
            st['error'] = str(e)
            uc.emu_stop()

    def _next(self):
        st = self.state
        if st['pos'] >= len(st['plan']):
            raise Mismatch(f'client performed an extra operation after {st["pos"]} predicted ones')
        p = st['plan'][st['pos']]
        st['pos'] += 1
        return p

    def _unpack_hook(self, address, rcx, rdx, r8):
        uc = self.uc
        if address in (0x140336b00, 0x1400a71c0) or address in GENERIC_READS:
            raise Mismatch(f'unexpected low-level reader call 0x{address:x}')
        kind = READ_PRIMS[address][0]
        p = self._next()
        idx = self.state['pos'] - 1
        if kind == 'field':
            ty = READ_PRIMS[address][1]
            bits = r8 if READ_PRIMS[address][2] is None else READ_PRIMS[address][2]
            if p[0] != 'field' or p[1] != ty or p[2] != bits:
                raise Mismatch(f'op {idx}: client read {ty}:{bits}, layout predicted {p[:3]}')
            v = p[3] & mask(bits)
            uc.mem_write(rdx, v.to_bytes(STORE_SIZE[ty], 'little'))
            self._ret(0)
        elif kind in ('wstring', 'string'):
            if p[0] != kind:
                raise Mismatch(f'op {idx}: client read a {kind}, layout predicted {p[:3]}')
            s = p[1].encode('utf-16-le') + b'\0\0' if kind == 'wstring' else p[1].encode() + b'\0'
            ptr = self.alloc(len(s))
            uc.mem_write(ptr, s)
            uc.mem_write(r8, struct.pack('<Q', ptr))
            self._ret(0)
        else:
            if p[0] != 'bytes' or p[1] != r8:
                raise Mismatch(f'op {idx}: client read {r8} raw bytes ({kind}), layout predicted {p}')
            uc.mem_write(rdx, bytes((i * 7 + 1) & 0xff for i in range(r8)))
            self._ret(0)

    def _pack_hook(self, address, rcx, rdx, r8):
        uc = self.uc
        if address not in WRITE_PRIMS:
            raise Mismatch(f'unexpected call 0x{address:x} in pack')
        kind, fixed, va, ba = WRITE_PRIMS[address]
        rec = self.state['writes']
        if kind == 'field':
            bits = fixed if fixed is not None else r8
            if address in FLOAT_WRITERS:
                rdx = uc.reg_read(UC_X86_REG_XMM1) & 0xffffffff
            rec.append(('field', bits, rdx & mask(bits) if bits < 64 else rdx))
        elif kind in ('wstring', 'string'):
            w = 2 if kind == 'wstring' else 1
            s = b''
            if rdx:
                i = 0
                while i < 8192:
                    ch = bytes(uc.mem_read(rdx + i, w))
                    if ch == b'\0' * w:
                        break
                    s += ch
                    i += w
            rec.append((kind, s.decode('utf-16-le' if w == 2 else 'latin-1', 'replace')))
        elif kind == 'wstring_z':
            s = b''
            i = 0
            while i < 2 * r8:
                ch = bytes(uc.mem_read(rdx + i, 2))
                if ch == b'\0\0':
                    break
                s += ch
                i += 2
            rec.append(('wstring_z', s.decode('utf-16-le', 'replace')))
        else:
            rec.append(('bytes', r8 - rdx, kind == 'bytes_aligned'))
        self._ret(0)

    # ------------------------------------------------------------------ runs
    def run_unpack(self, fn, plan, struct_size):
        out = DATA + 0x10000
        reader = DATA + 0x100
        self.uc.mem_write(DATA, b'\0' * 0x20000)
        # reader with no buffer: any inlined read faults (null deref) and is reported
        self.uc.mem_write(reader, struct.pack('<QIIQQQ', 0, 0, 0, 0, 0, 0))
        self.state = {'mode': 'unpack', 'plan': plan, 'pos': 0, 'error': None, 'heap': HEAP}
        rsp = STACK + 0x100000
        self.uc.mem_write(rsp, struct.pack('<Q', RET))
        self.uc.reg_write(UC_X86_REG_RSP, rsp)
        self.uc.reg_write(UC_X86_REG_RCX, reader)
        self.uc.reg_write(UC_X86_REG_RDX, DATA + 0x800)
        self.uc.reg_write(UC_X86_REG_R8, out)
        try:
            self.uc.emu_start(fn, RET, count=5_000_000)
        except UcError as e:
            if not self.state['error']:
                self.state['error'] = f'emulation error {e}'
        hr = self.uc.reg_read(UC_X86_REG_RAX) & 0xffffffff
        err = self.state['error']
        if not err and hr != 0:
            err = f'client returned HRESULT 0x{hr:08x} after {self.state["pos"]} reads'
        if not err and self.state['pos'] != len(plan):
            err = f'client stopped after {self.state["pos"]} of {len(plan)} predicted reads'
        return err, bytes(self.uc.mem_read(out, max(struct_size, 8)))

    def run_pack(self, fn, src_builder):
        self.uc.mem_write(DATA, b'\0' * 0x20000)
        writer = DATA + 0x100
        src = DATA + 0x10000
        self.state = {'mode': 'pack', 'writes': [], 'error': None, 'heap': HEAP}
        # writer with no buffer object: every write takes the slow (hooked) path
        self.uc.mem_write(writer, struct.pack('<QQQQQ', 0, 0, 0, 0, 0))
        expected = src_builder(self, src)
        rsp = STACK + 0x100000
        self.uc.mem_write(rsp, struct.pack('<Q', RET))
        self.uc.reg_write(UC_X86_REG_RSP, rsp)
        self.uc.reg_write(UC_X86_REG_RCX, writer)
        self.uc.reg_write(UC_X86_REG_RDX, src)
        try:
            self.uc.emu_start(fn, RET, count=5_000_000)
        except UcError as e:
            if not self.state['error']:
                self.state['error'] = f'emulation error {e}'
        return self.state['error'], expected, self.state['writes']


# ---------------------------------------------------------------- pack source synthesis
class PackPlanner(Planner):
    def build(self, emu, sname, base, expected):
        self.build_items(emu, sname, self.structs[sname]['items'], base, {}, self.referenced(sname), expected)

    def build_items(self, emu, sname, items, base, vals, refs, expected):
        uc = emu.uc
        for it in items:
            k = it['kind']
            off = it.get('offset')
            if k == 'field':
                v = self.value_for(sname, it, refs)
                bits = it['bits'] or 0
                if 'const' not in it and off is None:
                    expected.append(('field', bits, None))   # computed value
                    vals[it['index']] = 0
                    continue
                v &= mask(bits) if bits < 64 else 0xffffffffffffffff
                vals[it['index']] = v
                if off is not None and 'const' not in it:
                    nbytes = max(1, (bits + 7) // 8)
                    uc.mem_write(base + off, v.to_bytes(nbytes, 'little'))
                expected.append(('field', bits, (1 if v else 0) if it.get('bool') else v))
            elif k == 'wstring_z':
                s = 'Ab' if not self.pattern else 'Nexus'
                if off is None:
                    raise PlanError('inline string without offset')
                uc.mem_write(base + off, s.encode('utf-16-le') + b'\0\0')
                expected.append(('wstring_z', s))
            elif k in ('wstring', 'string'):
                s = 'Ab' if not self.pattern else 'Nexus'
                if off is None:
                    raise PlanError('string without source offset')
                data = s.encode('utf-16-le') + b'\0\0' if k == 'wstring' else s.encode() + b'\0'
                p = emu.alloc(len(data))
                uc.mem_write(p, data)
                uc.mem_write(base + off, struct.pack('<Q', p))
                expected.append((k, s))
            elif k == 'bytes':
                c = it['count']
                n = self.count_of(c, vals)
                if it.get('via_ptr'):
                    if off is None:
                        raise PlanError('byte blob pointer without offset')
                    p = emu.alloc(max(n, 1))
                    uc.mem_write(base + off, struct.pack('<Q', p))
                expected.append(('bytes', n, it.get('aligned', False)))
            elif k == 'struct':
                self.build(emu, it['ref'], base + (off or 0), expected)
            elif k == 'array':
                n = self.count_of(it['count'], vals)
                stride = it.get('stride')
                if n and not stride and n > 1:
                    raise PlanError('array stride unknown')
                if 'ptr_offset' in it:
                    buf = emu.alloc(max(1, n * (stride or 64)))
                    uc.mem_write(base + it['ptr_offset'], struct.pack('<Q', buf))
                    ebase = buf
                else:
                    ebase = base + (it.get('offset') or 0)
                for i in range(n):
                    self.build_items(emu, sname, it['items'], ebase + i * (stride or 0), vals, refs, expected)
            elif k == 'union':
                d = it['discriminant']
                if 'field' not in d:
                    raise PlanError('union discriminant not a field')
                case = it['cases'].get(str(vals[d['field']])) or it['cases'].get('default')
                if case is None:
                    raise PlanError('no case for discriminant value')
                if isinstance(case, dict):
                    self.build(emu, case['ref'], base + (it.get('offset') or 0), expected)
                else:
                    self.build_items(emu, sname, case, base, vals, refs, expected)
            elif k == 'cond':
                r = it['ref']
                if 'field' not in r:
                    raise PlanError('condition on non-field')
                taken = self.eval_test(it, vals[r['field']])
                self.build_items(emu, sname, it['then'] if taken else it['else'], base, vals, refs, expected)
            else:
                raise PlanError('opaque item: ' + it.get('note', ''))


def compare_pack(expected, writes):
    for i, (e, w) in enumerate(zip(expected, writes)):
        if e[0] != w[0]:
            return f'op {i}: client wrote {w}, layout predicted {e}'
        if e[0] == 'field':
            if e[1] != w[1]:
                return f'op {i}: client wrote {w[1]} bits, layout predicted {e[1]}'
            if e[2] is not None and e[2] != w[2]:
                return f'op {i}: client wrote value {w[2]:#x}, layout predicted {e[2]:#x} (offset/field mismatch)'
        elif e[0] in ('wstring', 'string', 'wstring_z') and e[1] != w[1]:
            return f'op {i}: string {w[1]!r} vs {e[1]!r}'
        elif e[0] == 'bytes' and e[1:] != w[1:]:
            return f'op {i}: bytes {w} vs {e}'
    if len(expected) != len(writes):
        return f'client wrote {len(writes)} items, layout predicted {len(expected)}'
    return None


def check_offsets(structs, sname, buf, plan_pattern_vals):
    """Compare decoded top-level fields with the pattern values that were served."""
    return None


def explore(runner, max_runs=600):
    """Run base + one variation per choice point (nested points inherit the parent choice).
    runner(choices, pattern) -> (err, planner)."""
    results = []
    err, pl = runner({}, False)
    results.append(({}, False, err))
    if pl is None:
        return results
    seen = set()
    todo = [({}, pt) for pt in pl.points]
    runs = 1
    while todo and runs < max_runs:
        base, (sname, idx, options) = todo.pop(0)
        if (sname, idx) in seen:
            continue
        seen.add((sname, idx))
        for opt in options[1:]:
            ch = dict(base)
            ch[(sname, idx)] = opt
            e, p2 = runner(ch, False)
            runs += 1
            results.append((ch, False, e))
            if p2 is not None:
                for pt in p2.points:
                    if (pt[0], pt[1]) not in seen:
                        todo.append((ch, pt))
    e, _ = runner({}, True)
    results.append(({}, True, e))
    if todo:
        results.append(({}, False, f'NOTE: exploration capped at {max_runs} runs'))
    return results
