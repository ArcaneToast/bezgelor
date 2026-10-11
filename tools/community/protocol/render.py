"""Markdown + JSON rendering for the protocol reference (called by gen_docs.py)."""
import collections
import json
import os
import re

FAMILY_ORDER = None  # set from gen_docs
DIR_LABEL = {'s2c': 'S→C', 'c2s': 'C→S'}
DIR_LONG = {'s2c': 'server → client', 'c2s': 'client → server'}
CONF_LABEL = {'oracle-verified': 'oracle-verified', 'emulator-verified': 'emulator-verified',
              'decompile-derived': 'decompile-derived', 'manual': 'hand-documented', 'unparsed': 'not parsed',
              'nf-only': 'NF-only'}
CONF_RANK = {'oracle-verified': 0, 'emulator-verified': 1, 'manual': 2, 'decompile-derived': 3, 'unparsed': 4,
             'nf-only': 5}


def slug(s):
    return re.sub(r'[^a-z0-9]+', '-', s.lower()).strip('-')


def esc(s):
    return str(s).replace('|', '\\|').replace('<', '&lt;').replace('>', '&gt;')


def struct_anchor(dirkey, name):
    return f'{dirkey}-{slug(name)}'


def msg_anchor(m):
    return m['id_hex'].lower()


# ------------------------------------------------------------------ field tables
def type_cell(f, dirkey, link_prefix):
    t = f['type']
    if t in ('uint', 'uint8', 'uint16', 'uint64'):
        return 'bool' if f.get('bool') else 'uint'
    if t == 'float32':
        return 'float'
    if t == 'struct':
        return f'[{esc(f["struct"])}]({link_prefix}structs.md#{struct_anchor(dirkey, f["struct"])})'
    if t == 'array':
        return 'array'
    if t == 'union':
        return 'union'
    if t == 'optional':
        return 'optional'
    if t == 'bytes':
        return 'bytes (aligned)' if f.get('aligned') else 'bytes'
    if t == 'align_to_byte':
        return '(align)'
    return t


def bits_cell(f, structs_dir):
    t = f['type']
    if t in ('uint', 'uint8', 'uint16', 'uint64', 'float32'):
        return str(f['bits'])
    if t == 'wstring':
        return '1+7/15+16·n'
    if t == 'string':
        return '1+7/15+8·n'
    if t == 'wstring_z':
        return '16+16·(n+1)'
    if t == 'bytes':
        c = f.get('count') or {}
        if 'const' in c:
            return str(8 * c['const'])
        return '8·n'
    if t == 'struct':
        s = structs_dir.get(f['struct'])
        if s and s.get('fixed_bits') is not None:
            return str(s['fixed_bits'])
        return 'var'
    if t == 'align_to_byte':
        return '0-7'
    return 'var'


def ref_text(r):
    if not r:
        return '?'
    if 'const' in r:
        return str(r['const'])
    if 'field' in r:
        s = f'`{r["field"]}`'
        if r.get('times', 1) != 1:
            s += f' × {r["times"]}'
        if r.get('minus'):
            s += f' − {r["minus"]}'
        return s
    return esc(r.get('text', '?'))


def render_fields(fields, dirkey, structs_dir, link_prefix, notes_for, depth=0, rows=None, case_tables=None):
    if rows is None:
        rows = []
    if case_tables is None:
        case_tables = []
    pad = '&emsp;' * depth + ('↳ ' if depth else '')
    prev_field = {f.get('name'): f for f in fields if f['type'] in ('uint', 'uint8', 'uint16', 'uint64')}
    for f in fields:
        t = f['type']
        if t == 'align_to_byte':
            rows.append(f'| | {pad}*(align to byte)* | | 0-7 | skip to the next byte boundary |')
            continue
        name = esc(f.get('name') or '')
        notes = []
        if t == 'array':
            notes.append(f'count = {ref_text(f["count"])}')
        elif t == 'bytes':
            notes.append(f'length = {ref_text(f["count"])} bytes')
            if f.get('aligned'):
                notes.append('byte-aligned copy')
            cnt = f.get('count') or {}
            prev = prev_field.get(cnt.get('field'))
            if cnt.get('times') == 2 and prev and prev.get('bits') == 16:
                notes.append('UTF-16 text: 16-bit length, then that many 16-bit units (as NexusForever WriteStringFixed)')
        elif t == 'union':
            notes.append(f'selected by {ref_text(f["discriminant"])}')
        elif t == 'optional':
            w = f['when']
            notes.append(f'present when `{w.get("field")}` {esc(w.get("test") or "")}')
        elif t == 'wstring_z':
            notes.append('NUL-terminated, count includes the NUL' + (f'; max {f["max_chars"]} chars' if f.get('max_chars') else ''))
        if f.get('const') is not None:
            notes.append(f'client always writes {f["const"]}')
        if f.get('bool'):
            notes.append('client writes (value != 0)')
        notes.extend(notes_for(f) if depth == 0 else [])
        rows.append(f'| {esc(f.get("index", ""))} | {pad}{name} | {type_cell(f, dirkey, link_prefix)} | '
                    f'{bits_cell(f, structs_dir)} | {"; ".join(notes)} |')
        if t == 'array':
            render_fields(f['element'], dirkey, structs_dir, link_prefix, notes_for, depth + 1, rows, case_tables)
        elif t == 'optional':
            render_fields(f['then'], dirkey, structs_dir, link_prefix, notes_for, depth + 1, rows, case_tables)
            if f['else']:
                rows.append(f'| | {"&emsp;" * (depth + 1)}*otherwise:* | | | |')
                render_fields(f['else'], dirkey, structs_dir, link_prefix, notes_for, depth + 1, rows, case_tables)
        elif t == 'union':
            struct_cases = {k: v for k, v in f['cases'].items() if isinstance(v, dict)}
            inline_cases = {k: v for k, v in f['cases'].items() if isinstance(v, list)}
            if struct_cases:
                case_tables.append((f, struct_cases))
            for cv, body in inline_cases.items():
                rows.append(f'| | {"&emsp;" * (depth + 1)}*case {esc(cv)}:* | | | {"(nothing)" if not body else ""} |')
                render_fields(body, dirkey, structs_dir, link_prefix, notes_for, depth + 2, rows, case_tables)
    return rows, case_tables


