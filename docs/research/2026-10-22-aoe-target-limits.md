# How many units an area spell takes, and which (bez-l2d4, Mending Probes)

Owner, 2026-10-22: the Medic's Mending Probes says "yourself and 4 allies", and the server healed every
ally in range; "the 4 allies is important to get right as it matters in raids and other group
activities". It must hold for every area spell, heals and damage, players and creatures.

## The count: Spell4AoeTargetConstraints `targetCount`

* Mending Probes (Spell4Base 25530, tier 1 Spell4 41333) has one effect row: Proxy 92693 of its HoT
  41334, `targetFlags` 5 (the caster 0x1 and the telegraph targets 0x4). Its telegraph is
  TelegraphDamage 2312, a 21.2 m square turned 45 degrees round the caster. Its tooltip (Spell4
  `localizedTextIdActionBarTooltip` 360845): "Attach probes to yourself and `$(spell=41333.aoeTc)`
  allies that restore ...". All nine tiers say the same and name the same row.
* `aoeTc` is the spell's AoE target count: Spell4 `spell4AoeTargetConstraintsId` 454 is
  Spell4AoeTargetConstraints {angle 360, **targetCount 4**, minRange 0, maxRange 35,
  targetSelection 1}. The client's `Spell:GetAOETargetInfo` (0x1405ecf20) returns it as
  `nTargetCount`, from a record that 0x1405698c0 fills from the row (min, max, angle, count,
  selection), Spell4Base `targetGroupIdAoeGroup` (`idTarget`) and Spell4ValidTargets bits 0x8,
  0x20, 0x40, 0x80 (`bCanAffectDead`, `bClusterOnly`, ...).
* The caster is not one of the four. "Yourself" is the caster target of the rows (0x1); the count
  limits the telegraph targets (0x4). Five units in all. Crisis Wave (41382, row 661, 4) says the
  same: "yourself and `$(spell=41382.aoeTc)` allies".
* It is general. 17,213 Spell4 rows name constraints, 10,403 of the 10,428 spells with a telegraph
  whose rows aim at telegraph targets have a count over 0, and 1,603 tooltips print `aoeTc`
  ("Deal ... to `$(spell=32078.aoeTC)` foes", Relentless Strikes, 5).
* It is per Spell4 execution. A spell that proxies another counts each on its own: Flash Bang 32320
  takes 1 unit (its Proxy row has `dataBits04` 1) and its proxied 47202 takes 4. A channel's pulse
  and a multiphase step are executions of their own and choose again. A heal or damage over time
  is an aura on each unit its cast took: its ticks stay on those units. Mending Probes' HoT is
  attached once, to the medic and the four.

## Which units: `targetSelection` and the preferred-target prerequisite

* `targetSelection` is the client's `Spell.CodeEnumAOESelectionType`. Its registration
  (0x1405e8230, Lua numbers) gives **None 0, Closest 1, Furthest 2, Random 3, LowestAbsoluteHealth
  4, MissingMostHealth 5**, and `GetAOETargetInfo` returns the field as `eSelectionType`. The rows
  use 1 (457 rows, 15,496 spells), 3 (132 rows), 5 (43), 2 (41) and 4 (17).
* The tooltips agree with the values: Crisis Wave (5) "prioritizing allies missing the most
  health", Healing Torrent 39116 (5) "the `$(spell=39116.aoeTc)` most injured allies", Collapse
  39372 (2) "Pull the `$(spell=39372.aoeTc)` furthest foes", Energy Barrage 69924 (3)
  "`$(spell=69924.aoeTc)` random targets", the test spell 27181 (4) "lowest absolute health".
* **Mending Probes is 1, Closest.** Its tooltip says nothing about health. A lowest-health rule
  would be a misreading of this spell. The health rules belong to the heals that say so (Crisis
  Wave, Healing Torrent, Triage, Reverie, Barrier).
* Spell4 `prerequisiteIdAoePreferredTarget` (73 spells) names the units to take first. Mending
  Probes' is 43686: type 130, NotEqual, objectId 743. The client's case 130 (0x1404a2bd8) passes the
  other unit of the check to 0x140469a70. That function walks the unit's spells (+0x15c8) for one
  that the other unit cast (+0x154) and that is in Spell4Group 743. The probes' HoT 41334 is in it
  (Spell4GroupList 839). So the probes go first to allies that do not already carry this Medic's
  probes. Devastator Probes' is the same kind (group 437).
* What retail did with these values is not in the client. The client shows the telegraphs and
  reports the numbers, and the server chose the units. Our choice is in
  docs/design/designed-values.md ("An area spell takes at most its AoE target count").

## Whom the count is for

The count is of the units the spell is for. Mending Probes' square holds foes too, and they must not
use up the four. Ours: a spell whose rows aimed at telegraph targets, and the rows aimed at the
primary target of the spells those rows proxy, only harm (Damage, DistanceDependentDamage,
Transference) counts foes. One whose rows only heal (Heal, Absorption, HealShields) counts allies.
Any other spell goes by its Spell4TargetMechanics `flags`: 0x10 counts foes (11,187 of the 11,359
area spells whose effects only harm carry it) and 0x8 counts allies (1,269 of the 1,288 that only
heal). Without either it counts any unit. A unit that is not counted is not taken. A foe that is
running home (evading) still counts, so the damage rows can still show it immune. One test changed
with this: Fear Fetish Mojo's Moodies in `test/spell/field_unit_test.exs` were faction 171, which
is friendly to an Exile caster. They are now 1017, the faction of their 34 spawns, so the Fetish
(a spell for foes) still takes them.

## Audit, levels 1-15

* Class abilities (SpellLevel, `characterLevel` up to 15): **100 of the 114** have a limit, in
  their own row or in a spell they proxy: 135 spells in all. Of those, 120 take the closest, 12
  the most injured (Reverie's five pulses, Crisis Wave, Triage, Barrier and its 41369, Runic
  Healing, Dual Fire, Astral Infusion), 2 random (Defense Grid, Restrictor's 38287) and 1 the
  lowest health (Voidspring's pulse 39261). Two have a preferred-target prerequisite: Mending
  Probes (level 6, the closest 4) and Devastator Probes (level 9, the closest 5).
* Creatures: the attacks of the 6,607 spawned creatures of levels 1-15 (2,403 with an attack: 79
  spells with their proxies) have **no limit**. The spells named in the encounter data of the level
  1-15 instances (Combat Training Room, the arkships, Fragment Zero, Hycrest Insurrection, Outpost
  M-13, Protogames Academy), with their proxies, are 565; **265** have a limit.
* `test/spell/aoe_target_limit_test.exs` checks the counts and runs each of those 135 + 265 spells'
  limit on more units than it may take.

## Open

* Spell4 `prerequisiteIdAoeTarget` (588 spells), a condition every unit must meet, is extracted and
  not read. Many of its types are not handled yet (39, 38, 27 ...).
* The constraints' range and arc are applied only to casts with no telegraph. The telegraph is the
  shape when there is one (Mending Probes: the square, not the row's 35 m).
* Spell4Base `targetGroupIdAoeGroup` and the Spell4ValidTargets bits (`bCanAffectDead`, ...) are not
  read.
* Client test: with six allies round a Medic, the probes should attach to the medic and the four
  nearest. A second cast should prefer the allies without probes.
