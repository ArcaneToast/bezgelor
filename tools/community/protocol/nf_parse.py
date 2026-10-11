"""Extract NexusForever message models (names, order, declared widths) for the join.

Parses NexusForever C# sources loosely: classes, properties, enums, and the bodies of
Write(GamePacketWriter) / Read(GamePacketReader). Each body becomes an op list:
  {"kind": "field", "name": "Guid", "bits": 32, "nftype": "uint", "default_bits": bool}
  {"kind": "wstring"|"string"|"wstring_z"|"bytes"|"vector3"|"packed_vector3", "name": ...}
  {"kind": "struct", "name": "Item", "class": "Item"}
  {"kind": "array", "name": "Stats", "items": [...]}
  {"kind": "cond"|"switch", "text": ..., "items"/"cases": ...}
  {"kind": "unknown", "text": ...}
"""
import os
import re

TYPE_BITS = {'bool': 1, 'byte': 8, 'sbyte': 8, 'ushort': 16, 'short': 16, 'uint': 32, 'int': 32,
             'float': 32, 'ulong': 64, 'long': 64, 'double': 64, 'char': 16}

CLASS_RE = re.compile(r'\b(?:public|internal|private|protected)?\s*(?:sealed\s+|abstract\s+|static\s+|partial\s+)*'
                      r'(class|struct|record|interface)\s+(\w+)(?:<[^>]*>)?\s*(?::\s*([^{]+))?\{')
ENUM_RE = re.compile(r'\benum\s+(\w+)')
PROP_RE = re.compile(r'public\s+(?:virtual\s+|override\s+|required\s+)?([\w<>\[\],\.\? ]+?)\s+(\w+)\s*(?:\{|=|;)')
MSG_RE = re.compile(r'\[Message\(GameMessageOpcode\.(\w+)')


def strip_comments(s):
    s = re.sub(r'/\*.*?\*/', '', s, flags=re.S)
    return re.sub(r'//[^\n]*', '', s)


def match_brace(s, i):
    """s[i] == '{' -> index of matching '}'."""
    depth = 0
    j = i
    in_str = None
    while j < len(s):
        c = s[j]
        if in_str:
            if c == '\\':
                j += 2
                continue
            if c == in_str:
                in_str = None
        elif c in '"\'':
            in_str = c
        elif c == '{':
            depth += 1
        elif c == '}':
            depth -= 1
            if depth == 0:
                return j
        j += 1
    return len(s) - 1


def split_args(s):
    out, depth, cur = [], 0, ''
    for c in s:
        if c in '([{<' and not (c == '<' and False):
            depth += 1 if c != '<' else 0
        if c in ')]}':
            depth -= 1
        if c == ',' and depth == 0:
            out.append(cur.strip())
            cur = ''
        else:
            cur += c
    if cur.strip():
        out.append(cur.strip())
    return out


class CsClass:
    def __init__(self, name, parent, path, body, bases):
        self.name, self.parent, self.path, self.body = name, parent, path, body
        self.bases = bases
        self.props = {}
        self.write = None
        self.read = None
        self.opcode = None
        self.nested = {}


