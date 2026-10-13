#!/usr/bin/env python3
"""Run the WildStar client's own spell-effect value formula on Spell4Effects rows and unit states.

Part of the semantic registry (docs/design/semantic-registry.md), spell effects. The client
computes an effect's base value itself for ability tooltips (the `$(eff=N.input0actual)` token:
"Deal 412 physical damage"), with the same parameter columns the server's damage and heal
formula reads. This script loads WildStar64.exe (1.7.8.16042) into the Unicorn CPU emulator and
calls two client functions directly:

  * EffectValue(_, caster*, target*, effect_row*, budget) (RVA 0x565600) -> float, the base value
    of a Damage, Heal, Transference, Absorption, DistanceDependentDamage, DistributedDamage,
    HealShields or DamageShields row: the stat part (RVA 0x566d40), the unit part (RVA 0x566ad0),
    the per-type multiplier and base (dataBits00/01, Transference 02/03), the GameFormula 712
    normalisation for non-player casters and the caster's DamageDealtMultiplier;
  * LevelBudget(_, level) (RVA 0x41f1b0) -> float, the value parameter type 18 (item budget)
    multiplies (GameFormula 991 below level 50, 65 below 130, 253 above).

Only data accessors are replaced: the GameFormula table lookup (RVA 0x200220) returns rows
built from GameFormula.json, and the unit getters reached through the unit's vtable (health,
max health, shield, max shield) return the state's values. The arithmetic, the switches and
the client's own float rounding are the client's.

Client memory layouts used (decompiled; the registry cites the functions):
  effect row: +0x04 spellId, +0x10 effectType, +0x14 damageType, +0x40 dataBits00..09 (u32),
              +0x88 parameterType00..03 (u32), +0x98 parameterValue00..03 (float)
  unit:       +0x38 / +0x3C level, +0x80 entity type (20 player, 23 ghost), +0x5C4 + 8 * id the
              UnitProperty2 values (float), vtable +0x40 health, +0x48 max health, +0x70 shield,
              +0x78 max shield
  GameFormula row: +0x00 ID, +0x04 dataint0..04, +0x18 datafloat0..04

Usage:
  effect_oracle.py <WildStar64.exe> --batch < lines
      each stdin line: JSON {"formulas": {id: row, ...}, then either
        "effect": {Spell4Effects row}, "caster": unit, "target": unit, "budget": float
      or
        "budget_level": level}
      unit: {"type": 20, "level": n, "health", "max_health", "shield", "max_shield",
             "props": {property_id: value}}
      one JSON line out per input: {"value": float} or {"budget": float} or {"error": "..."}

Requires: unicorn, pefile. Never distribute the client binary or its code.
"""
import json
import struct
import sys

EXPECTED_TIMESTAMP = 1537224357
RVA_EFFECT_VALUE = 0x565600
RVA_LEVEL_BUDGET = 0x41F1B0
RVA_GAME_FORMULA = 0x200220

BASE = 0x140000000
DATA = 0x30000000
STACK = 0x10000000
STUBS = 0x50000000
RET = 0x40000000
REGION = 0x200000

# unit getter stubs: stub n returns the u32 at this + UNIT_GETTERS[n]
UNIT_GETTERS = {0: 0x100, 1: 0x104, 2: 0x108, 3: 0x10C}  # health, max health, shield, max shield
VTABLE_SLOTS = {0x40: 0, 0x48: 1, 0x70: 2, 0x78: 3}


def f2u(x):
    return struct.unpack("<I", struct.pack("<f", float(x)))[0]


