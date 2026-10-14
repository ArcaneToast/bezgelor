#!/usr/bin/env python3
"""Run the WildStar client's own prerequisite evaluator on Prerequisite.tbl rows and character states.

Part of the semantic registry pilot (docs/design/semantic-registry.md). The client evaluates
prerequisites itself (tooltips, `Unit:GetPrereqInfo`, spell and quest UI), so its evaluator is the
best available statement of what each prerequisite type and comparison means. This script loads
WildStar64.exe (1.7.8.16042) into the Unicorn CPU emulator and calls the evaluator
`Evaluate(manager, context, prerequisite_id)` (RVA 0x4A1CA0) exactly as `Unit:GetPrereqInfo` does
(through vtable slot 3, RVA 0x49BF10), with:

  * the real manager vtable (RVA 0xB67740), so every type the pilot covers runs the client's own
    per-type function and the client's comparison helpers (RVA 0x4A2090 integer, 0x4A2010 float);
  * a prerequisite map built from our rows (the manager's hash map at +0x08: node {hash, next,
    key, row*}; row {id, flags, condition*[3]}; condition {type, comparison, objectId, value});
  * a unit and the few game globals the covered types read, filled from the character state.

Only data *accessors* are replaced (the quest-state lookup RVA 0x5FBC40, and small getters reached
through fake objects); the evaluation logic, the per-type rules and the comparisons are the
client's. Types the pilot doesn't model are refused (`--types` lists them).

Covered types and what the client reads (decompiled; the registry cites the functions):
   1 Level          unit+0x3C (else +0x38)                compare(cmp, level, value)
   2 Race           player (game+0x78)+0xD8               Equal / NotEqual with value
   3 Class          unit+0xDC                             Equal / NotEqual with value
   6 QuestState     state(objectId); states 4-7 read as 0 Equal / NotEqual with value
  11 OtherPrereq    nested evaluate(objectId)             negated only for comparison 2
  15 UnderSpell     unit aura list (unit+0x15C8)          Equal / NotEqual: spell `value` present
  28 InCombat       unit+0x2AC                            Equal / NotEqual
 120 PublicEventTeam event objectId (lookup RVA 0x498A40 on   active (event vtable +0x68) and
                     the manager at 0x140C65980)           (value 0 or vtable +0x170 == value)
  52 Path           path object (0x140C65970)+8           Equal / NotEqual with value
 109 World          world id (game+0x48 getter)           Equal / NotEqual with objectId
 116 Stealth        unit+0x54 > 1                         Equal / NotEqual
 243 Faction        the client's function returns 0       (always false on the client)
 250 BaseFaction    unit+0x110 getter                     Equal / NotEqual with value

Usage:
  prereq_oracle.py <WildStar64.exe> --batch < lines
      each stdin line: JSON {"rows": {id: row, ...}, "id": n, "unit": {...}}
      row: {"flags": f, "conditions": [[type, comparison, objectId, value] | null, x3]}
      unit: {"level", "race", "class", "faction", "path", "world_id", "in_combat", "stealthed",
             "auras": [spell4], "quests": {quest_id: state},
             "events": {event_id: {"active": bool, "team": n}}}  (public events the client knows)
      one JSON line out per input: {"result": true|false} or {"error": "..."}
  prereq_oracle.py --types     print the covered types

Requires: unicorn, pefile. Never distribute the client binary or its code.
"""
import json
import struct
import sys

COVERED_TYPES = {1, 2, 3, 6, 11, 15, 28, 52, 109, 116, 120, 243, 250}

EXPECTED_TIMESTAMP = 1537224357
RVA_EVALUATE = 0x4A1CA0          # Evaluate(manager, context*, prerequisite_id) -> bool
RVA_MANAGER_VTABLE = 0xB67740    # the client's prerequisite manager vtable
RVA_QUEST_STATE = 0x5FBC40       # quest-state lookup (quest manager, quest_id) -> state
RVA_EVENT_LOOKUP = 0x498A40      # public event lookup (event manager, event_id, 0) -> event*
VA_GAME = 0x140C65898            # pointer to the game object (player at +0x78, world at +0x48)
VA_QUEST_MANAGER = 0x140C65B80   # pointer to a holder whose first qword is the quest manager
VA_PATH = 0x140C65970            # pointer to the path object (+8 = path id)
VA_EVENT_MANAGER = 0x140C65980   # pointer to the public event manager (its lookup is replaced)
VA_COOKIE = 0x140C0F7B0          # /GS security cookie (left as in the image)

BASE = 0x140000000
DATA = 0x30000000                # manager, map, rows, conditions, unit, fake objects
STACK = 0x10000000
STUBS = 0x50000000               # fake functions: `ret` with RAX set by the hook
RET = 0x40000000
REGION = 0x200000