class NfIndex:
    def __init__(self, nf_root):
        self.classes = {}     # simple name -> [CsClass]
        self.enums = set()
        self.enum_values = {}
        self.by_opcode = {}   # opcode name -> [CsClass]
        roots = [os.path.join(nf_root, 'Source', d) for d in ('NexusForever.Network.World', 'NexusForever.Network',
                                                              'NexusForever.Network.Auth', 'NexusForever.Network.Sts',
                                                              'NexusForever.Game.Static')]
        for root in roots:
            for dp, _, files in os.walk(root):
                for fn in files:
                    if fn.endswith('.cs'):
                        self.load(os.path.join(dp, fn))
        self.opcodes = {}
        op = os.path.join(nf_root, 'Source', 'NexusForever.Network', 'Message', 'GameMessageOpcode.cs')
        if os.path.exists(op):
            for m in re.finditer(r'(\w+)\s*=\s*(0x[0-9A-Fa-f]+|\d+)', strip_comments(open(op).read())):
                self.opcodes[m.group(1)] = int(m.group(2), 0)

    def load(self, path):
        try:
            src = strip_comments(open(path, encoding='utf-8-sig').read())
        except UnicodeDecodeError:
            return
        for m in ENUM_RE.finditer(src):
            self.enums.add(m.group(1))
            ob = src.find('{', m.end())
            if ob < 0:
                continue
            body = src[ob + 1:match_brace(src, ob)]
            vals, cur = {}, -1
            for part in body.split(','):
                part = re.sub(r'\[[^\]]*\]', '', part).strip()
                mm = re.match(r'^(\w+)\s*(?:=\s*(.+))?$', part, re.S)
                if not mm:
                    continue
                if mm.group(2):
                    try:
                        cur = int(mm.group(2).strip().rstrip('uUlL'), 0)
                    except ValueError:
                        cur = vals.get(mm.group(2).strip(), cur + 1)
                else:
                    cur += 1
                vals[mm.group(1)] = cur
            self.enum_values.setdefault(m.group(1), vals)
        self.scan(src, 0, len(src), None, path)

    def scan(self, src, start, end, parent, path):
        pos = start
        while True:
            m = CLASS_RE.search(src, pos, end)
            if not m:
                return
            ob = m.end() - 1
            cb = match_brace(src, ob)
            body = src[ob + 1:cb]
            cls = CsClass(m.group(2), parent, path, body, (m.group(3) or '').strip())
            pre = src[max(start, m.start() - 300):m.start()]
            om = list(MSG_RE.finditer(pre))
            if om and parent is None:
                cls.opcode = om[-1].group(1)
            # nested classes first; remove them from the body for property / method scanning
            self.scan(src, ob + 1, cb, cls, path)
            flat = self.remove_nested(body)
            for pm in re.finditer(r'(?m)^\s*([\w<>\[\],\.\?]+)\s+(\w+)\s*\{\s*get', flat):
                if pm.group(1) not in ('public', 'private', 'protected', 'internal', 'return', 'new'):
                    cls.props.setdefault(pm.group(2), pm.group(1))
            for pm in PROP_RE.finditer(flat):
                ty, nm = pm.group(1).strip(), pm.group(2)
                if ty in ('void', 'class', 'struct', 'override') or nm in ('Write', 'Read'):
                    continue
                cls.props.setdefault(nm, ty)
            cls.write = self.method(flat, r'void\s+Write\s*\(\s*GamePacketWriter\s+(\w+)\s*\)')
            cls.read = self.method(flat, r'void\s+Read\s*\(\s*GamePacketReader\s+(\w+)\s*\)')
            self.classes.setdefault(cls.name, []).append(cls)
            if parent is not None:
                parent.nested[cls.name] = cls
            if cls.opcode:
                self.by_opcode.setdefault(cls.opcode, []).append(cls)
            pos = cb + 1

    @staticmethod
    def remove_nested(body):
        out, pos = '', 0
        while True:
            m = CLASS_RE.search(body, pos)
            if not m:
                return out + body[pos:]
            out += body[pos:m.start()]
            pos = match_brace(body, m.end() - 1) + 1

    @staticmethod
    def method(body, sig):
        m = re.search(sig, body)
        if not m:
            return None
        j = skip_ws(body, m.end())
        if body.startswith('=>', j):
            end = body.find(';', j)
            return (m.group(1), body[j + 2:end + 1])
        if j >= len(body) or body[j] != '{':
            return None
        return (m.group(1), body[j + 1:match_brace(body, j)])

    def resolve(self, tname, ctx):
        """Find a class by type name, preferring nested classes visible from ctx."""
        tname = re.sub(r'\?$', '', tname.strip())
        tname = tname.split('.')[-1]
        c = ctx
        while c is not None:
            if tname in c.nested:
                return c.nested[tname]
            c = c.parent
        cands = self.classes.get(tname, [])
        if ctx is not None:
            same = [x for x in cands if x.path == ctx.path]
            if same:
                return same[0]
        withio = [x for x in cands if x.write or x.read]
        return (withio or cands or [None])[0]