class Emulator:
    def __init__(self, exe):
        import pefile
        from unicorn import UC_ARCH_X86, UC_HOOK_CODE, UC_MODE_64, Uc
        from unicorn.x86_const import (UC_X86_REG_EDX, UC_X86_REG_R8, UC_X86_REG_R9, UC_X86_REG_RAX,
                                       UC_X86_REG_RCX, UC_X86_REG_RDX, UC_X86_REG_RIP, UC_X86_REG_RSP,
                                       UC_X86_REG_XMM0)
        self.R = dict(rax=UC_X86_REG_RAX, rcx=UC_X86_REG_RCX, rdx=UC_X86_REG_RDX, edx=UC_X86_REG_EDX,
                      r8=UC_X86_REG_R8, r9=UC_X86_REG_R9, rip=UC_X86_REG_RIP, rsp=UC_X86_REG_RSP,
                      xmm0=UC_X86_REG_XMM0)
        pe = pefile.PE(exe, fast_load=True)
        if pe.FILE_HEADER.TimeDateStamp != EXPECTED_TIMESTAMP:
            raise SystemExit("unexpected client build (TimeDateStamp %d)" % pe.FILE_HEADER.TimeDateStamp)
        image = pe.get_memory_mapped_image()
        self.image = image
        uc = Uc(UC_ARCH_X86, UC_MODE_64)
        uc.mem_map(BASE, (len(image) + 0xFFF) & ~0xFFF)
        uc.mem_write(BASE, image)
        for region in (DATA, STACK, STUBS, RET):
            uc.mem_map(region, REGION)
        uc.mem_write(RET, b"\xcc")
        uc.mem_write(STUBS, b"\xc3" * 0x100)
        self.uc = uc
        self.formulas = {}
        uc.hook_add(UC_HOOK_CODE, self._stub, begin=STUBS, end=STUBS + 0xFF)
        uc.hook_add(UC_HOOK_CODE, self._formula, begin=BASE + RVA_GAME_FORMULA, end=BASE + RVA_GAME_FORMULA)

    def _u32(self, addr):
        return struct.unpack("<I", self.uc.mem_read(addr, 4))[0]

    def _ret(self, value):
        uc, R = self.uc, self.R
        uc.reg_write(R["rax"], value)
        rsp = uc.reg_read(R["rsp"])
        uc.reg_write(R["rip"], struct.unpack("<Q", uc.mem_read(rsp, 8))[0])
        uc.reg_write(R["rsp"], rsp + 8)

    def _stub(self, uc, addr, _size, _user):
        n = addr - STUBS
        if n in UNIT_GETTERS:
            uc.reg_write(self.R["rax"], self._u32(uc.reg_read(self.R["rcx"]) + UNIT_GETTERS[n]))

    def _formula(self, uc, _addr, _size, _user):
        fid = uc.reg_read(self.R["rcx"]) & 0xFFFFFFFF
        self._ret(self.formulas.get(fid, 0))

    def _reset(self, formulas):
        """Fresh client globals (the formula caches are function-static) and our data region."""
        self.uc.mem_write(BASE, self.image)
        self.uc.mem_write(DATA, b"\0" * REGION)
        self.alloc = DATA + 0x1000
        self.formulas = {}
        for fid, row in formulas.items():
            p = self.new(0x40)
            self.d(p, int(fid))
            for i, k in enumerate(["dataint0", "dataint01", "dataint02", "dataint03", "dataint04"]):
                self.d(p + 4 + 4 * i, int(row.get(k, 0) or 0))
            for i, k in enumerate(["datafloat0", "datafloat01", "datafloat02", "datafloat03", "datafloat04"]):
                self.d(p + 0x18 + 4 * i, f2u(row.get(k, 0.0) or 0.0))
            self.formulas[int(fid)] = p

    def new(self, size):
        p = self.alloc
        self.alloc += (size + 15) & ~15
        return p

    def q(self, addr, value):
        self.uc.mem_write(addr, struct.pack("<Q", value))

    def d(self, addr, value):
        self.uc.mem_write(addr, struct.pack("<I", int(value) & 0xFFFFFFFF))

    def unit(self, u):
        if u is None:
            return 0
        vt = self.new(0x100)
        for off in range(0, 0x100, 8):
            self.q(vt + off, STUBS + 0x80)  # unmodelled slots: a bare `ret`
        for off, n in VTABLE_SLOTS.items():
            self.q(vt + off, STUBS + n)
        p = self.new(0x1000)
        self.q(p, vt)
        self.d(p + 0x38, u.get("level", 1))
        self.d(p + 0x3C, u.get("level", 1))
        self.d(p + 0x80, u.get("type", 20))
        self.d(p + 0x100, u.get("health", 0))
        self.d(p + 0x104, u.get("max_health", 0))
        self.d(p + 0x108, u.get("shield", 0))
        self.d(p + 0x10C, u.get("max_shield", 0))
        for pid, value in u.get("props", {}).items():
            pid = int(pid)
            if 0 <= pid < 0xC5:
                self.d(p + 0x5C4 + 8 * pid, f2u(value))
        return p

    def effect(self, e):
        p = self.new(0x100)
        self.d(p, e.get("ID", 0))
        self.d(p + 0x04, e.get("spellId", 0))
        self.d(p + 0x10, e.get("effectType", 0))
        self.d(p + 0x14, e.get("damageType", 0))
        for i in range(10):
            self.d(p + 0x40 + 4 * i, e.get("dataBits%02d" % i, 0))
        for i in range(4):
            self.d(p + 0x88 + 4 * i, e.get("parameterType%02d" % i, 0))
            self.d(p + 0x98 + 4 * i, f2u(e.get("parameterValue%02d" % i, 0.0)))
        return p

    def _call(self, rva, rcx, rdx, r8=0, r9=0, stack5=None):
        uc, R = self.uc, self.R
        rsp = STACK + 0x100000
        self.q(rsp, RET)
        if stack5 is not None:
            self.d(rsp + 0x28, stack5)
        uc.reg_write(R["rsp"], rsp)
        uc.reg_write(R["rcx"], rcx)
        uc.reg_write(R["rdx"], rdx)
        uc.reg_write(R["r8"], r8)
        uc.reg_write(R["r9"], r9)
        uc.emu_start(BASE + rva, RET, count=2_000_000)
        xmm0 = uc.reg_read(R["xmm0"]) & 0xFFFFFFFF
        return struct.unpack("<f", struct.pack("<I", xmm0))[0]

    def effect_value(self, formulas, effect, caster, target, budget):
        self._reset(formulas)
        c, t, e = self.unit(caster), self.unit(target), self.effect(effect)
        return self._call(RVA_EFFECT_VALUE, 0, c, t, e, stack5=f2u(budget))

    def level_budget(self, formulas, level):
        self._reset(formulas)
        return self._call(RVA_LEVEL_BUDGET, 0, int(level))


def main():
    exe = sys.argv[1]
    emu = Emulator(exe)
    for line in sys.stdin:
        line = line.strip()
        if not line:
            continue
        try:
            req = json.loads(line)
            formulas = req.get("formulas", {})
            if "budget_level" in req:
                out = {"budget": emu.level_budget(formulas, req["budget_level"])}
            else:
                out = {"value": emu.effect_value(formulas, req["effect"], req.get("caster"), req.get("target"),
                                                 req.get("budget", 0.0))}
        except Exception as ex:  # report and continue: one bad line must not stop a batch
            out = {"error": "%s: %s" % (type(ex).__name__, ex)}
        sys.stdout.write(json.dumps(out) + "\n")
        sys.stdout.flush()


if __name__ == "__main__":
    main()
