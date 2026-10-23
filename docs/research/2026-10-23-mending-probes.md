# Why Mending Probes only circle the Medic (bez-njow)

Owner retest, 2026-10-22: the probes heal the Medic and the 4 nearest allies, but the visible probes only
rotate around the Medic. Retail had them fly to and orbit each healed ally.

Labels: **data** (client tables), **code** (WildStar64.exe 1.7.8.16042 decompilation), **server** (what our
packets carry, verified by test), **inferred** (not proven).

## What draws a probe

* **data.** Mending Probes 41333 has one effect row, Proxy 92693: `dataBits00` 41334 (the HoT), `targetFlags` 5
  (the caster 0x1 and the telegraph targets 0x4). 41333 itself has no client missile; its visual group 4620 is
  the Medic's muzzle flash and sounds. The HoT 41334 (Spell4 `spell4ClientMissileId00` 5333, one Heal row
  `targetFlags` 2, 12 s) is the spell with the probe.
* **data.** Spell4ClientMissile 5333: `Art\FX\Model\OT\Medic\Probe\Sphere_nSpace\Sphere_nSpace_noLensflare_GLD.m3`,
  `missileType` 3 (the revolver type: `missileRevolverTrackId` 7, `revolverNestedMissileInitDelay` 1700,
  `SubDelay` 2000, a nested missile 10205 which is a ripple beam from the probe to the unit), `castStage` 0,
  `originUnitEnum` 0 (the caster), `targetFlags` 0x2 (the primary target), `clientDelay` 266.
* **code.** At ServerSpellGo (0x14053e5a0) the client draws the Go-stage missiles of the spell the Go belongs to
  (0x140546060 -> 0x1405458e0). For origin 0 it takes the caster (spell +0x154) and calls 0x140545760, which for
  `targetFlags` 0x2 launches the missile from the caster to the unit at spell +0x158 (the primary target; 0x4 would
  send one to each unit of the Go's target list but the caster, the primary target and the origin). The client
  keeps +0x158 from ServerSpellStart's PrimaryTargetId (0x14053d1f0; `Spell.FieldUnit` documents the path).
  Fear Fetish's water ball is the same shape.
* **server (the bug).** The Proxy row makes the server cast 41334 once at the Medic and once at each ally it
  took, each as its own cast with its own ServerSpellStart and ServerSpellGo. The Go listed the right unit
  (the ally, flags 0x6), but `Caster.primary_target/2` named the caster as the primary target of every player
  cast, proxied or not. Every probe therefore flew from the Medic to the Medic. That is exactly the owner's
  picture: all probes orbit the Medic.

## Candidates, ranked

1. **The primary target of each proxied HoT cast (code + data + server, fixed).** The only path in the client
   that puts the probe model on a unit other than the caster, and the observed symptom follows from our packets.
2. **A per-target aura visual (Spell4Visual of group 10049): ruled out as the model.** The HoT's visuals 21638
   (stage 1) and 21639 (stage 2) are `targetTypeFlags` 6 with VisualEffect 24338 and 24340, both `visualType` 7
   with only sound ids (`soundEventId00`, a stop sound): sounds, no model. (data)
3. **Summoned probe units: ruled out.** Neither 41333 nor 41334 has a Summon row; the HoT has one Heal row. (data)
4. **The aura add packet (ServerSpellBuffsAdd) or effect ids in it: not the source.** The client draws missiles
   from the spell object a Go belongs to, not from buff entries (0x140546060 is reached from the Go handler and
   0x140540c10 only). The server sends no buff-add; the Go lists the HoT's Heal on its target as before. (code;
   that nothing else in the client draws a missile from a buff is inferred from the two callers found)

## The change

`Caster.primary_target/2`: a cast the server makes (user_initiated false) at a unit other than the caster names
that unit as its primary target. One rule for every proxy row and periodic proxy: 484 spells have a Proxy row
aimed at the primary or telegraph targets whose proxied spell has a caster-origin missile with `targetFlags` 0x2
(counted from the tables, including TEST and DEPRECATED rows). A player's own press still names the caster
(NexusForever's rule, unchanged). Tests: `test/spell/proxied_primary_target_test.exs`.

## Not proven (inferred)

* That retail sent the ally as the proxied cast's primary target. The client's missile rule requires some such
  value for the probe to reach the ally; the packets are not captured.
* How long the revolver probe stays on the ally. The missile has no `duration`; the HoT lasts 12 s. We send
  ServerSpellFinish for each HoT cast as before; whether the client ends the orbit with the Finish, the aura
  or never is unknown.
* The orbit itself (`missileRevolverTrackId` 7, MissileRevolverTrack) was not decoded.
* An ally outside the client's streamed units at the Go gets no probe (the client looks the primary target up).

## In-client retest

Needs the patched server and two clients (or a Medic and a group member), a Medic of level 15 or more with
Mending Probes slotted (Actuator and 73 Focus, 12 s cooldown, 15 m).

1. Medic plus at least one ally in a group, within 15 m, both visible to each other. Optionally the Combat
   Training Room Healing room (level 6 Support Training: Healing 10043/10072, teleporter 71123 Exile or 71122
   Dominion): the M.A.C. units there are friendly and take the HoT; a second player makes it a proper
   test. With four or more allies near the Medic, the nearest four are chosen.
2. Medic casts Mending Probes with no target (or itself targeted).
3. Look: (a) a probe sphere leaves the Medic towards each ally (up to 4) as well as one orbiting the Medic;
   (b) each ally's own client shows the probe orbiting it; (c) ally health shows the 12 s HoT ticks every 2 s.
4. Stand an ally outside 15 m (or out of view): no probe for it, and it is not healed.
5. Report: do probes reach the allies, how long do they stay (12 s?), and do they disappear when the HoT
   ends. Before the patch every probe stays on the Medic.
