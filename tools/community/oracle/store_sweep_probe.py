#!/usr/bin/env python3
"""Run the WildStar client's own store expiry sweep (FUN_14044e0d0) on a hand-built store, to see which
offers it keeps for a given pair of timestamps.

The store (`DAT_140c65908`) keeps categories (+0x48/+0x50), offer groups (+0x58/+0x60) and a flat offer
list (+0x68/+0x70). After the catalog is finalised the client arms a timer (FUN_14044da90) whose callback
is the sweep: it walks every group's offers and erases an offer unless

    offer.expiry (+0x38, the u64 after the display flags on the wire) is in the future AND
    at least one of the offer's currency entries has its end time (+0x18, the last u64) in the future.

A group left without offers is removed from the store and from every category. Everything else the sweep
touches (vector erase, free, the clock, the two follow-up calls) is stubbed here; the comparisons and
branches are the client's own instructions.

Usage: store_sweep_probe.py <WildStar64.exe> [--now FILETIME] [--premium-system 0|1]
           prints one line per built-in scenario: groups and offers kept, and what the category lists hold.
       store_sweep_probe.py <WildStar64.exe> --expiry E --end N [--currencies K] [--now FILETIME]
           one scenario (two groups of one offer, K currency entries each) as a JSON line.
Needs the oracle's python (unicorn, pefile): $WILDSTAR_ORACLE_DIR/venv/bin/python -I
"""
import json
import struct
import sys

import pefile
from unicorn import UC_HOOK_CODE, UC_ARCH_X86, UC_MODE_64, Uc
from unicorn.x86_const import (UC_X86_REG_RAX, UC_X86_REG_RCX, UC_X86_REG_RDX, UC_X86_REG_RIP,
                               UC_X86_REG_RSP)

SWEEP = 0x14044E0D0
ERASE_PTRS, ERASE_ENTRIES = 0x140007270, 0x140451A80  # vector erase: (vector*, index)
FREE, FOLLOW_EVENTS, FOLLOW_TIMER = 0x14018B900, 0x14044DBD0, 0x14044DA90
GET_SYSTEM_TIME_IAT = 0x140959670  # import slot called as `call [rip+...]` at 0x14044e0f4

STACK, HEAP, RET, STUB = 0x10000000, 0x20000000, 0x40000000, 0x40001000
STORE = 0x30000000
GAME, GAME_PTR = 0x50000000, 0x140C635F0  # DAT_140c635f0: the game object; +0x1708 = premium system
MAX = (1 << 64) - 1


