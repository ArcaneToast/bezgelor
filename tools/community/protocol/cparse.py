"""Minimal parser for Ghidra-decompiled C (the subset Ghidra emits for small functions).

Produces a statement tree and expression ASTs. It is deliberately tolerant: anything it
cannot understand becomes an Opaque node, so callers can report "partial" instead of guessing.
"""
import re

TOKEN_RE = re.compile(r"""
    (?P<ws>\s+|//[^\n]*|/\*.*?\*/)
  | (?P<num>0x[0-9a-fA-F]+[uUlL]*|\d+\.\d*(?:e[+-]?\d+)?[fF]?|\d+[uUlL]*)
  | (?P<char>'(?:\\.|[^'\\])*')
  | (?P<str>"(?:\\.|[^"\\])*"|L"(?:\\.|[^"\\])*")
  | (?P<id>[A-Za-z_][A-Za-z0-9_]*(?:::[A-Za-z_][A-Za-z0-9_]*)*)
  | (?P<op>>>=|<<=|->|\+\+|--|<<|>>|<=|>=|==|!=|&&|\|\||[-+*/%&|^]=|[-+*/%&|^!~<>=?:;,.(){}\[\]])
""", re.S | re.X)

BASE_TYPES = {
    'void': 0, 'bool': 1, 'char': 1, 'uchar': 1, 'byte': 1, 'undefined': 1, 'undefined1': 1,
    'short': 2, 'ushort': 2, 'undefined2': 2, 'wchar_t': 2, 'wchar16': 2, 'word': 2, 'WORD': 2,
    'int': 4, 'uint': 4, 'undefined4': 4, 'float': 4, 'dword': 4, 'DWORD': 4, 'long': 4, 'ulong': 4,
    'undefined3': 3, 'undefined5': 5, 'undefined6': 6, 'undefined7': 7,
    'longlong': 8, 'ulonglong': 8, 'undefined8': 8, 'double': 8, 'qword': 8, 'code': 1,
    'LPVOID': 8, 'HANDLE': 8, 'size_t': 8, 'BOOL': 4, 'LONG': 4, 'ULONG': 4,
    'undefined16': 16, 'float10': 10,
}


class Tok:
    __slots__ = ('kind', 'val')

    def __init__(self, kind, val):
        self.kind, self.val = kind, val

    def __repr__(self):
        return f'{self.kind}:{self.val}'


def tokenize(src):
    out = []
    pos = 0
    while pos < len(src):
        m = TOKEN_RE.match(src, pos)
        if not m:
            out.append(Tok('op', src[pos]))
            pos += 1
            continue
        pos = m.end()
        k = m.lastgroup
        if k == 'ws':
            continue
        out.append(Tok(k, m.group(k)))
    out.append(Tok('eof', ''))
    return out


def num_value(s):
    s = s.rstrip('uUlL')
    if s.startswith(('0x', '0X')):
        return int(s, 16)
    if '.' in s or 'e' in s.lower():
        return float(s.rstrip('fF'))
    return int(s)


# ---------------------------------------------------------------- expressions
# AST nodes are tuples: ('num', v) ('var', name) ('cast', typename, ptrdepth, e)
# ('deref', e) ('addr', e) ('idx', a, i) ('call', fexpr, [args]) ('bin', op, a, b)
# ('un', op, e) ('assign', op, lhs, rhs) ('tern', c, a, b) ('member', e, name)
# ('char', text) ('postinc', op, e)

BINPREC = [
    ('||',), ('&&',), ('|',), ('^',), ('&',), ('==', '!='), ('<', '>', '<=', '>='),
    ('<<', '>>'), ('+', '-'), ('*', '/', '%'),
]
PREC = {}
for i, ops in enumerate(BINPREC):
    for o in ops:
        PREC[o] = i + 1
ASSIGN_OPS = {'=', '+=', '-=', '*=', '/=', '%=', '&=', '|=', '^=', '<<=', '>>='}


class ParseError(Exception):
    pass