def field_table(fields, dirkey, structs_dir, link_prefix, notes_for=lambda f: []):
    rows, case_tables = render_fields(fields, dirkey, structs_dir, link_prefix, notes_for)
    out = ['| # | Name | Type | Bits | Notes |', '|---|---|---|---|---|'] + rows
    if not fields:
        out = ['*No payload: the message is just its opcode.*']
    for f, cases in case_tables:
        out.append('')
        out.append(f'Cases of `{esc(f.get("name"))}` (selected by {ref_text(f["discriminant"])}):')
        out.append('')
        groups = collections.OrderedDict()
        for cv, c in cases.items():
            groups.setdefault(c['struct'], []).append(cv)
        models = f.get('nf_case_models') or {}
        if models:
            out.append('| Value(s) | Structure | Bits | NexusForever model(s) |')
            out.append('|---|---|---|---|')
        else:
            out.append('| Value(s) | Structure | Bits |')
            out.append('|---|---|---|')
        for sname, vals in groups.items():
            s = structs_dir.get(sname)
            bits = s['fixed_bits'] if s and s.get('fixed_bits') is not None else 'var'
            if s is not None and not s['fields']:
                link = '*(empty)*'
                bits = 0
            else:
                link = f'[{esc(sname)}]({link_prefix}structs.md#{struct_anchor(dirkey, sname)})'
            if models:
                ms = [f'{models[v]} ({v})' if len(vals) > 1 else models[v] for v in vals if v in models]
                out.append(f'| {", ".join(vals)} | {link} | {bits} | {esc(", ".join(ms))} |')
            else:
                out.append(f'| {", ".join(vals)} | {link} | {bits} |')
    return out


def pseudo(fields, depth=0):
    lines = []
    ind = '    ' * depth
    for f in fields:
        t = f['type']
        nm = f.get('name') or '?'
        if t in ('uint', 'uint8', 'uint16', 'uint64'):
            lines.append(f'{ind}{nm} = read_bits({f["bits"]})')
        elif t == 'float32':
            lines.append(f'{ind}{nm} = read_float32()')
        elif t in ('wstring', 'string', 'wstring_z'):
            lines.append(f'{ind}{nm} = read_{t}()')
        elif t == 'bytes':
            lines.append(f'{ind}{"align_to_byte(); " if f.get("aligned") else ""}{nm} = read_bytes({ref_plain(f["count"])})')
        elif t == 'align_to_byte':
            lines.append(f'{ind}align_to_byte()')
        elif t == 'struct':
            lines.append(f'{ind}{nm} = read_{f["struct"]}()')
        elif t == 'array':
            lines.append(f'{ind}repeat {ref_plain(f["count"])} times:  # {nm}[]')
            lines.extend(pseudo(f['element'], depth + 1))
        elif t == 'union':
            lines.append(f'{ind}switch {ref_plain(f["discriminant"])}:  # {nm}')
            groups = collections.OrderedDict()
            for cv, c in f['cases'].items():
                key = json.dumps(c, sort_keys=True)
                groups.setdefault(key, (c, []))[1].append(cv)
            for _, (c, vals) in groups.items():
                lab = ', '.join(vals) if len(vals) < 8 else f'{vals[0]}..{vals[-1]} ({len(vals)} values)'
                if isinstance(c, dict):
                    lines.append(f'{ind}    case {lab}: read_{c["struct"]}()')
                else:
                    lines.append(f'{ind}    case {lab}:' + ('' if c else ' (nothing)'))
                    lines.extend(pseudo(c, depth + 2))
        elif t == 'optional':
            w = f['when']
            lines.append(f'{ind}if {w.get("field")} {w.get("test")}:')
            lines.extend(pseudo(f['then'], depth + 1) or [f'{ind}    pass'])
            if f['else']:
                lines.append(f'{ind}else:')
                lines.extend(pseudo(f['else'], depth + 1))
        else:
            lines.append(f'{ind}# unparsed: {f.get("note")}')
    return lines


def ref_plain(r):
    if not r:
        return '?'
    if 'const' in r:
        return str(r['const'])
    if 'field' in r:
        s = r['field']
        if r.get('times', 1) != 1:
            s += f' * {r["times"]}'
        if r.get('minus'):
            s += f' - {r["minus"]}'
        return s
    return r.get('text', '?')


def is_complex(fields):
    for f in fields:
        if f['type'] in ('array', 'union', 'optional', 'struct', 'bytes', 'align_to_byte'):
            return True
    return False


def count_top(fields):
    return len([f for f in fields if f['type'] != 'align_to_byte'])