def build(exe, now, scenarios, premium_system=0):
    pe = pefile.PE(exe, fast_load=True)
    base = pe.OPTIONAL_HEADER.ImageBase
    img = pe.get_memory_mapped_image()
    results = []
    for name, offer_expiry, entry_end, entry_count in scenarios:
        uc = Uc(UC_ARCH_X86, UC_MODE_64)
        uc.mem_map(base, (len(img) + 0xFFF) & ~0xFFF)
        uc.mem_write(base, img)
        for a, n in ((STACK, 0x200000), (HEAP, 0x200000), (RET, 0x10000), (STORE, 0x10000), (GAME, 0x10000)):
            uc.mem_map(a, n)
        uc.mem_write(RET, b"\xcc")
        uc.mem_write(STUB, b"\xc3")
        # the clock: IAT slot -> stub that we handle in the code hook
        uc.mem_write(GET_SYSTEM_TIME_IAT, struct.pack("<Q", STUB))

        uc.mem_write(GAME_PTR, struct.pack("<Q", GAME))
        uc.mem_write(GAME + 0x1708, struct.pack("<I", premium_system))
        heap = [HEAP]

        def alloc(n):
            p = heap[0]
            heap[0] += (n + 15) & ~15
            return p

        vtable = alloc(16)  # the client's arrays carry a vtable pointer 0x10 bytes before the data
        uc.mem_write(vtable + 8, struct.pack("<Q", STUB))  # slot 1 = release: a bare `ret`

        def array(n):
            head = alloc(16 + n)
            uc.mem_write(head, struct.pack("<QQ", vtable, n))
            return head + 16

        def q(addr, *vals):
            uc.mem_write(addr, struct.pack("<%dQ" % len(vals), *vals))

        def rq(addr):
            return struct.unpack("<Q", uc.mem_read(addr, 8))[0]

        # two groups, one offer each; three categories (one holds both groups, one holds the first)
        offers, groups = [], []
        for gi in range(2):
            offer = alloc(0x68)
            entries = array(0x20 * max(entry_count, 1))
            for ei in range(entry_count):
                q(entries + 0x20 * ei, 11 | (0 << 32), 0, 0, entry_end)  # id, price | type, -, start, end
                uc.mem_write(entries + 0x20 * ei + 0x10, struct.pack("<Q", 0))
                uc.mem_write(entries + 0x20 * ei + 0x18, struct.pack("<Q", entry_end))
            uc.mem_write(offer + 0x20, struct.pack("<QQ", entries if entry_count else 0, entry_count))
            uc.mem_write(offer + 0x38, struct.pack("<Q", offer_expiry))
            offer_arr = array(8)
            q(offer_arr, offer)
            group = alloc(0x60)
            uc.mem_write(group + 0x40, struct.pack("<QQ", offer_arr, 1))
            offers.append(offer)
            groups.append(group)
        cats = []
        for members in ([0, 1], [0], []):
            cat = alloc(0x40)
            arr = alloc(8 * 2)
            for i, g in enumerate(members):
                q(arr + 8 * i, groups[g])
            uc.mem_write(cat + 0x20, struct.pack("<QQ", arr, len(members)))
            cats.append(cat)
        cat_arr, grp_arr, off_arr = alloc(24), alloc(16), alloc(16)
        q(cat_arr, *cats)
        q(grp_arr, *groups)
        q(off_arr, *offers)
        uc.mem_write(STORE + 0x48, struct.pack("<QQ", cat_arr, 3))
        uc.mem_write(STORE + 0x58, struct.pack("<QQ", grp_arr, 2))
        uc.mem_write(STORE + 0x68, struct.pack("<QQ", off_arr, 2))
        # an empty std::set header for the code that frees it (never reached for our shapes)
        called = []

        def hook(uc, addr, size, _):
            rcx, rdx = uc.reg_read(UC_X86_REG_RCX), uc.reg_read(UC_X86_REG_RDX)
            if addr == STUB:  # GetSystemTimeAsFileTime(&ft)
                uc.mem_write(rcx, struct.pack("<Q", now))
            elif addr in (ERASE_PTRS, ERASE_ENTRIES):
                width = 8 if addr == ERASE_PTRS else 0x20
                ptr, count = struct.unpack("<QQ", uc.mem_read(rcx, 16))
                data = bytes(uc.mem_read(ptr, count * width))
                data = data[: rdx * width] + data[(rdx + 1) * width:]
                uc.mem_write(ptr, data)
                uc.mem_write(rcx + 8, struct.pack("<Q", count - 1))
            elif addr in (FREE, FOLLOW_EVENTS, FOLLOW_TIMER):
                called.append(hex(addr))
            else:
                return
            rsp = uc.reg_read(UC_X86_REG_RSP)
            uc.reg_write(UC_X86_REG_RIP, rq(rsp))
            uc.reg_write(UC_X86_REG_RSP, rsp + 8)

        uc.hook_add(UC_HOOK_CODE, hook, begin=base, end=base + len(img))
        uc.hook_add(UC_HOOK_CODE, hook, begin=STUB, end=STUB)
        rsp = STACK + 0x100000
        uc.mem_write(rsp, struct.pack("<Q", RET))
        uc.reg_write(UC_X86_REG_RSP, rsp)
        uc.reg_write(UC_X86_REG_RCX, STORE)
        try:
            uc.emu_start(SWEEP, RET, count=1_000_000)
        except Exception:
            print('fault at rip=%#x' % uc.reg_read(UC_X86_REG_RIP)); raise

        n_groups = rq(STORE + 0x60)
        n_offers_flat = rq(STORE + 0x70)
        kept = sum(rq(g + 0x48) for g in [rq(rq(STORE + 0x58) + 8 * i) for i in range(n_groups)])
        per_cat = [rq(c + 0x28) for c in cats]
        results.append((name, n_groups, kept, n_offers_flat, per_cat))
    return results


def main():
    args = sys.argv[1:]
    if not args:
        sys.exit(__doc__)
    exe = args[0]

    def opt(name, default=None):
        return args[args.index(name) + 1] if name in args else default

    now = int(opt("--now", 134_000_000_000_000_000 + 12_345_678))  # a FILETIME in 2025-2026
    system = int(opt("--premium-system", 0))
    if "--expiry" in args:
        # one scenario, JSON out: the values a catalog sends -> what the sweep leaves
        scenario = ("given", int(opt("--expiry")), int(opt("--end", 0)), int(opt("--currencies", 3)))
        name, groups, kept, flat, cats = build(exe, now, [scenario], system)[0]
        print(json.dumps({"groups_kept": groups, "offers_kept": kept, "flat_offers": flat, "per_category": cats}))
        return
    day = 864_000_000_000  # 100 ns ticks per day
    scenarios = [
        # name, offer expiry, currency end, currency entries
        ("current server: expiry 0, end 0, 3 currencies", 0, 0, 3),
        ("expiry in the future, currency end 0", now + 14 * day, 0, 3),
        ("expiry 0, currency end in the future", 0, now + 14 * day, 3),
        ("expiry and end 14 days ahead, no currency entries", now + 14 * day, now + 14 * day, 0),
        ("expiry and end 14 days ahead, 3 currencies", now + 14 * day, now + 14 * day, 3),
        ("expiry and end 1 tick ahead, 3 currencies", now + 1, now + 1, 3),
        ("expiry and end one tick in the past, 3 currencies", now - 1, now - 1, 3),
        ("expiry and end 2^64-1, 3 currencies", MAX, MAX, 3),
    ]
    print("scenario | groups kept of 2 | offers kept in groups of 2 | flat offers | groups per category (2,1,0 before)")
    for name, groups, kept, flat, cats in build(exe, now, scenarios, system):
        print("%-55s | %d | %d | %d | %s" % (name, groups, kept, flat, cats))


if __name__ == "__main__":
    main()