class Parser:
    def __init__(self, toks, known_vars=()):
        self.t = toks
        self.i = 0
        self.vars = set(known_vars)

    def peek(self, k=0):
        return self.t[min(self.i + k, len(self.t) - 1)]

    def next(self):
        tok = self.t[self.i]
        self.i += 1
        return tok

    def accept(self, val):
        if self.peek().val == val and self.peek().kind in ('op', 'id'):
            self.i += 1
            return True
        return False

    def expect(self, val):
        if not self.accept(val):
            raise ParseError(f'expected {val!r} got {self.peek()!r} at {self.i}')

    # --- type detection
    def is_type_name(self, name):
        if name in BASE_TYPES or name in ('struct', 'unsigned', 'signed', 'const'):
            return True
        if name in self.vars:
            return False
        if name.startswith(('DAT_', 'PTR_', 'FUN_', 'param_', 'local_', 'LAB_', 'Msg_', 'switchD')):
            return False
        # Ghidra-generated struct types / typedefs: Capitalised or contain '::'
        return False

    def try_cast(self):
        """At '(' : if it is a cast '(type *...)' return (typename, depth) and consume."""
        save = self.i
        if self.peek().val != '(':
            return None
        self.i += 1
        names = []
        while self.peek().kind == 'id' and self.peek().val in ('struct', 'unsigned', 'signed', 'const'):
            names.append(self.next().val)
        tok = self.peek()
        if tok.kind != 'id':
            self.i = save
            return None
        if not (self.is_type_name(tok.val) or names):
            # unknown identifier: '(T *...)' is always a cast; '(T)x' if T is not a variable
            nxt, nxt2 = self.peek(1), self.peek(2)
            unknown = (tok.val not in self.vars and not tok.val.startswith(
                ('DAT_', 'PTR_', 'FUN_', 'param_', 'local_', 'LAB_', 'Msg_', 'switchD', 'in_', 'extraout_', 'unaff_')))
            if not unknown:
                self.i = save
                return None
            if not (nxt.val == '*' or (nxt.val == ')' and (nxt2.kind in ('id', 'num') or nxt2.val in ('(', '*', '&')))):
                self.i = save
                return None
        names.append(self.next().val)
        depth = 0
        while self.peek().val == '*':
            self.i += 1
            depth += 1
        if self.peek().val != ')':
            self.i = save
            return None
        self.i += 1
        return (' '.join(names), depth)

    # --- expression grammar
    def expr(self):
        e = self.assign()
        while self.peek().val == ',':
            self.i += 1
            e2 = self.assign()
            e = ('comma', e, e2)
        return e

    def assign(self):
        lhs = self.ternary()
        if self.peek().kind == 'op' and self.peek().val in ASSIGN_OPS:
            op = self.next().val
            rhs = self.assign()
            return ('assign', op, lhs, rhs)
        return lhs

    def ternary(self):
        c = self.binary(1)
        if self.accept('?'):
            a = self.assign()
            self.expect(':')
            b = self.assign()
            return ('tern', c, a, b)
        return c

    def binary(self, minp):
        lhs = self.unary()
        while True:
            tok = self.peek()
            if tok.kind != 'op' or tok.val not in PREC or PREC[tok.val] < minp:
                return lhs
            op = self.next().val
            rhs = self.binary(PREC[op] + 1)
            lhs = ('bin', op, lhs, rhs)

    def unary(self):
        tok = self.peek()
        if tok.kind == 'op':
            if tok.val == '(':
                c = self.try_cast()
                if c:
                    return ('cast', c[0], c[1], self.unary())
            if tok.val in ('*', '&', '-', '!', '~', '+'):
                self.i += 1
                e = self.unary()
                if tok.val == '*':
                    return ('deref', e)
                if tok.val == '&':
                    return ('addr', e)
                return ('un', tok.val, e)
            if tok.val in ('++', '--'):
                self.i += 1
                return ('preinc', tok.val, self.unary())
        return self.postfix()

    def postfix(self):
        e = self.primary()
        while True:
            v = self.peek().val
            if v == '(' and self.peek().kind == 'op':
                self.i += 1
                args = []
                if not self.accept(')'):
                    while True:
                        args.append(self.assign())
                        if self.accept(')'):
                            break
                        self.expect(',')
                e = ('call', e, args)
            elif v == '[':
                self.i += 1
                idx = self.expr()
                self.expect(']')
                e = ('idx', e, idx)
            elif v in ('.', '->'):
                self.i += 1
                e = ('member', e, self.next().val)
            elif v in ('++', '--'):
                self.i += 1
                e = ('postinc', v, e)
            else:
                return e

    def primary(self):
        tok = self.next()
        if tok.kind == 'num':
            return ('num', num_value(tok.val))
        if tok.kind == 'char':
            return ('char', tok.val)
        if tok.kind == 'str':
            return ('str', tok.val)
        if tok.kind == 'id':
            return ('var', tok.val)
        if tok.val == '(':
            e = self.expr()
            self.expect(')')
            return e
        raise ParseError(f'unexpected {tok!r} at {self.i}')

    # --- statements
    # ('block', [stmts]) ('if', cond, then, else|None) ('do', body, cond) ('while', cond, body)
    # ('for', init, cond, step, body) ('switch', expr, [(caseval|'default', [stmts])])
    # ('return', e|None) ('expr', e) ('goto', label) ('label', name) ('break',) ('continue',)
    # ('decl', type, depth, name)
    def statement(self):
        tok = self.peek()
        if tok.val == '{' and tok.kind == 'op':
            self.i += 1
            stmts = []
            while not self.accept('}'):
                if self.peek().kind == 'eof':
                    raise ParseError('eof in block')
                stmts.append(self.statement())
            return ('block', stmts)
        if tok.kind == 'id':
            v = tok.val
            if v == 'if':
                self.i += 1
                self.expect('(')
                c = self.expr()
                self.expect(')')
                th = self.statement()
                el = None
                if self.peek().val == 'else':
                    self.i += 1
                    el = self.statement()
                return ('if', c, th, el)
            if v == 'do':
                self.i += 1
                body = self.statement()
                self.expect('while')
                self.expect('(')
                c = self.expr()
                self.expect(')')
                self.expect(';')
                return ('do', body, c)
            if v == 'while':
                self.i += 1
                self.expect('(')
                c = self.expr()
                self.expect(')')
                return ('while', c, self.statement())
            if v == 'for':
                self.i += 1
                self.expect('(')
                init = None if self.peek().val == ';' else self.expr()
                self.expect(';')
                c = None if self.peek().val == ';' else self.expr()
                self.expect(';')
                step = None if self.peek().val == ')' else self.expr()
                self.expect(')')
                return ('for', init, c, step, self.statement())
            if v == 'switch':
                self.i += 1
                self.expect('(')
                e = self.expr()
                self.expect(')')
                self.expect('{')
                cases = []
                cur = None
                while not self.accept('}'):
                    if self.peek().val == 'case':
                        self.i += 1
                        ce = self.ternary()
                        self.expect(':')
                        cur = (ce, [])
                        cases.append(cur)
                    elif self.peek().val == 'default':
                        self.i += 1
                        self.expect(':')
                        cur = ('default', [])
                        cases.append(cur)
                    else:
                        s = self.statement()
                        if cur is None:
                            cur = ('pre', [])
                            cases.append(cur)
                        cur[1].append(s)
                return ('switch', e, cases)
            if v == 'return':
                self.i += 1
                e = None if self.peek().val == ';' else self.expr()
                self.expect(';')
                return ('return', e)
            if v == 'goto':
                self.i += 1
                lab = self.next().val
                self.expect(';')
                return ('goto', lab)
            if v == 'break':
                self.i += 1
                self.expect(';')
                return ('break',)
            if v == 'continue':
                self.i += 1
                self.expect(';')
                return ('continue',)
            if self.peek(1).val == ':' and self.peek(1).kind == 'op' and v not in ('default',):
                self.i += 2
                return ('label', v)
            # declaration?  (known type, or 'T *...name;' with T not a variable)
            j = 1
            while self.peek(j).val == '*':
                j += 1
            looks_decl = (v not in self.vars and self.peek(j).kind == 'id'
                          and self.peek(j + 1).val in (';', '=', '['))
            if self.is_type_name(v) or v in ('struct', 'unsigned', 'const') or looks_decl:
                save = self.i
                try:
                    return self.declaration()
                except ParseError:
                    self.i = save
        if tok.val == ';':
            self.i += 1
            return ('block', [])
        e = self.expr()
        self.expect(';')
        return ('expr', e)

    def declaration(self):
        names = []
        while self.peek().val in ('struct', 'unsigned', 'signed', 'const'):
            names.append(self.next().val)
        names.append(self.next().val)
        depth = 0
        while self.accept('*'):
            depth += 1
        if self.peek().kind != 'id':
            raise ParseError('decl')
        name = self.next().val
        arr = None
        if self.accept('['):
            arr = self.expr()
            self.expect(']')
        if self.peek().val not in (';', '='):
            raise ParseError('decl2')
        init = None
        if self.accept('='):
            init = self.assign()
        self.expect(';')
        self.vars.add(name)
        return ('decl', ' '.join(names), depth, name, arr, init)


