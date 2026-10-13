#!/usr/bin/env python3
"""Run the WildStar client's own public event objective display functions on PublicEventObjective rows.

Part of the semantic registry (docs/design/semantic-registry.md). The client's tracker, reward
icons and match windows read an objective through the Lua binding methods of
`PublicEventObjective` (GetCount, GetRequiredCount, ShowPercent, ShowHealthBar,
ShouldShowRequiredCount, IsHidden, GetTotalTime, GetMedalPoints, ShouldShowOnMinimap[Edge]); those
call virtual methods of the client's objective class (vtable RVA 0xB6E670) that read the table row
and the status the server last sent. This script loads WildStar64.exe (1.7.8.16042) into the
Unicorn CPU emulator and runs the real binding functions and the real virtual methods on a fake
objective built from a row and a status:

  * object (vtable 0xB6E670): +8 the owning event, +0x10 status, +0x18 count, +0x1C dynamic max,
    +0x20 state, +0x24 ratio (float), +0x28 busy, +0x30 holder (holder +8 = the table row),
    +0x38 start time, +0x3C time busy since, +0x40 end time;
  * row (PublicEventObjective.tbl, the column order of NexusForever's PublicEventObjectiveEntry):
    +4 event, +8 flags, +0xC type specific flags, +0x28 type, +0x2C count, +0x34 failure time,
    +0x40 live event counter;
  * the lookup chain of each binding (the Lua userdata, the manager at DAT_140C65980 and its
    vtable +0x30) is replaced so that it returns the fake objective; the Lua result stack is a
    small buffer.

Only the accessors in front of the objective are replaced; the display rules are the client's.

Usage:
  objective_oracle.py <WildStar64.exe> --batch < lines
      each stdin line: JSON {"row": {...PublicEventObjective columns...},
                             "status": {"status", "count", "dynamic_max", "ratio", "busy", "elapsed_ms"},
                             "team_size": n}
      one JSON line out: {"get_count", "required", "show_percent", "show_health_bar",
                          "show_required_count", "hidden", "total_time", "medal_points", ...} or {"error": ...}

Requires: unicorn, pefile. Never distribute the client binary or its code.
"""
import json
import struct
import sys

EXPECTED_TIMESTAMP = 1537224357
BASE = 0x140000000
DATA = 0x30000000
STACK = 0x10000000
STUBS = 0x50000000
RET = 0x40000000
REGION = 0x200000

VT_OBJECTIVE = BASE + 0xB6E670   # PublicEventObjective (and the derived class 0xB6EB10: the same slots)
VA_GAME = 0x140C65898            # pointer to the game object ([+0x78] must be non-zero)
VA_MANAGER = 0x140C65980         # pointer to the public event manager (vtable +0x30 looks an objective up)
VA_NOW = 0x140C636A8             # the game clock in ms (read by GetElapsedTime)
RVA_LUA_FETCH = 0x56AB0          # Lua: fetch the userdata argument (replaced)
RVA_LIVE_COUNTER = 0x20FD40      # live event counter lookup (replaced)

BINDINGS = {                      # Lua method -> RVA of the binding function
    "get_total_time": 0x68E020,
    "get_count": 0x68E110,
    "show_percent": 0x68ED90,
    "show_health_bar": 0x68EE80,
    "required": 0x68EF30,
    "get_team": 0x68F140,
    "should_show_on_minimap": 0x690330,
    "should_show_on_minimap_edge": 0x690410,
    "hidden": 0x690730,
    "show_required_count": 0x6908B0,
    "medal_points": 0x690E80,
}
BOOLEAN = {"show_percent", "show_health_bar", "hidden", "show_required_count", "should_show_on_minimap", "should_show_on_minimap_edge"}

