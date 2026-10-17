#!/usr/bin/env python3
"""Stage 2: extract every message layout from the decompiled tree and verify it under emulation.

Writes <build>/layouts.json: {"messages": [...], "structs": {...}}  (derived layouts only).

Configuration (environment variables; defaults match the original workstation):
  WS_RE_DIR       reverse-engineering workspace with message_table.csv  ($XDG_DATA_HOME/bezgelor/re/ghidra)
  WS_CLIENT_EXE   retail WildStar64.exe (for emulation)  ($XDG_DATA_HOME/bezgelor/client/Client64/WildStar64.exe)
  WS_PROTO_BUILD  build directory holding tree/ from decomp_tree.sh  (<this dir>/build)
Usage: build_layouts.py [--only 0x0262,0x07f4] [--no-verify]
"""
import argparse
import csv
import json
import os
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')  # external inputs live here by default
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

from extract import Extractor  # noqa: E402
from layout import Builder  # noqa: E402
import verify  # noqa: E402

RE_DIR = os.path.expanduser(os.environ.get('WS_RE_DIR') or os.path.join(DATA_HOME, 're', 'ghidra'))
EXE = os.path.expanduser(os.environ.get('WS_CLIENT_EXE') or os.path.join(DATA_HOME, 'client', 'Client64', 'WildStar64.exe'))
BUILD = os.path.expanduser(os.environ.get('WS_PROTO_BUILD', os.path.join(HERE, 'build')))

# Messages whose (de)serializer is not a plain field list; documented by hand from the
# decompiled code (see notes) instead of the generic extractor.
_ALIGNED_BLOB = [
    {'kind': 'align', 'index': 'a'},
    {'kind': 'field', 'type': 'uint', 'bits': 32, 'aligned': True, 'index': '0', 'name_hint': 'Length'},
    {'kind': 'bytes', 'aligned': True, 'count': {'field': '0', 'minus': 4}, 'index': '1', 'name_hint': 'Data'},
]
# Keyed by (role, function address): (de)serializers that are not plain field lists, documented
# by hand from the decompiled code instead of the generic extractor.
MANUAL = {
    ('unpack', 0x140079f70): {
        'note': 'Encrypted/opaque wrapper. Byte-aligned: the reader skips to the next byte boundary, '
                'peeks a byte-aligned u32 length L without consuming it, then copies L raw bytes '
                '(the 4 length bytes included) as the inner buffer. So on the wire: u32 Length '
                '(= payload + 4), then Length - 4 payload bytes. If L == 0 the 4 bytes are skipped. '
                'Same shape as the client-side ClientEncrypted/ClientPacked wrappers.',
        'items': _ALIGNED_BLOB},
    ('pack', 0x140079f30): {
        'note': 'Encrypted/packed wrapper. Byte-aligned: the writer pads to the next byte boundary and '
                'copies the inner buffer verbatim. The buffer starts with its own u32 length, which '
                'counts the 4 length bytes, so the payload is Length - 4 bytes. An absent buffer is '
                'sent as a u32 0.',
        'items': _ALIGNED_BLOB},
    ('pack', 0x14007e1c0): {
        'note': 'A 5-bit value, then the same byte-aligned self-length-prefixed blob as ClientPacked. '
                '(NexusForever: Unknown0, the client sends 11 or 19 depending on the caller.)',
        'items': [{'kind': 'field', 'type': 'uint', 'bits': 5, 'index': 'u', 'name_hint': 'Unknown0'}] + _ALIGNED_BLOB},
}


def load_table():
    rows = list(csv.DictReader(open(os.path.join(RE_DIR, 'message_table.csv'))))
    for r in rows:
        r['idn'] = int(r['id'])
    return rows


def unpack_runner(emu, structs, top, fn, size):
    def run(choices, pattern):
        pl = verify.Planner(structs, choices, pattern)
        plan = []
        try:
            pl.plan(top, plan)
        except verify.PlanError as e:
            return 'PLAN: ' + str(e), None
        except (KeyError, RecursionError) as e:
            return f'PLAN: {type(e).__name__} {e}', None
        if len(plan) > 20000:
            return 'PLAN: plan too large', None
        err, buf = emu.run_unpack(fn, plan, size)
        if not err and pattern:
            for off, ty, v, sname, idx in getattr(pl, 'placed', []):
                n = verify.STORE_SIZE[ty]
                if off + n > len(buf):
                    continue
                got = int.from_bytes(buf[off:off + n], 'little')
                if got != v:
                    err = f'offset check: {sname} field {idx} at +{off} decoded {got:#x}, expected {v:#x}'
                    break
        return err, pl
    return run