SIG_RE = re.compile(r'^(?P<ret>[\w\s\*]+?)\s*\b(?P<name>[A-Za-z_][\w:]*)\s*\((?P<params>[^)]*)\)\s*$', re.S)


def parse_function(src):
    """Return dict(name, params=[(type, depth, name)], locals={name:(type,depth,arr)}, body=stmt)."""
    # strip header comment lines
    lines = [ln for ln in src.split('\n') if not ln.startswith('//')]
    text = '\n'.join(lines).strip()
    text = re.sub(r'/\*.*?\*/', '', text, flags=re.S).strip()
    brace = text.index('{')
    sig = ' '.join(text[:brace].split())
    m = SIG_RE.match(sig)
    if not m:
        raise ParseError('signature: ' + sig)
    params = []
    for p in m.group('params').split(','):
        p = p.strip()
        if not p or p == 'void':
            continue
        pm = re.match(r'^(.*?)(\**)\s*([A-Za-z_]\w*)$', p.replace(' *', '*').replace('* ', '*'))
        if not pm:
            continue
        ty = pm.group(1).replace('*', '').strip()
        depth = p.count('*')
        params.append((ty, depth, pm.group(3)))
    toks = tokenize(text[brace:])
    parser = Parser(toks, known_vars=[p[2] for p in params])
    body = parser.statement()
    locs = {}

    def walk(s):
        if s is None:
            return
        k = s[0]
        if k == 'decl':
            locs[s[3]] = (s[1], s[2], s[4])
        elif k == 'block':
            for x in s[1]:
                walk(x)
        elif k == 'if':
            walk(s[2])
            walk(s[3])
        elif k in ('do',):
            walk(s[1])
        elif k == 'while':
            walk(s[2])
        elif k == 'for':
            walk(s[4])
        elif k == 'switch':
            for _, ss in s[2]:
                for x in ss:
                    walk(x)
    walk(body)
    return {'name': m.group('name'), 'params': params, 'locals': locs, 'body': body}