# ------------------------------------------------------------------ pages
def message_section(m, data, link_prefix, c):
    out = [f'<a id="{msg_anchor(m)}"></a>', f'### {m["id_hex"]} {esc(m["name"])}', '']
    meta = []
    dirs = ', '.join(DIR_LONG[d] for d in m['directions'])
    meta.append(f'**Direction:** {dirs}')
    confs = {d: m['layouts'][d]['confidence'] for d in m['directions']}
    meta.append('**Confidence:** ' + ', '.join(f'{CONF_LABEL[v]}' + (f' ({DIR_LABEL[d]})' if len(confs) > 1 else '')
                                                 for d, v in confs.items()))
    if m.get('nf_name') is None:
        meta.append('**Name:** none known yet (not named in NexusForever)')
    out.append(' · '.join(meta))
    out.append('')
    for d in m['directions']:
        lay = m['layouts'][d]
        sdir = data['structs'][d]
        if len(m['directions']) > 1:
            out.append(f'**{DIR_LONG[d]}**')
            out.append('')
        if lay.get('manual_note'):
            out.append(f'> {lay["manual_note"]}')
            out.append('')
        if lay['confidence'] == 'unparsed':
            out.append('> The generator could not parse this (de)serializer, so no layout is given here. '
                       'It is not a plain bit-packed field list (see [unknown messages](' + link_prefix +
                       'unknown-messages.md)).')
            out.append('')
            continue
        if lay.get('verify') not in ('verified', 'manual') and lay.get('verify_detail'):
            out.append(f'> Not verified under emulation: {esc(lay["verify_detail"])}')
            out.append('')
        nf = lay.get('nf')
        widths = {}
        for ds in lay.get('nf_discrepancies', []):
            if ds['type'] == 'width' and ds.get('field'):
                widths[ds['field']] = ds
        if nf:
            v = nf['verdict']
            if v == 'structural':
                out.append(f'> NexusForever\'s `{nf["nf_class"]}` is shaped differently from the client\'s layout here '
                           f'(see the [layout notes]({link_prefix}layout-notes.md#{msg_anchor(m)}-{d})); '
                           'names are only taken where fields line up exactly.')
                out.append('')
            elif v == 'nf-unparsed':
                out.append(f'> NexusForever\'s `{nf["nf_class"]}` could only be partly read by the generator; '
                           'names are taken where fields line up exactly.')
                out.append('')

        def notes_for(f, widths=widths):
            ds = widths.get(f.get('name'))
            if not ds:
                return []
            how = 'implicit default' if ds.get('nf_default') else 'explicit'
            return [f'**NF model: {ds["nf_bits"]} bits** ({how})']
        out.extend(field_table(lay['fields'], d, sdir, link_prefix, notes_for))
        out.append('')
        extra = []
        if lay.get('fixed_bits') is not None:
            extra.append(f'Fixed size: {lay["fixed_bits"]} bits ({(lay["fixed_bits"] + 7) // 8} bytes after padding).')
        if lay['confidence'] == 'oracle-verified' and lay.get('oracle_test'):
            extra.append(f'Bezgelor\'s encoder is accepted by the client parser (`{lay["oracle_test"]}`).')
        if extra:
            out.append(' '.join(extra))
            out.append('')
        if is_complex(lay['fields']) and lay['fields']:
            out.append('<details><summary>Structure (pseudocode)</summary>')
            out.append('')
            out.append('```')
            out.extend(pseudo(lay['fields']))
            out.append('```')
            out.append('')
            out.append('</details>')
            out.append('')
    return out


def render_all(data, c, jn, outdir):
    import gen_docs as G
    msgs = [m for m in data['messages'] if not m.get('nf_only')]
    nf_only = [m for m in data['messages'] if m.get('nf_only')]
    for m in msgs:
        for d, lay in m['layouts'].items():
            if lay['confidence'] == 'oracle-verified':
                lay['oracle_test'] = 'apps/bezgelor_protocol/test/client_oracle/' + c.oracle.get(G.norm(m['nf_name']), '')
    os.makedirs(os.path.join(outdir, 'families'), exist_ok=True)
    for old in os.listdir(os.path.join(outdir, 'families')):
        if old.endswith('.md'):
            os.remove(os.path.join(outdir, 'families', old))
    fams = collections.defaultdict(list)
    for m in msgs:
        fams[m['family']].append(m)
    order = [f for f in G.FAMILY_ORDER if f in fams] + sorted(f for f in fams if f not in G.FAMILY_ORDER)
    # ---------------- family pages
    for fam in order:
        ms = sorted(fams[fam], key=lambda x: x['id'])
        lines = [f'# {fam}', '',
                 f'[Index](../index.md) · [README](../README.md) · [Structures](../structs.md) · '
                 f'[Layout notes](../layout-notes.md)', '',
                 f'{len(ms)} messages. Field tables list fields in wire order; see the '
                 f'[README](../README.md#reading-the-tables) for notation.', '',
                 '| ID | Name | Dir | Items | Confidence |', '|---|---|---|---|---|']
        for m in ms:
            lines.append(index_row(m, 'families/', here_family=True))
        lines.append('')
        for m in ms:
            lines.extend(message_section(m, data, '../', c))
        with open(os.path.join(outdir, 'families', slug(fam) + '.md'), 'w') as fh:
            fh.write('\n'.join(lines) + '\n')
    # ---------------- index
    render_index(data, msgs, nf_only, order, fams, outdir)
    # ---------------- structs
    render_structs(data, outdir)
    # ---------------- layout notes (formerly discrepancies.md)
    render_layout_notes(data, msgs, c, jn, outdir)
    # ---------------- unknown messages
    render_unknown(data, msgs, c, outdir)
    # ---------------- machine-readable
    with open(os.path.join(outdir, 'messages.json'), 'w') as fh:
        json.dump(machine(data), fh, indent=1)
    # ---------------- README
    render_readme(data, msgs, nf_only, order, fams, c, outdir)