# ------------------------------------------------------------------ statement parsing
def statements(body):
    """Split a C# method body into a nested statement list."""
    toks = []
    i, n = 0, len(body)
    out = []
    while i < n:
        while i < n and body[i] in ' \t\r\n':
            i += 1
        if i >= n:
            break
        st, i = one_statement(body, i)
        if st is not None:
            out.append(st)
    return out


def read_paren(s, i):
    """s[i]=='(' -> (inner, index after ')')."""
    depth = 0
    j = i
    while j < len(s):
        if s[j] == '(':
            depth += 1
        elif s[j] == ')':
            depth -= 1
            if depth == 0:
                return s[i + 1:j], j + 1
        elif s[j] == '"':
            j += 1
            while j < len(s) and s[j] != '"':
                j += 2 if s[j] == '\\' else 1
        j += 1
    return s[i + 1:], len(s)


def skip_ws(s, i):
    while i < len(s) and s[i] in ' \t\r\n':
        i += 1
    return i


def one_statement(s, i):
    i = skip_ws(s, i)
    if i >= len(s):
        return None, i
    if s[i] == '{':
        j = match_brace(s, i)
        return ('block', statements(s[i + 1:j])), j + 1
    if s[i] == ';':
        return None, i + 1
    m = re.match(r'(if|foreach|for|while|switch|else|do|using|lock)\b', s[i:])
    if m:
        kw = m.group(1)
        if kw == 'else':
            # stray else (handled by if)
            st, j = one_statement(s, i + 4)
            return st, j
        if kw == 'do':
            body, j = one_statement(s, i + 2)
            j = skip_ws(s, j)
            mm = re.match(r'while\s*', s[j:])
            if mm:
                cond, j = read_paren(s, j + mm.end())
                j = skip_ws(s, j)
                if j < len(s) and s[j] == ';':
                    j += 1
                return ('loop', 'do-while ' + cond, body), j
            return ('loop', 'do', body), j
        j = skip_ws(s, i + len(kw))
        cond, j = read_paren(s, j)
        if kw == 'switch':
            j = skip_ws(s, j)
            cb = match_brace(s, j)
            inner = s[j + 1:cb]
            cases = []
            for part in re.split(r'(?=\bcase\b|\bdefault\s*:)', inner):
                mm = re.match(r'\s*(case\s+(.+?)|default)\s*:(?!:)', part, re.S)
                if not mm:
                    continue
                label = mm.group(2).strip() if mm.group(2) else 'default'
                cases.append((label, statements(part[mm.end():])))
            return ('switch', cond, cases), cb + 1
        body, j = one_statement(s, j)
        if kw == 'if':
            k = skip_ws(s, j)
            if s.startswith('else', k) and not re.match(r'\w', s[k + 4:k + 5] or ' '):
                els, j = one_statement(s, k + 4)
                return ('if', cond, body, els), j
            return ('if', cond, body, None), j
        if kw in ('foreach', 'for', 'while'):
            return ('loop', kw + ' ' + cond, body), j
        return body, j
    # simple statement up to ';' at depth 0 (lambdas may contain braces)
    depth = 0
    j = i
    while j < len(s):
        c = s[j]
        if c in '({[':
            depth += 1
        elif c in ')}]':
            depth -= 1
        elif c == '"':
            j += 1
            while j < len(s) and s[j] != '"':
                j += 2 if s[j] == '\\' else 1
        elif c == ';' and depth == 0:
            break
        j += 1
    return ('stmt', ' '.join(s[i:j].split())), j + 1