ROW_FIELDS = [  # (offset, column)
    (0x00, "ID"), (0x04, "publicEventId"), (0x08, "publicEventObjectiveFlags"), (0x0C, "publicEventObjectiveTypeSpecificFlags"),
    (0x10, "worldLocation2Id"), (0x14, "publicEventTeamId"), (0x18, "localizedTextId"), (0x1C, "localizedTextIdOtherTeam"),
    (0x20, "localizedTextIdShort"), (0x24, "localizedTextIdOtherTeamShort"), (0x28, "publicEventObjectiveTypeEnum"),
    (0x2C, "count"), (0x30, "objectId"), (0x34, "failureTimeMs"), (0x38, "targetGroupIdRewardPane"),
    (0x3C, "publicEventObjectiveCategoryEnum"), (0x40, "liveEventIdCounter"), (0x44, "publicEventObjectiveIdParent"),
    (0x48, "questDirectionId"), (0x4C, "medalPointValue"), (0x50, "localizedTextIdParticipantAdd"),
    (0x54, "localizedTextIdStart"), (0x58, "displayOrder"),
]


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
        uc.mem_write(STUBS, b"\xc3" * 0x100)
        self.uc = uc
        self.state = {}
        # stub n at STUBS + n: 0 manager lookup -> the objective; 1 event busy; 2 event team size; 3 live counter record
        uc.hook_add(UC_HOOK_CODE, self._stub, begin=STUBS, end=STUBS + 0xFF)
        uc.hook_add(UC_HOOK_CODE, self._lua_fetch, begin=BASE + RVA_LUA_FETCH, end=BASE + RVA_LUA_FETCH)
        uc.hook_add(UC_HOOK_CODE, self._live_counter, begin=BASE + RVA_LIVE_COUNTER, end=BASE + RVA_LIVE_COUNTER)

    def _ret(self, value):
        uc, R = self.uc, self.R
        uc.reg_write(R["rax"], value)
        rsp = uc.reg_read(R["rsp"])
        uc.reg_write(R["rip"], struct.unpack("<Q", uc.mem_read(rsp, 8))[0])
        uc.reg_write(R["rsp"], rsp + 8)

    def _stub(self, uc, addr, _size, _user):
        n = addr - STUBS
        if n == 0:
            self._ret(self.state["obj"])
        elif n == 1:
            self._ret(1 if self.state.get("event_busy") else 0)
        elif n == 2:
            self._ret(self.state.get("team_size", 0))
        # n == 3.. : plain `ret` with rax unchanged

    def _lua_fetch(self, uc, _addr, _size, _user):
        self._ret(self.state["userdata"])

    def _live_counter(self, uc, _addr, _size, _user):
        self._ret(self.state["live_record"])

    def build(self, row, status, team_size):
        uc = self.uc
        uc.mem_write(DATA, b"\0" * REGION)
        alloc = [DATA + 0x1000]

        def new(size):
            p = alloc[0]
            alloc[0] += (size + 15) & ~15
            return p

        def q(addr, value):
            uc.mem_write(addr, struct.pack("<Q", value))

        def d(addr, value):
            uc.mem_write(addr, struct.pack("<I", value & 0xFFFFFFFF))

        # the row
        r = new(0x80)
        for off, col in ROW_FIELDS:
            d(r + off, row.get(col, 0))
        holder = new(0x20)
        q(holder + 8, r)
        # the event: vtable +0x70 busy, +0x180 team size
        evt_vt = new(0x400)
        for k in range(0, 0x400, 8):
            q(evt_vt + k, STUBS + 4)
        q(evt_vt + 0x70, STUBS + 1)
        q(evt_vt + 0x180, STUBS + 2)
        event = new(0x100)
        q(event, evt_vt)
        # the objective
        o = new(0x100)
        q(o, VT_OBJECTIVE)
        q(o + 8, event)
        d(o + 0x10, status.get("status", 1))
        d(o + 0x18, status.get("count", 0))
        d(o + 0x1C, status.get("dynamic_max", 0))
        d(o + 0x20, status.get("state", 0))
        uc.mem_write(o + 0x24, struct.pack("<f", status.get("ratio", 0.0)))
        d(o + 0x28, 0)
        q(o + 0x30, holder)
        now = 100_000
        d(o + 0x38, now - status.get("elapsed_ms", 0))   # started
        d(o + 0x3C, now)                                   # busy since
        d(o + 0x40, now)                                   # ended
        uc.mem_write(VA_NOW, struct.pack("<I", now))
        # the lookup chain
        manager_vt = new(0x100)
        for k in range(0, 0x100, 8):
            q(manager_vt + k, STUBS + 4)
        q(manager_vt + 0x30, STUBS)
        manager = new(0x20)
        q(manager, manager_vt)
        q(VA_MANAGER, manager)
        game = new(0x100)
        q(game + 0x78, game)
        q(VA_GAME, game)
        c = new(0x10)
        d(c, row.get("ID", 1))
        b = new(0x10)
        q(b + 8, c)
        a = new(0x10)
        q(a + 8, b)
        userdata = new(0x10)
        q(userdata + 8, a)
        live = new(0x10)
        d(live + 8, status.get("live_value", 0))
        self.state = {"obj": o, "userdata": userdata, "event_busy": bool(status.get("busy")), "team_size": team_size, "live_record": live}
        self.stack_base = new(0x100)
        self.lua = new(0x40)
        q(self.lua + 0x10, self.stack_base)

    def call(self, name):
        uc, R = self.uc, self.R
        q = lambda addr, value: uc.mem_write(addr, struct.pack("<Q", value))
        uc.mem_write(self.stack_base, b"\0" * 0x40)
        q(self.lua + 0x10, self.stack_base)
        rsp = STACK + 0x100000
        q(rsp, RET)
        uc.reg_write(R["rsp"], rsp)
        uc.reg_write(R["rcx"], self.lua)
        uc.reg_write(R["rdx"], 0)
        uc.emu_start(BASE + BINDINGS[name], RET, count=200_000)
        top = struct.unpack("<Q", uc.mem_read(self.lua + 0x10, 8))[0]
        if top != self.stack_base + 0x10:
            raise RuntimeError("%s pushed %d values" % (name, (top - self.stack_base) // 16))
        tag = struct.unpack("<I", uc.mem_read(self.stack_base + 8, 4))[0]
        if tag == 3:
            return struct.unpack("<d", uc.mem_read(self.stack_base, 8))[0]
        if tag == 1:
            return bool(struct.unpack("<I", uc.mem_read(self.stack_base, 4))[0])
        return None

    def evaluate(self, row, status, team_size=0):
        self.build(row, status, team_size)
        out = {}
        for name in BINDINGS:
            if name == "get_team":
                continue
            v = self.call(name)
            if name in BOOLEAN:
                v = bool(v)
            elif v is not None:
                v = int(v) if float(v).is_integer() else round(float(v), 6)
            out[name] = v
        return out


def main():
    exe = sys.argv[1]
    emu = Emulator(exe)
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            req = json.loads(line)
            out = emu.evaluate(req["row"], req.get("status", {}), req.get("team_size", 0))
        except Exception as e:  # report and continue: one bad line must not stop a batch
            out = {"error": "%s: %s" % (type(e).__name__, e)}
        sys.stdout.write(json.dumps(out) + "\n")
        sys.stdout.flush()


if __name__ == "__main__":
    main()