def index_row(m, prefix, here_family=False):
    fam_link = f'#{msg_anchor(m)}' if here_family else f'{prefix}{slug(m["family"])}.md#{msg_anchor(m)}'
    dirs = ' '.join(DIR_LABEL[d] for d in m['directions'])
    items = ' / '.join(str(count_top(m['layouts'][d]['fields'])) for d in m['directions'])
    confs = sorted({m['layouts'][d]['confidence'] for d in m['directions']}, key=lambda x: CONF_RANK[x])
    return f'| {m["id_hex"]} | [{esc(m["name"])}]({fam_link}) | {dirs} | {items} | {", ".join(CONF_LABEL[x] for x in confs)} |'


def render_index(data, msgs, nf_only, order, fams, outdir):
    lines = ['# Message index', '',
             '[README](README.md) · [Structures](structs.md) · [Layout notes](layout-notes.md) · '
             '[Unknown messages](unknown-messages.md) · [messages.json](messages.json)', '',
             f'All {len(msgs)} messages the client registers, grouped by feature family. *Items* is the number '
             'of top-level items in the layout (per direction for messages registered in both directions). '
             'Unnamed messages are listed as `Unknown_0xNNNN` under *Unidentified*.', '']
    lines.append('| Family | Messages |')
    lines.append('|---|---|')
    for fam in order:
        lines.append(f'| [{fam}](#{slug(fam)}) | {len(fams[fam])} |')
    lines.append('')
    for fam in order:
        lines.append(f'<a id="{slug(fam)}"></a>')
        lines.append(f'## {fam}')
        lines.append('')
        lines.append(f'Details: [families/{slug(fam)}.md](families/{slug(fam)}.md)')
        lines.append('')
        lines.append('| ID | Name | Dir | Items | Confidence |')
        lines.append('|---|---|---|---|---|')
        for m in sorted(fams[fam], key=lambda x: x['id']):
            lines.append(index_row(m, 'families/'))
        lines.append('')
    if nf_only:
        lines.append('## NexusForever-only opcodes')
        lines.append('')
        lines.append('Opcodes defined by NexusForever that this client build does not register. No client '
                     'layout exists for them, so there is nothing here to compare NexusForever\'s model with.')
        lines.append('')
        lines.append('| ID | Name | NexusForever model |')
        lines.append('|---|---|---|')
        for m in nf_only:
            lines.append(f'| {m["id_hex"]} | {m["name"]} | {esc(m.get("nf_file") or "none")} |')
        lines.append('')
    with open(os.path.join(outdir, 'index.md'), 'w') as fh:
        fh.write('\n'.join(lines) + '\n')


def render_structs(data, outdir):
    lines = ['# Shared structures', '',
             '[README](README.md) · [Index](index.md)', '',
             'Nested structures used by more than one field or message. A structure is named after the '
             'NexusForever class whose fields line up with it exactly; otherwise it is called '
             '`Struct_<address>` after the client function that (de)serializes it (the address is only an '
             'identifier for cross-referencing builds). Server→client and client→server structures are listed '
             'separately because the client has separate reader and writer code for them.', '']
    for d, title in (('s2c', 'Server → client structures'), ('c2s', 'Client → server structures')):
        lines.append(f'## {title}')
        lines.append('')
        sdir = data['structs'][d]
        for nm in sorted(sdir, key=lambda x: (x.startswith('Struct_'), x.lower())):
            s = sdir[nm]
            lines.append(f'<a id="{struct_anchor(d, nm)}"></a>')
            lines.append(f'### {esc(nm)} ({DIR_LABEL[d]})')
            lines.append('')
            meta = []
            if s.get('fixed_bits') is not None:
                meta.append(f'Fixed size: {s["fixed_bits"]} bits.')
            if s.get('names_from'):
                meta.append(f'Names from {esc(s["names_from"])}.')
            if s.get('nf_aliases'):
                meta.append('Matches NexusForever models: ' + ', '.join(f'`{a}`' for a in s['nf_aliases']) + '.')
            if s.get('used_by'):
                ub = s['used_by']
                meta.append('Used by: ' + ', '.join(ub[:12]) + (f' and {len(ub) - 12} more' if len(ub) > 12 else '') + '.')
            if s.get('parse') != 'full':
                meta.append(f'Parse status: {s.get("parse")} ({esc("; ".join(s.get("issues", [])))}).')
            if meta:
                lines.append(' '.join(meta))
                lines.append('')
            lines.extend(field_table(s['fields'], d, sdir, ''))
            lines.append('')
    with open(os.path.join(outdir, 'structs.md'), 'w') as fh:
        fh.write('\n'.join(lines) + '\n')