class Emulator:
    def __init__(self, exe):
        import pefile
        from unicorn import UC_ARCH_X86, UC_HOOK_CODE, UC_MODE_64, Uc
        from unicorn.x86_const import UC_X86_REG_RAX, UC_X86_REG_RCX, UC_X86_REG_RDX, UC_X86_REG_RIP, UC_X86_REG_RSP
        self.R = dict(rax=UC_X86_REG_RAX, rcx=UC_X86_REG_RCX, rdx=UC_X86_REG_RDX, rip=UC_X86_REG_RIP, rsp=UC_X86_REG_RSP)
        pe = pefile.PE(exe, fast_load=True)
        if pe.FILE_HEADER.TimeDateStamp != EXPECTED_TIMESTAMP:
            raise SystemExit("unexpected client build (TimeDateStamp %d)" % pe.FILE_HEADER.TimeDateStamp)
        image = pe.get_memory_mapped_image()
        uc = Uc(UC_ARCH_X86, UC_MODE_64)
        uc.mem_map(BASE, (len(image) + 0xFFF) & ~0xFFF)
        uc.mem_write(BASE, image)
        for region in (DATA, STACK, STUBS, RET):
            uc.mem_map(region, REGION)
        uc.mem_write(RET, b"\xcc")
        # stub 0: return the u32 at this+8 (aura spell id, faction, world id, an event's team);
        # stub 1: hash = *(u32*)rcx; stub 2: equal = *(u32*)rcx == *(u32*)rdx;
        # stub 3: return the u32 at this+0xC (an event's active flag)
        uc.mem_write(STUBS, b"\xc3" * 0x100)
        self.uc = uc
        self.used = DATA + REGION
        self.state = {}
        uc.hook_add(UC_HOOK_CODE, self._stub, begin=STUBS, end=STUBS + 0xFF)
        uc.hook_add(UC_HOOK_CODE, self._quest_state, begin=BASE + RVA_QUEST_STATE, end=BASE + RVA_QUEST_STATE)
        uc.hook_add(UC_HOOK_CODE, self._event_lookup, begin=BASE + RVA_EVENT_LOOKUP, end=BASE + RVA_EVENT_LOOKUP)
        self.events = {}

    def _u32(self, addr):
        return struct.unpack("<I", self.uc.mem_read(addr, 4))[0]

    def _stub(self, uc, addr, _size, _user):
        R = self.R
        n = addr - STUBS
        if n == 0:
            uc.reg_write(R["rax"], self._u32(uc.reg_read(R["rcx"]) + 8))
        elif n == 1:
            uc.reg_write(R["rax"], self._u32(uc.reg_read(R["rcx"])))
        elif n == 2:
            uc.reg_write(R["rax"], int(self._u32(uc.reg_read(R["rcx"])) == self._u32(uc.reg_read(R["rdx"]))))
        elif n == 3:
            uc.reg_write(R["rax"], self._u32(uc.reg_read(R["rcx"]) + 0xC))

    def _ret(self, uc, value):
        R = self.R
        uc.reg_write(R["rax"], value)
        rsp = uc.reg_read(R["rsp"])
        uc.reg_write(R["rip"], struct.unpack("<Q", uc.mem_read(rsp, 8))[0])
        uc.reg_write(R["rsp"], rsp + 8)

    def _event_lookup(self, uc, _addr, _size, _user):
        # (manager, event_id, 0): the fake event object for a known event, else null
        self._ret(uc, self.events.get(uc.reg_read(self.R["rdx"]) & 0xFFFFFFFF, 0))

    def _quest_state(self, uc, _addr, _size, _user):
        R = self.R
        quest = uc.reg_read(R["rdx"]) & 0xFFFFFFFF
        uc.reg_write(R["rax"], int(self.state.get("quests", {}).get(str(quest), 0)))
        rsp = uc.reg_read(R["rsp"])
        uc.reg_write(R["rip"], struct.unpack("<Q", uc.mem_read(rsp, 8))[0])
        uc.reg_write(R["rsp"], rsp + 8)

    def evaluate(self, rows, prereq_id, unit):
        uc = self.uc
        self.state = unit
        uc.mem_write(DATA, b"\0" * (self.used - DATA))
        alloc = [DATA + 0x1000]

        def new(size):
            p = alloc[0]
            alloc[0] += (size + 15) & ~15
            return p

        def q(addr, value):
            uc.mem_write(addr, struct.pack("<Q", value))

        def d(addr, value):
            uc.mem_write(addr, struct.pack("<I", value & 0xFFFFFFFF))

        def obj(value):
            """A fake object whose vtable slots 0..7 all return the u32 at this+8."""
            vt = new(64)
            for k in range(8):
                q(vt + 8 * k, STUBS)
            o = new(16)
            q(o, vt)
            d(o + 8, value)
            return o

        # prerequisite map: hash = id (stub 1), buckets indexed by id % count, chained through +8
        rows = {int(k): v for k, v in rows.items()}
        count = max(len(rows), 1)
        heads = [0] * count
        for rid in sorted(rows):
            row = rows[rid]
            r = new(0x20)
            d(r, rid)
            d(r + 4, row.get("flags", 0))
            for slot, cond in enumerate(row["conditions"][:3]):
                if cond and cond[0]:
                    c = new(16)
                    uc.mem_write(c, struct.pack("<IIII", *[x & 0xFFFFFFFF for x in cond]))
                    q(r + 8 + 8 * slot, c)
            node = new(0x20)
            q(node, rid)                    # hash
            q(node + 8, heads[rid % count])  # next
            d(node + 0x10, rid)             # key
            q(node + 0x18, r)               # row
            heads[rid % count] = node
        buckets = new(8 * count)
        for i, head in enumerate(heads):
            q(buckets + 8 * i, head)
        table = new(0x28)
        q(table + 8, count)
        q(table + 0x10, buckets)
        q(table + 0x18, STUBS + 1)
        q(table + 0x20, STUBS + 2)

        manager = new(0x100)
        q(manager, BASE + RVA_MANAGER_VTABLE)
        q(manager + 8, table)

        # the unit
        u = new(0x2000)
        d(u + 0x38, unit.get("level", 1))
        d(u + 0x3C, unit.get("level", 1))
        d(u + 0x80, 0x14)  # a player
        d(u + 0xD8, unit.get("race", 0))
        d(u + 0xDC, unit.get("class", 0))
        d(u + 0x54, 2 if unit.get("stealthed") else 0)
        d(u + 0x2AC, 1 if unit.get("in_combat") else 0)
        q(u + 0x110, obj(unit.get("faction", 0)))
        prev = 0
        for spell in reversed(unit.get("auras", [])):
            node = new(0x40)
            q(node + 0x18, prev)
            q(node + 0x38, obj(spell))
            prev = node
        q(u + 0x15C8, prev)

        # globals
        game = new(0x100)
        q(VA_GAME, game)
        q(game + 0x78, u)
        world_vt = new(64)
        for k in range(8):
            q(world_vt + 8 * k, STUBS)
        q(game + 0x48, world_vt)
        d(game + 0x50, unit.get("world_id", 0))
        holder = new(16)
        q(holder, new(16))  # the quest manager (contents unused: its lookup is replaced)
        q(VA_QUEST_MANAGER, holder)
        path = new(16)
        d(path + 8, unit.get("path", 0))
        q(VA_PATH, path)

        # public events: the manager is present (its lookup is replaced); each known event is an
        # object whose vtable +0x68 (is active) returns this+0xC and +0x170 (the joined team) this+8
        q(VA_EVENT_MANAGER, new(16))
        self.events = {}
        for eid, ev in unit.get("events", {}).items():
            vt = new(8 * 48)
            for k in range(48):
                q(vt + 8 * k, STUBS)
            q(vt + 0x68, STUBS + 3)
            o = new(16)
            q(o, vt)
            d(o + 8, ev.get("team", 0))
            d(o + 0xC, 1 if ev.get("active") else 0)
            self.events[int(eid)] = o

        context = new(0x40)
        q(context, u)
        d(context + 0x20, 8)
        d(context + 0x28, 0xFFFFFFFF)

        R = self.R
        rsp = STACK + 0x100000
        q(rsp, RET)
        uc.reg_write(R["rsp"], rsp)
        uc.reg_write(R["rcx"], manager)
        uc.reg_write(R["rdx"], context)
        from unicorn.x86_const import UC_X86_REG_R8
        uc.reg_write(UC_X86_REG_R8, prereq_id)
        self.used = alloc[0]
        uc.emu_start(BASE + RVA_EVALUATE, RET, count=2_000_000)
        return (uc.reg_read(R["rax"]) & 0xFF) != 0


def row_types(rows):
    return {c[0] for r in rows.values() for c in r["conditions"] if c and c[0]}


def main():
    if "--types" in sys.argv:
        print(" ".join(str(t) for t in sorted(COVERED_TYPES)))
        return
    exe = sys.argv[1]
    emu = Emulator(exe)
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            req = json.loads(line)
            missing = row_types(req["rows"]) - COVERED_TYPES
            if missing:
                out = {"error": "types not modelled: %s" % sorted(missing)}
            else:
                out = {"result": emu.evaluate(req["rows"], int(req["id"]), req.get("unit", {}))}
        except Exception as e:  # report and continue: one bad line must not stop a batch
            out = {"error": "%s: %s" % (type(e).__name__, e)}
        sys.stdout.write(json.dumps(out) + "\n")
        sys.stdout.flush()


if __name__ == "__main__":
    main()