def type_size(tname, depth):
    """Size of the object a value of this type occupies (pointer = 8)."""
    if depth > 0:
        return 8
    return BASE_TYPES.get(tname.split()[-1], 8)


def pointee_size(tname, depth):
    """Element size used for pointer arithmetic on a variable of this type."""
    if depth == 0:
        return 1
    if depth > 1:
        return 8
    s = BASE_TYPES.get(tname.split()[-1])
    return s if s else 1


def expr_str(e):
    """Render an AST back to compact C (for notes)."""
    k = e[0]
    if k == 'num':
        v = e[1]
        return hex(v) if isinstance(v, int) and abs(v) > 9 else str(v)
    if k in ('var', 'char', 'str'):
        return e[1]
    if k == 'cast':
        return f'({e[1]}{"*" * e[2]}){expr_str(e[3])}'
    if k == 'deref':
        return '*' + expr_str(e[1])
    if k == 'addr':
        return '&' + expr_str(e[1])
    if k == 'idx':
        return f'{expr_str(e[1])}[{expr_str(e[2])}]'
    if k == 'call':
        return f'{expr_str(e[1])}({", ".join(expr_str(a) for a in e[2])})'
    if k == 'bin':
        return f'({expr_str(e[2])} {e[1]} {expr_str(e[3])})'
    if k == 'un':
        return e[1] + expr_str(e[2])
    if k == 'assign':
        return f'{expr_str(e[2])} {e[1]} {expr_str(e[3])}'
    if k == 'tern':
        return f'({expr_str(e[1])} ? {expr_str(e[2])} : {expr_str(e[3])})'
    if k == 'member':
        return f'{expr_str(e[1])}.{e[2]}'
    if k == 'comma':
        return f'{expr_str(e[1])}, {expr_str(e[2])}'
    if k in ('postinc',):
        return expr_str(e[2]) + e[1]
    if k in ('preinc',):
        return e[1] + expr_str(e[2])
    return '?'