def render_layout_notes(data, msgs, c, jn, outdir):
    width_rows, structural, unparsed = [], [], []
    for m in msgs:
        for d, lay in m['layouts'].items():
            nf = lay.get('nf')
            if not nf:
                continue
            fam_link = f'families/{slug(m["family"])}.md#{msg_anchor(m)}'
            if nf['verdict'] == 'width-only':
                for ds in lay['nf_discrepancies']:
                    where = ds.get('field') or (ds.get('struct', '') + '.' + (ds.get('name') or ''))
                    loc = ds['where'].split(' > ', 1)[1].replace(' > ', ' › ') if ' > ' in ds['where'] else ''
                    width_rows.append((m, d, fam_link, ds, loc))
            elif nf['verdict'] == 'structural':
                structural.append((m, d, fam_link, lay))
            elif nf['verdict'] == 'nf-unparsed':
                unparsed.append((m, d, fam_link, lay))
    n_width = sum(1 for r in width_rows if r[3]['type'] == 'width')
    n_order = sum(1 for r in width_rows if r[3]['type'] == 'order')
    n_default = sum(1 for r in width_rows if r[3]['type'] == 'width' and r[3].get('nf_default'))
    lines = ['# Layout notes: where the client\'s layouts differ from NexusForever\'s current models', '',
             '[README](README.md) · [Index](index.md)', '',
             'This reference stands on the work of the [NexusForever](https://github.com/NexusForever/NexusForever) '
             'project. Their message models, names and semantics are what made it possible to map the protocol, '
             'and nearly every layout in these pages lines up with theirs exactly. These notes record the places '
             'where the retail client\'s own (de)serializer reads or writes something different from NexusForever\'s '
             'current model of the same message (field order and declared widths). They are offered back in case '
             'they are useful: to NexusForever\'s maintainers, and to anyone else working from those models.', '',
             'The client side of each comparison is the one we could check mechanically: its layouts are verified by '
             'replaying them through the client\'s own code under emulation. That is a statement about our method, '
             'not about the models: NexusForever\'s authors worked without access to such a tool, and got remarkably '
             'far. A difference can also come from a '
             'different client build, from a construct the generator does not follow, or from something we have '
             'misread, so please treat each entry as a pointer to check against a capture or the client, not as '
             'a verdict.', '',
             'How this list is produced: the client layout and the NexusForever `Write`/`Read` method are '
             'both flattened to a wire sequence and aligned automatically. Where the two sequences have the '
             'same shape and only widths differ, the difference is certain and listed in the first table. '
             'Where the shapes differ (fields missing, extra or of a different kind), the alignment is a '
             'heuristic, so those messages are listed with both sequences side by side for a human to read.', '',
             '"Implicit default" means NexusForever\'s model passes no width, so its default applies: 8/16/32/64 '
             'for byte/ushort/uint/ulong, and **64 bits for any enum** (`Write<T>(T value, uint bits = 64)` / '
             '`ReadEnum<T>(uint bits = 64)`). That default accounts for '
             f'{n_default} of the {n_width} width differences below.', '',
             f'Summary: {n_width} width differences and '
             f'{n_order} order differences in messages that otherwise line up; '
             f'{len(structural)} message directions whose structure differs; {len(unparsed)} where the '
             'NexusForever model could not be fully read by the generator (no comparison is made for those).', '']
    lines += ['## Contributing back', '',
              'These findings are offered to the NexusForever community. Anyone is welcome to take them '
              'upstream: each entry names the message, the field and both widths (or both wire sequences), and '
              'the [family pages](README.md#families) give the client\'s full layout. We have not opened any '
              'issues or pull requests ourselves.', '']
    lines += ['## Width differences', '',
              '| Message | Dir | Field | Client bits | NF bits | NF width source |', '|---|---|---|---|---|---|']
    order_rows = [r for r in width_rows if r[3]['type'] == 'order']
    width_rows = [r for r in width_rows if r[3]['type'] == 'width']
    for m, d, link, ds, loc in sorted(width_rows, key=lambda x: x[0]['id']):
        fld = ds.get('name') or '?'
        if loc:
            fld = f'{loc} › {fld}'
        lines.append(f'| [{m["id_hex"]} {esc(m["name"])}]({link}) | {DIR_LABEL[d]} | {esc(fld)} | '
                     f'{ds["client_bits"]} | {ds["nf_bits"]} | '
                     f'{"implicit default" if ds.get("nf_default") else "explicit"}'
                     f'{(" (" + esc(ds["nftype"]) + ")") if ds.get("nftype") else ""} |')
    lines.append('')
    if order_rows:
        lines += ['## Order differences', '',
                  'Adjacent fields that NexusForever\'s model reads or writes in the opposite order from the client '
                  '(the widths only line up when swapped).', '',
                  '| Message | Dir | Client order | NF order |', '|---|---|---|---|']
        for m, d, link, ds, loc in sorted(order_rows, key=lambda x: x[0]['id']):
            lines.append(f'| [{m["id_hex"]} {esc(m["name"])}]({link}) | {DIR_LABEL[d]} | '
                         f'{esc(ds["first"])} ({ds["first_bits"]}), then {esc(ds["second"])} ({ds["second_bits"]}) | '
                         f'{esc(ds["second"])} ({ds["second_bits"]}), then {esc(ds["first"])} ({ds["first_bits"]}) |')
        lines.append('')
    lines += ['## Structural differences', '',
              'Wire sequences in compact form: numbers are field widths in bits, `[..]*` is a counted array, '
              '`if(..)` an optional block, `union(n cases)` a selector-dependent block. NexusForever fields are '
              'prefixed with their property name.', '']
    for m, d, link, lay in sorted(structural, key=lambda x: x[0]['id']):
        nf = lay['nf']
        lines.append(f'<a id="{msg_anchor(m)}-{d}"></a>')
        lines.append(f'### {m["id_hex"]} {esc(m["name"])} ({DIR_LABEL[d]})')
        lines.append('')
        lines.append(f'Client layout: [{m["family"]}]({link}) · NexusForever: `{esc(nf["nf_file"])}`')
        lines.append('')
        kinds = collections.Counter(x['type'] for x in lay['nf_discrepancies'])
        label = {'missing_in_nf': 'client items without an NF counterpart', 'extra_in_nf': 'NF items without a client counterpart',
                 'width': 'width differences', 'kind': 'kind differences', 'order': 'order swaps'}
        lines.append('Differences found by the alignment: ' + ', '.join(
            f'{v} {label.get(k, k)}' for k, v in kinds.items()) + '.')
        lines.append('')
        lines.append('```')
        lines.append('client: ' + nf['client_seq'])
        lines.append('NF:     ' + nf['nf_seq'])
        lines.append('```')
        lines.append('')
        det = []
        for ds in lay['nf_discrepancies'][:12]:
            loc = ds['where'].split(' > ', 1)[1].replace(' > ', ' › ') if ' > ' in ds['where'] else 'top level'
            if ds['type'] == 'width':
                det.append(f'- {loc}: `{ds.get("name")}` client {ds["client_bits"]} bits, NF {ds["nf_bits"]}')
            elif ds['type'] == 'missing_in_nf':
                art = 'an' if ds['client'][:1] in 'aeiou8' else 'a'
                det.append(f'- {loc}: client has {art} {ds["client"]} with no NF counterpart')
            elif ds['type'] == 'extra_in_nf':
                det.append(f'- {loc}: NF has `{esc(ds["nf"])}` with no client counterpart')
            else:
                det.append(f'- {loc}: client {ds.get("client")} vs NF `{esc(ds.get("nf"))}`')
        if len(lay['nf_discrepancies']) > 12:
            det.append(f'- ... {len(lay["nf_discrepancies"]) - 12} more')
        lines.extend(det)
        lines.append('')
    lines += ['## NexusForever models the generator could not fully read', '',
              'These NexusForever models use constructs the generator does not interpret (custom writers, '
              'interface dispatch it could not resolve, computed values). No comparison is made; compare by hand '
              'against the client layout.', '']
    for m, d, link, lay in sorted(unparsed, key=lambda x: x[0]['id']):
        lines.append(f'- [{m["id_hex"]} {esc(m["name"])}]({link}) ({DIR_LABEL[d]}), `{esc(lay["nf"]["nf_file"])}`')
    lines.append('')
    noclass = [m for m in msgs if m['nf_name'] and not any(lay.get('nf') for lay in m['layouts'].values())]
    lines += ['## Named by NexusForever, with no model to compare', '',
              'NexusForever names these opcodes, but there is no message class (or none with a matching '
              'Read/Write) to compare against. The client layouts are in the family pages.', '']
    for m in sorted(noclass, key=lambda x: x['id']):
        lines.append(f'- [{m["id_hex"]} {esc(m["name"])}](families/{slug(m["family"])}.md#{msg_anchor(m)})')
    lines.append('')
    with open(os.path.join(outdir, 'layout-notes.md'), 'w') as fh:
        fh.write('\n'.join(lines) + '\n')
    # This page used to be called discrepancies.md. Keep the old address working.
    with open(os.path.join(outdir, 'discrepancies.md'), 'w') as fh:
        fh.write('# Moved: layout notes\n\n'
                 'This page is now [layout-notes.md](layout-notes.md): where the client\'s layouts differ from '
                 'NexusForever\'s current models, offered back in case they are useful. Per-message anchors such as '
                 '`#0x0092-s2c` are unchanged there.\n')


