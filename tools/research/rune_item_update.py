#!/usr/bin/env python3
"""What the client does with a ServerItemRuneUpdate (0x056D) payload (docs/research/2026-12-01-item-rune-update.md).

Runs the client's own unpack for message 0x056D on the exact bytes our server sends, then the two
pieces of the client's handler (0x1403eef96 -> 0x14056aba0) that decide an open Runecrafting window's
slot count: the glyph decode of the item rebuild (0x14056a431..0x14056a6ba: RandomGlyphData at item+0xdc
into the glyph block at item+0x60) and the slot count (0x40cffa-0x40d034, `min(min(base + bits 3-5,
limit) + bits 0-2, limit)`), once for the glyph data of the item before the purchase and once for the
data in the message.

Input: a JSON list of {"label", "payload_hex", "before_glyph", "base", "limit"}: the ServerItemRuneUpdate
payload (`BezgelorProtocol.ClientOracle.encode`), the item's RandomGlyphData before the purchase, and the
slot base and limit of the item (`BezgelorData.Runes.base_slots/1`, `max_for/1`).

    python3 -I tools/research/rune_item_update.py cases.json

Needs the oracle directory of docs/testing/client-oracle.md (WILDSTAR_ORACLE_DIR, WILDSTAR_CLIENT_EXE).
Never distribute the client binary or what this prints beyond what you need.
"""
import json
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import rune_glyph_block as g  # noqa: E402

oracle = g.oracle


def unpack_msg(client, table, payload_hex):
    r = client.unpack(table[0x56D], bytes.fromhex(payload_hex))
    msg = bytes.fromhex(r['struct'])
    return {'item guid': struct.unpack_from('<Q', msg, 0)[0],
            'RandomGlyphData (msg+8 -> Item+0xdc)': struct.unpack_from('<I', msg, 8)[0],
            'installed rune count (msg+0xc -> Item+0xb8)': msg[0xC]}


def run_case(client, table, case):
    out = {'label': case['label']}
    out.update(unpack_msg(client, table, case['payload_hex']))
    glyph = out['RandomGlyphData (msg+8 -> Item+0xdc)']
    out['client slot count before'] = g.slot_count(client, case['before_glyph'], case['base'], case['limit'])
    out['client slot count after the update'] = g.slot_count(client, glyph, case['base'], case['limit'])
    return out


def main():
    exe = os.environ.get('WILDSTAR_CLIENT_EXE') or os.path.expanduser(
        '~/.local/share/bezgelor/client/Client64/WildStar64.exe')
    odir = os.environ.get('WILDSTAR_ORACLE_DIR') or os.path.expanduser('~/.local/share/bezgelor/re/ghidra')
    client = oracle.Client(exe)
    table = oracle.load_table(os.path.join(odir, 'message_table.csv'))
    for case in json.load(open(sys.argv[1])):
        print(json.dumps(run_case(client, table, case), indent=1))


if __name__ == '__main__':
    main()