# ------------------------------------------------------------------ interpretation
class Interp:
    def __init__(self, idx):
        self.idx = idx
        self.memo = {}

    def ops(self, cls, mode, depth=0):
        """mode 'write' or 'read'."""
        key = (id(cls), mode)
        if key in self.memo:
            return self.memo[key]
        self.memo[key] = []
        meth = cls.write if mode == 'write' else cls.read
        if meth is None or depth > 12:
            return []
        var, body = meth
        res = self.block(statements(body), cls, mode, var, {}, depth)
        self.memo[key] = res
        return res

    def block(self, stmts, cls, mode, var, locs, depth):
        out = []
        for st in stmts:
            out.extend(self.stmt(st, cls, mode, var, locs, depth))
        return out

    def ptype(self, expr, cls, locs):
        e = expr.strip()
        m = re.match(r'^\((\w+)\)\s*(.+)$', e)
        if m:
            return m.group(1)
        e = re.sub(r'\?\.', '.', e)
        if e.endswith('.Count') or e.endswith('.Length') or e.endswith('.Count()'):
            return 'int'
        if e in ('true', 'false'):
            return 'bool'
        if e in locs:
            return locs[e]
        if re.search(r'\.(X|Y|Z|W)$', e):
            return 'float'
        parts = e.split('.')
        c = cls
        ty = None
        if len(parts) > 1 and parts[0] in locs and locs[parts[0]] not in (None, 'var'):
            ty = locs[parts[0]]
            c = self.idx.resolve(ty, cls)
            parts = parts[1:]
        for p in parts:
            p = re.sub(r'\[.*\]$', '', p)
            if c is None:
                return None
            ty = self.prop_type(c, p)
            if ty is None:
                return None
            c = self.idx.resolve(ty, c)
        return ty

    def prop_type(self, cls, name):
        c = cls
        while c is not None:
            if name in c.props:
                return c.props[name]
            # base classes
            base = c.bases.split(',')[0].strip() if c.bases else ''
            bc = self.idx.resolve(base, c) if base and not base.startswith('I') else None
            if bc is not None and bc is not c and name in bc.props:
                return bc.props[name]
            c = None
        return None

    def bits_of_type(self, ty):
        if ty is None:
            return None
        t = ty.strip().rstrip('?')
        if t in TYPE_BITS:
            return TYPE_BITS[t]
        if t.split('.')[-1] in self.idx.enums:
            return 64          # Write<T>(enum) / ReadEnum<T>() default width in NexusForever
        return None

    @staticmethod
    def clean_name(e):
        e = e.strip()
        e = re.sub(r'^\(\w+\)\s*', '', e)
        e = re.sub(r'\?\.', '.', e)
        e = re.sub(r'\.Count(\(\))?$|\.Length$', 'Count', e)
        e = re.sub(r'^(this\.)', '', e)
        return e

    def stmt(self, st, cls, mode, var, locs, depth):
        k = st[0]
        if k == 'block':
            return self.block(st[1], cls, mode, var, locs, depth)
        if k == 'if':
            th = self.stmt(st[2], cls, mode, var, locs, depth) if st[2] else []
            el = self.stmt(st[3], cls, mode, var, locs, depth) if st[3] else []
            if not th and not el:
                return []
            return [{'kind': 'cond', 'text': st[1], 'then': th, 'else': el}]
        if k == 'switch':
            cases = []
            for label, body in st[2]:
                cases.append((label, self.block(body, cls, mode, var, locs, depth)))
            if not any(c for _, c in cases):
                return []
            return [{'kind': 'switch', 'text': st[1], 'cases': cases}]
        if k == 'loop':
            hdr = st[1]
            inner_locs = dict(locs)
            name = None
            m = re.match(r'foreach\s+(?:\(?\s*)?(\w[\w<>\.]*)\s+(\w+)\s+in\s+(.+)$', hdr)
            if m:
                inner_locs[m.group(2)] = m.group(1)
                name = self.clean_name(m.group(3))
                coll_t = self.ptype(m.group(3), cls, locs)
                if m.group(1) == 'var' and coll_t:
                    mm = re.search(r'<\s*([\w\.]+)\s*>|^([\w\.]+)\[\]$', coll_t)
                    if mm:
                        inner_locs[m.group(2)] = mm.group(1) or mm.group(2)
            body = self.stmt(st[2], cls, mode, var, inner_locs, depth)
            mm = re.search(r'<\s*([\w\.]+)\s*;', hdr)
            count = None
            m2 = re.search(r'<\s*([^;]+?)\s*;', hdr)
            if m2:
                count = m2.group(1).strip()
            if not body:
                return []
            if name is None:
                for it in body:
                    mm = re.match(r'^(\w+)\[', it.get('name') or '')
                    if mm:
                        name = mm.group(1)
                        break
                if name is None and len(body) == 1 and body[0].get('name'):
                    name = body[0]['name']
            return [{'kind': 'array', 'name': name, 'count': count, 'items': body, 'text': hdr}]
        # simple statement
        s = st[1]
        w = re.escape(var)
        # Lists.ForEach(o => o.Write(writer))  /  ForEach(o => { ... })
        m = re.match(r'^([\w\.\?\[\]]+)\.ForEach\(\s*\(?(\w+)\)?\s*=>\s*(.+)\)$', s)
        if m:
            coll, v, lam = m.group(1), m.group(2), m.group(3).strip()
            coll_t = self.ptype(coll, cls, locs)
            el_t = None
            if coll_t:
                mm = re.search(r'<\s*([\w\.]+)\s*>|^([\w\.]+)\[\]$', coll_t)
                if mm:
                    el_t = mm.group(1) or mm.group(2)
            inner = dict(locs)
            if el_t:
                inner[v] = el_t
            if lam.startswith('{'):
                body = self.block(statements(lam[1:-1]), cls, mode, var, inner, depth)
            else:
                body = self.stmt(('stmt', lam), cls, mode, var, inner, depth)
            return [{'kind': 'array', 'name': self.clean_name(coll), 'count': None, 'items': body}]
        if mode == 'write':
            return self.write_stmt(s, cls, var, locs, depth)
        return self.read_stmt(s, cls, var, locs, depth)

    def struct_call(self, target, cls, mode, locs, depth):
        t = self.ptype(target, cls, locs)
        c = self.idx.resolve(t, cls) if t else None
        name = self.clean_name(target)
        node = {'kind': 'struct', 'name': name, 'class': c.name if c else t}
        if c is not None:
            node['items'] = self.ops(c, mode, depth + 1)
            if c.name in ('Vector3',):
                node['kind'] = 'vector3'
        else:
            node['unresolved'] = True
        return [node]

    def write_stmt(self, s, cls, var, locs, depth):
        w = re.escape(var)
        m = re.match(rf'^{w}\.(Write\w*)\((.*)\)$', s)
        if m:
            fn, args = m.group(1), split_args(m.group(2))
            if fn == 'Write':
                if not args:
                    return []
                expr = args[0]
                bits = None
                default = True
                if len(args) > 1:
                    mb = re.match(r'^(\d+)u?$', args[1].strip())
                    if mb:
                        bits = int(mb.group(1))
                        default = False
                ty = self.ptype(expr, cls, locs)
                if bits is None:
                    bits = self.bits_of_type(ty)
                    if ty and ty.endswith('[]') and 'ulong' in ty:
                        return [{'kind': 'bytes', 'name': self.clean_name(expr), 'elem': 'ulong[]'}]
                return [{'kind': 'field', 'name': self.clean_name(expr), 'bits': bits, 'nftype': ty,
                         'default_bits': default}]
            kinds = {'WriteStringWide': 'wstring', 'WriteString': 'string', 'WriteStringFixed': 'wstring_z',
                     'WriteBytes': 'bytes', 'WriteVector3': 'vector3', 'WritePackedVector3': 'packed_vector3',
                     'WritePackedFloat': 'packed_float'}
            if fn in kinds:
                node = {'kind': kinds[fn], 'name': self.clean_name(args[0]) if args else None}
                if fn == 'WritePackedFloat':
                    node = {'kind': 'field', 'name': node['name'], 'bits': 16, 'nftype': 'packedfloat',
                            'default_bits': False}
                return [node]
            if fn in ('WriteBits',):
                return [{'kind': 'unknown', 'text': s}]
            return [{'kind': 'unknown', 'text': s}]
        m = re.match(rf'^([\w\.\?\[\]\(\)]+?)\??\.Write\(\s*{w}\s*\)$', s)
        if m:
            return self.struct_call(m.group(1), cls, 'write', locs, 0)
        if var in s and ('Write' in s or 'writer' in s):
            return [{'kind': 'unknown', 'text': s}]
        # local declarations used later (e.g. var x = ...)
        md = re.match(r'^(?:var|[\w<>\.]+)\s+(\w+)\s*=\s*(.+)$', s)
        if md:
            locs[md.group(1)] = self.ptype(md.group(2), cls, locs) or 'var'
        return []

    def read_stmt(self, s, cls, var, locs, depth):
        w = re.escape(var)
        # X = reader.ReadUInt(5u)  /  var x = reader.ReadByte()
        m = re.match(rf'^(?:([\w<>\.\[\]]+)\s+)?([\w\.\[\]]+)\s*=\s*(?:\([\w\.]+\)\s*)?{w}\.(Read\w*)(?:<([\w\.]+)>)?\((.*)\)\s*(.*)$', s)
        if m:
            decl_t, target, fn, gen, args, rest = m.groups()
            if decl_t and decl_t != 'var':
                locs[target] = decl_t
            return self.read_call(fn, gen, args, target, cls, locs)
        m = re.match(rf'^([\w\.]+)\.Add\(\s*(?:\([\w\.]+\)\s*)?{w}\.(Read\w*)(?:<([\w\.]+)>)?\((.*?)\)\s*\)$', s)
        if m:
            return self.read_call(m.group(2), m.group(3), m.group(4), m.group(1), cls, locs)
        m = re.match(rf'^{w}\.(Read\w*|ResetBits)(?:<([\w\.]+)>)?\((.*)\)$', s)
        if m:
            if m.group(1) == 'ResetBits':
                return [{'kind': 'align'}]
            return self.read_call(m.group(1), m.group(2), m.group(3), None, cls, locs)
        m = re.match(rf'^([\w\.\?\[\]]+?)\??\.Read\(\s*{w}\s*\)$', s)
        if m:
            return self.struct_call(m.group(1), cls, 'read', locs, 0)
        # Xs.Add(...reader...) / inline new T(...) constructs: unknown
        if re.search(rf'\b{w}\b', s):
            m2 = re.match(r'^(?:var\s+)?(\w+)\s*=\s*new\s+([\w\.]+)\s*\(', s)
            if m2:
                locs[m2.group(1)] = m2.group(2)
                return []
            return [{'kind': 'unknown', 'text': s}]
        md = re.match(r'^(?:var|[\w<>\.]+)\s+(\w+)\s*=\s*new\s+([\w\.<>]+)', s)
        if md:
            locs[md.group(1)] = md.group(2)
        return []

    def read_call(self, fn, gen, args, target, cls, locs):
        name = self.clean_name(target) if target else None
        a = split_args(args) if args else []
        bits = None
        default = True
        if a:
            mb = re.match(r'^(\d+)u?$', a[0].strip())
            if mb:
                bits = int(mb.group(1))
                default = False
        simple = {'ReadBit': ('bool', 1), 'ReadByte': ('byte', 8), 'ReadUShort': ('ushort', 16),
                  'ReadShort': ('short', 16), 'ReadUInt': ('uint', 32), 'ReadInt': ('int', 32),
                  'ReadSingle': ('float', 32), 'ReadDouble': ('double', 64), 'ReadULong': ('ulong', 64),
                  'ReadLong': ('long', 64), 'ReadPackedFloat': ('packedfloat', 16)}
        if fn in simple:
            ty, dbits = simple[fn]
            if fn in ('ReadBit', 'ReadPackedFloat'):
                bits, default = dbits, False
            return [{'kind': 'field', 'name': name, 'bits': bits if bits is not None else dbits, 'nftype': ty,
                     'default_bits': default}]
        if fn == 'ReadEnum':
            return [{'kind': 'field', 'name': name, 'bits': bits if bits is not None else 64, 'nftype': gen,
                     'default_bits': default}]
        kinds = {'ReadWideString': 'wstring', 'ReadString': 'string', 'ReadWideStringFixed': 'wstring_z',
                 'ReadBytes': 'bytes', 'ReadVector3': 'vector3', 'ReadPackedVector3': 'packed_vector3'}
        if fn in kinds:
            return [{'kind': kinds[fn], 'name': name, 'arg': args}]
        return [{'kind': 'unknown', 'text': f'{fn}({args})'}]


def load(nf_root):
    idx = NfIndex(nf_root)
    return idx, Interp(idx)