def render_unknown(data, msgs, c, outdir):
    unk = sorted([m for m in msgs if not m['nf_name']], key=lambda x: x['id'])
    lines = ['# Unnamed messages', '',
             '[README](README.md) · [Index](index.md)', '',
             f'{len(unk)} message ids are registered by the client but are not yet named in NexusForever. Their '
             'layouts below come from the client exactly like the named ones (same confidence rules). The '
             'hints are circumstantial: neighbouring named ids (WildStar ids are loosely grouped by feature), '
             'named messages that share the very same client (de)serializer (so they have an identical wire '
             'layout, which says nothing about meaning), whether the client\'s game-message dispatcher handles '
             'the id, and printable strings referenced by the dispatcher case or the functions it calls '
             'directly (often UI event names).', '']
    for m in unk:
        h = c.hints.get(m['id_hex'], {})
        lines.append(f'<a id="{msg_anchor(m)}"></a>')
        lines.append(f'## {m["id_hex"]} {m["name"]}')
        lines.append('')
        dirs = ', '.join(DIR_LONG[d] for d in m['directions'])
        info = [f'**Direction:** {dirs}']
        confs = sorted({m['layouts'][d]['confidence'] for d in m['directions']}, key=lambda x: CONF_RANK[x])
        info.append('**Confidence:** ' + ', '.join(CONF_LABEL[x] for x in confs))
        lines.append(' · '.join(info))
        lines.append('')
        hl = []
        if h.get('prev_named') or h.get('next_named'):
            p, n = h.get('prev_named'), h.get('next_named')
            hl.append('- Neighbours: ' + ' … '.join(x for x in [
                f'{p["id"]} {p["name"]}' if p else None, f'{n["id"]} {n["name"]}' if n else None] if x))
        if h.get('same_parser_as'):
            sp = h['same_parser_as']
            hl.append('- Same client (de)serializer as: ' + ', '.join(sp[:6]) + (f' and {len(sp) - 6} more' if len(sp) > 6 else ''))
        if 's2c' in m['directions']:
            hl.append('- Dispatched by the client\'s game-message handler: ' + ('yes' if h.get('dispatched') else 'no (registered but not handled in the main dispatcher)'))
        if h.get('strings'):
            hl.append('- Strings near the handler: ' + ', '.join(f'`{esc(s)}`' for s in h['strings']))
        hl.append(f'- Family page: [{m["family"]}](families/{slug(m["family"])}.md#{msg_anchor(m)})')
        lines.extend(hl)
        lines.append('')
        for d in m['directions']:
            lay = m['layouts'][d]
            if len(m['directions']) > 1:
                lines.append(f'**{DIR_LONG[d]}**')
                lines.append('')
            if lay['confidence'] == 'unparsed':
                lines.append('> Not parsed: this id uses a (de)serializer that is not a bit-packed field list '
                             '(registration flag 3; ids above 0xFFFF). The generator does not interpret it, and no '
                             'layout is guessed.')
                lines.append('')
                continue
            if lay.get('manual_note'):
                lines.append(f'> {lay["manual_note"]}')
                lines.append('')
            lines.extend(field_table(lay['fields'], d, data['structs'][d], ''))
            lines.append('')
    with open(os.path.join(outdir, 'unknown-messages.md'), 'w') as fh:
        fh.write('\n'.join(lines) + '\n')