def pack_runner(emu, structs, top, fn):
    def run(choices, pattern):
        pl = verify.PackPlanner(structs, choices, pattern)
        holder = {}

        def builder(em, src):
            exp = []
            try:
                pl.build(em, top, src, exp)
            except verify.PlanError as e:
                holder['plan_error'] = str(e)
            except (KeyError, RecursionError) as e:
                holder['plan_error'] = f'{type(e).__name__} {e}'
            return exp
        err, expected, writes = emu.run_pack(fn, builder)
        if 'plan_error' in holder:
            return 'PLAN: ' + holder['plan_error'], None
        if not err:
            err = verify.compare_pack(expected, writes)
        return err, pl
    return run


def fmt_choice(ch):
    return ', '.join(f'{s}#{i}={v}' for (s, i), v in ch.items())


def summarise(results):
    errs = [e + (f' [variant {fmt_choice(ch)}{" pattern" if pat else ""}]' if (ch or pat) else '')
            for ch, pat, e in results if e and not e.startswith('NOTE')]
    plan_errs = [e for e in errs if e.startswith('PLAN')]
    if plan_errs and len(plan_errs) == len(errs):
        return 'unverifiable', plan_errs[0]
    real = [e for e in errs if not e.startswith('PLAN')]
    if real:
        return 'mismatch', real[0]
    if plan_errs:
        return 'partial', plan_errs[0]
    return 'verified', None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--only', default='')
    ap.add_argument('--no-verify', action='store_true')
    ap.add_argument('--out', default=os.path.join(BUILD, 'layouts.json'))
    args = ap.parse_args()
    tree = os.path.join(BUILD, 'tree')
    ex = Extractor(os.path.join(tree, 'fn'), os.path.join(tree, 'tables.tsv'))
    rows = load_table()
    only = {int(x, 16) for x in args.only.split(',') if x}
    emu = None if args.no_verify else verify.Emu(EXE)
    all_structs = {}
    messages = []
    t0 = time.time()
    for r in rows:
        if only and r['idn'] not in only:
            continue
        msg = {'id': r['idn'], 'id_hex': r['id_hex'], 'nf_name': r['nf_name'] or None,
               'direction': r['direction'], 'struct_size': int(r['struct_size'] or 0),
               'flag': int(r['flag'] or 0), 'roles': {}}
        for role, col in (('unpack', 'unpack_fn'), ('pack', 'pack_fn')):
            if not r[col]:
                continue
            fn = int(r[col], 16)
            entry = {'fn': r[col]}
            if (role, fn) in MANUAL:
                man = MANUAL[(role, fn)]
                entry.update({'items': man['items'], 'manual': man['note'],
                              'parse': 'manual', 'verify': 'manual', 'structs': []})
                msg['roles'][role] = entry
                continue
            b = Builder(ex, role)
            top = b.build_struct(fn)
            s = b.structs[top]
            # parse status of the whole tree
            stats = [b.structs[n]['status'] for n in b.structs if b.structs[n]]
            parse = 'failed' if 'failed' in stats else ('partial' if 'partial' in stats else 'full')
            issues = sorted({i for n in b.structs if b.structs[n] for i in b.structs[n]['issues']})
            entry.update({'items': s['items'], 'parse': parse, 'issues': issues,
                          'structs': [n for n in b.order if n != top], 'top': top})
            for n in b.order:
                if n != top:
                    all_structs[(role, n)] = b.structs[n]
            if emu is not None and parse != 'failed':
                structs = b.structs
                if role == 'unpack':
                    runner = unpack_runner(emu, structs, top, fn, msg['struct_size'])
                else:
                    runner = pack_runner(emu, structs, top, fn)
                res = verify.explore(runner)
                status, detail = summarise(res)
                entry['verify'] = status
                entry['verify_detail'] = detail
                entry['verify_runs'] = len(res)
            else:
                entry['verify'] = 'not-run' if emu is None else 'unverifiable'
            msg['roles'][role] = entry
        messages.append(msg)
    out_structs = {}
    for (role, n), s in all_structs.items():
        out_structs.setdefault(role, {})[n] = s
    json.dump({'messages': messages, 'structs': out_structs}, open(args.out, 'w'), indent=1, default=str)
    from collections import Counter
    c = Counter()
    for m in messages:
        for role, e in m['roles'].items():
            c[(role, e['parse'], e.get('verify'))] += 1
    for k, v in sorted(c.items(), key=str):
        print(k, v)
    print(f'{len(messages)} messages in {time.time() - t0:.1f}s -> {args.out}')


if __name__ == '__main__':
    main()