def machine(data):
    """messages.json: drop internal fields, keep everything a code generator needs."""
    out = {
        'schema_version': data['schema_version'],
        'generated': data['generated'],
        'source': data['source'],
        'credits': 'Message names, models and semantics come from the NexusForever project '
                   '(https://github.com/NexusForever/NexusForever); this reference builds on their work.',
        'conventions': {
            'bit_order': 'LSB-first within little-endian bytes; fields are packed back to back with no '
                         'alignment unless an item says aligned/align_to_byte',
            'types': {
                'uint': 'unsigned integer of `bits` bits (for server->client, the client\'s storage type is in `client_type`)',
                'float32': 'IEEE-754 single, 32 bits',
                'wstring': '1-bit flag; length n in 7 bits (flag 0) or 15 bits (flag 1); n UTF-16LE code units of 16 bits',
                'string': 'as wstring but n 8-bit characters',
                'wstring_z': '16-bit count n (characters including the terminating NUL), then n UTF-16LE units',
                'bytes': '`count` raw bytes, each 8 bits, bit-packed; `aligned: true` means the stream first '
                         'skips to a byte boundary',
                'struct': 'nested structure, see `structs`',
                'array': '`count` repetitions of `element`',
                'union': 'one of `cases`, selected by the value of the `discriminant` field',
                'optional': '`then` when the `when` test on a previous field holds, else `else`',
                'align_to_byte': 'skip to the next byte boundary',
            },
            'count': '{"field": name} (value of an earlier field in the same structure or an enclosing one, '
                     'optionally "times": k) or {"const": n}',
        },
        'messages': [],
        'structs': {},
    }

    def clean_fields(fields, dk):
        res = []
        for f in fields:
            g = {k: v for k, v in f.items() if k not in ('index',)}
            t = g.get('type')
            if t in ('uint', 'uint8', 'uint16', 'uint64'):
                if dk == 's2c':   # the reader's destination type is known; the writer's source type is not
                    g['client_type'] = {'uint': 'u32', 'uint8': 'u8', 'uint16': 'u16', 'uint64': 'u64'}[t]
                g['type'] = 'uint'
            if 'element' in g:
                g['element'] = clean_fields(g['element'], dk)
            if 'then' in g:
                g['then'] = clean_fields(g['then'], dk)
                g['else'] = clean_fields(g['else'], dk)
            if 'cases' in g:
                g['cases'] = {k: (v if isinstance(v, dict) else clean_fields(v, dk)) for k, v in g['cases'].items()}
            res.append(g)
        return res
    for m in data['messages']:
        mm = {k: m[k] for k in ('id', 'id_hex', 'name', 'nf_name', 'family') if k in m}
        if m.get('nf_only'):
            mm['nf_only'] = True
            mm['nf_file'] = m.get('nf_file')
            out['messages'].append(mm)
            continue
        mm['client_struct_size'] = m['client_struct_size']
        mm['handled_by_client_dispatch'] = m['handled_by_client_dispatch']
        mm['directions'] = {}
        for d, lay in m['layouts'].items():
            e = {'confidence': lay['confidence'], 'fields': clean_fields(lay['fields'], d)}
            if lay.get('fixed_bits') is not None:
                e['fixed_bits'] = lay['fixed_bits']
            if lay.get('manual_note'):
                e['note'] = lay['manual_note']
            if lay.get('nf'):
                e['nexusforever'] = {'class': lay['nf']['nf_class'], 'file': lay['nf']['nf_file'],
                                     'comparison': lay['nf']['verdict'],
                                     'differences': [{k: v for k, v in x.items() if k != 'index'}
                                                       for x in lay['nf_discrepancies']]}
            mm['directions'][d] = e
        out['messages'].append(mm)
    for d in ('s2c', 'c2s'):
        out['structs'][d] = {nm: {'fields': clean_fields(s['fields'], d), 'fixed_bits': s.get('fixed_bits'),
                                  'used_by': s.get('used_by', [])}
                             for nm, s in data['structs'][d].items()}
    return out


def render_readme(data, msgs, nf_only, order, fams, c, outdir):
    # coverage stats
    lay = c.lay
    role_stats = collections.Counter()
    for m in lay['messages']:
        for role, e in m['roles'].items():
            role_stats[(role, e.get('parse'), e.get('verify'))] += 1
    fn_status = {}
    for m in lay['messages']:
        for role, e in m['roles'].items():
            fn_status[(role, e['fn'])] = e.get('parse')
    for role, ss in lay['structs'].items():
        for nm, s in ss.items():
            fn_status[(role, s.get('fn'))] = s.get('status')
    fst = collections.Counter(fn_status.values())
    conf = collections.Counter()
    for m in msgs:
        for d, l in m['layouts'].items():
            conf[l['confidence']] += 1
    n_dirs = sum(len(m['directions']) for m in msgs)
    named = sum(1 for m in msgs if m['nf_name'])
    verdicts = collections.Counter()
    for m in msgs:
        for d, l in m['layouts'].items():
            if l.get('nf'):
                verdicts[l['nf']['verdict']] += 1
    runs = sum((l.get('emulation_runs') or 0) for m in msgs for l in m['layouts'].values())
    # highlights
    widths, structs, orders = [], [], []
    for m in msgs:
        for d, l in m['layouts'].items():
            nf = l.get('nf')
            if not nf:
                continue
            if nf['verdict'] == 'width-only':
                for ds in l['nf_discrepancies']:
                    if ds['type'] == 'width':
                        widths.append((m, d, ds))
                    elif ds['type'] == 'order':
                        orders.append((m, d, ds))
            elif nf['verdict'] == 'structural':
                structs.append((m, d, l))
    curated = ['ServerResurrectionState', 'ServerGroupActionResult', 'ServerPathUnlockResult']
    widths.sort(key=lambda x: (x[0]['name'] not in curated, x[2].get('nf_default', False), x[0]['id']))
    hl = []
    for m, d, ds in widths[:14]:
        loc = ds['where'].split(' > ', 1)[1].replace(' > ', ' › ') + ' › ' if ' > ' in ds['where'] else ''
        how = 'implicit default' if ds.get('nf_default') else 'explicit width'
        verbs = ('reads', 'writes') if d == 's2c' else ('writes', 'reads')
        hl.append(f'- [{m["name"]}](families/{slug(m["family"])}.md#{msg_anchor(m)}) ({DIR_LABEL[d]}): '
                  f'the client {verbs[0]} `{loc}{ds.get("name")}` as {ds["client_bits"]} bits; '
                  f'NexusForever\'s model {verbs[1]} {ds["nf_bits"]} ({how}).')
    if len(widths) > 14:
        hl.append(f'- ... and {len(widths) - 14} more width differences.')
    for m, d, ds in orders:
        hl.append(f'- [{m["name"]}](families/{slug(m["family"])}.md#{msg_anchor(m)}) ({DIR_LABEL[d]}): the client '
                  f'sends `{ds["first"]}` ({ds["first_bits"]} bits) before `{ds["second"]}` ({ds["second_bits"]} bits); '
                  f'NexusForever\'s model has them the other way round.')
    if structs:
        top = sorted(structs, key=lambda x: x[0]['id'])
        names = ', '.join(f'[{m["name"]}](layout-notes.md#{msg_anchor(m)}-{d})' for m, d, l in top[:10])
        hl.append(f'- {len(structs)} message directions are shaped differently, for example {names}.')
    xc = getattr(c, 'crosscheck', None) or {}
    vals_x = {'X_AGREE': xc.get('flat_agree', 'n/a'), 'X_CHECKED': xc.get('flat_checked', 'n/a')}
    tmpl = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'README.template.md')).read()
    for k, v in vals_x.items():
        tmpl = tmpl.replace('{{' + k + '}}', str(v))
    tmpl = tmpl.replace('{{NF_HIGHLIGHTS}}', '\n'.join(hl) if hl else '(none found)')
    fam_list = '\n'.join(f'| [{f}](families/{slug(f)}.md) | {len(fams[f])} |' for f in order)
    vals = {
        'N_MSGS': len(msgs), 'N_NAMED': named, 'N_UNNAMED': len(msgs) - named, 'N_DIRS': n_dirs,
        'N_S2C': sum(1 for m in msgs if 's2c' in m['directions']),
        'N_C2S': sum(1 for m in msgs if 'c2s' in m['directions']),
        'N_BOTH': sum(1 for m in msgs if len(m['directions']) == 2),
        'C_ORACLE': conf['oracle-verified'], 'C_EMU': conf['emulator-verified'], 'C_MANUAL': conf['manual'],
        'C_DERIVED': conf['decompile-derived'], 'C_UNPARSED': conf['unparsed'], 'N_NFONLY': len(nf_only),
        'F_TOTAL': len(fn_status), 'F_FULL': fst['full'], 'F_PARTIAL': fst['partial'], 'F_FAILED': fst['failed'],
        'F_MANUAL': fst['manual'], 'RUNS': runs,
        'V_MATCH': verdicts['match'], 'V_WIDTH': verdicts['width-only'], 'V_STRUCT': verdicts['structural'],
        'V_UNPARSED': verdicts['nf-unparsed'], 'V_TOTAL': sum(verdicts.values()),
        'FAMILY_TABLE': fam_list, 'DATE': data['generated'],
        'N_STRUCTS_S2C': len(data['structs']['s2c']), 'N_STRUCTS_C2S': len(data['structs']['c2s']),
    }
    for k, v in vals.items():
        tmpl = tmpl.replace('{{' + k + '}}', str(v))
    with open(os.path.join(outdir, 'README.md'), 'w') as fh:
        fh.write(tmpl)
