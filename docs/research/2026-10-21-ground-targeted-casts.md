# Ground-targeted casts: the point the player places

Owner report, 2026-10-20 (dev server 7ce67108, quest 6667 "Moodoo Voodoo", objective 10488): Fear
Fetish Mojo (Spell4 34610) "starts a ground target circle, then when activated quickly switches the
targeting back to the character, who then does a throwing motion ... and nothing happens". The log has
`Recv: ClientCastObjectiveAbility (23 bytes)`, then `spell4 34610 started; ... target 0`, and nothing
is credited. The server read the packet without its last 96 bits, the position, and cast the spell round
the player.

## How the client aims a spell

Spell4Base `spell4TargetMechanicId` names a Spell4TargetMechanics row (`targetType`, `flags`, 61 rows).
The client copies `targetType` to its spell info at +0x7C and branches on it in several places. Type 4
is a point on the ground: the client shows a placement reticle and keeps the point the player chose at
+0x6D10 of its game object. Every targetType-4 spell checked also names a
`creature2IdPositionalAoe`, a Creature2 called "Invisible Unit for Field Spell Visuals" (4064, 12045,
16623).

| Sender (WildStar64.exe 1.7.8.16042) | Message | What it sends |
|---|---|---|
| 0x14039a0ec, branch 0x14039ab8c | ClientMoveToCast 0x009B instead of ClientCastSpell, when targetType is 4 | client cast id u32, bag index u16, the point (+0x6D10) |
| 0x14039b6fc | ClientCastObjectiveAbility 0x009D | client cast id u32, Spell4 18 bits, target u32, then the target unit's position (+0x11E0) when a unit is targeted, else the point (+0x6D10) |
| 0x140398d32, 0x140399131 | ClientItemUse 0x0943 | ..., the point (+0x6D10) |

All three call 0x1403988d0 first, which makes the client's own spell object for the press, so each
expects ServerSpellConfirmCast (docs/research/2026-10-14-spell-lifecycle.md, #393).

**Layouts.** 0x140093f80 packs ClientCastObjectiveAbility: u32, 18 bits, u32, then 0x1400a89e0, which
writes three floats with 0x14006bd80: 178 bits, 23 bytes (the log's size). 0x140093950 packs
ClientMoveToCast: u32, u16, three floats (144 bits). `oracle.py --pack` runs both pack functions under
emulation, and our readers decode their output (`test/client_oracle/client_cast_packets_test.exs`).
NexusForever has both messages (`ClientCastObjectiveAbility.Position`, `ClientMoveToCast.MoveToPosition`)
and no handler for either.

## Where the client draws the cast

* ServerSpellStart's FieldPosition (struct +0x1C, copied to the spell's +0x160 by 0x1405a51a0) and
  ServerSpellConfirmCast's Position (struct +0xC, the same field via 0x1405a4e60) are the spell's field
  position. ServerSpellGo's PrimaryDestination is stored at +0x180. No reader of +0x180 was found in the
  spell code.
* Telegraphs (0x140541130). The client groups a spell's TelegraphDamage rows by targetTypeFlags
  (index built in 0x140562560) and places each group through 0x140543630 in a mode: mode 0 is attached to
  the caster; mode 1 is the target-placed rows (targetTypeFlags 0x2); mode 3 is at the field position;
  mode 4 is at the server's TelegraphPositions. For a spell of targetType 4 (or 7, 8), mode 1 takes its
  rotation from the primary target and keeps the spell's field position (+0x160) as the shape's position.
  Fear Fetish's circles (Spell4Telegraph 11182 and 4790, 5 m, targetTypeFlags 0x2) are therefore drawn
  at FieldPosition. That was the caster's position, which matches the report: the circle jumped back to
  the player.
* Field visuals (0x140546e60): a Spell4Visual with targetFlags 0x8 is created at +0x160 with the yaw at
  +0x170. Fear Fetish's visual group (9688) has none, only the caster's VisualEffect 21308 (the throw).
* Missiles (0x140546060 -> 0x1405458e0 -> 0x140545760). Fear Fetish's Spell4ClientMissile 6558 (a water
  ball, targetFlags 2) flies from the caster to the units in the spell's target list. With no unit hit,
  no missile is drawn. Retail's positional unit at the point would have been one; we don't spawn it yet.

## What the server does now

* The three readers keep the point (`ground_position` in the cast request). The quest handler marks the
  objective press `confirm_cast`, as ClientCastSpell's handler does.
* `BezgelorWorld.Spell.Caster` uses the point only when the spell's targetType is 4
  (`BezgelorData.Store.spell4_target_type/1`, from the newly extracted Spell4TargetMechanics.json). The
  point is pulled back to within the range plus 5 m (designed). The cast's targetTypeFlags-0x2 telegraphs
  are placed and hit at the point. FieldPosition, the ConfirmCast Position and PrimaryDestination name
  the point. Its proxies at the caster or at no unit inherit the point.
* A ground cast aimed at no unit runs its Proxy rows aimed at the primary target once, at the point. This
  is designed: it stands in for the positional unit.

## Ground-targeted spells in reach

| Spell | Who | Data | State |
|---|---|---|---|
| 34610 Fear Fetish Mojo (6667, 10488) | quest ability | 5 m circles 11182/4790 at the point; Proxy 108390 (telegraph targets, up to 5) casts 46291 (Fluff + CCStateSet) on each | works: each Moodie in the circle is credited once (zone test) |
| 36528 GOOP Cannon (6975, 12855) | quest ability, multiphase, 1 s | Proxy 176863 aimed at the primary target -> 69964, its 5 m circle 2120 at the point (damage, CCStateSet, type 81) | the proxy now goes off at the point (designed stand-in) |
| 34168 Eldan EMP (6585, 10231) | quest ability, 2 s | Proxy 67199 at the primary target -> 34169, which has no telegraph; its targets come from Spell4AoeTargetConstraints 277 (360 degrees, 5 m, 3 targets, AoE TargetGroup 3353) | the proxy goes off at the point but hits nothing: AoE-constraint targeting is not built (follow-up) |
| 38860 Tether Mine (Stalker, level 12) | class ability | 5 m circles 1961/10894 at the caster, 1962 at the point; effect 106 at the primary target (the mine) | the cast now runs (ClientMoveToCast was unhandled before); the mine needs the positional unit (follow-up) |
| 39134 Voidspring (Spellslinger, level 14) | class ability | 10 m circle 2112 at the caster; Proxy 85646 at the primary target -> 39261 | the cast now runs; its Proxy goes off at the point |
| 33366 Mirage (Esper, level 16) | class ability | | outside levels 1-15 |

The other proxy-parent quests of 30e4f948: 6904 Flamethrower (39991) and 7829/7830 Fire Extinguisher
(40940) are targetType 2, a cone from the caster (telegraphs 4704 and 2520, targetTypeFlags 1). They are
not ground-targeted and are unchanged.

## Open

* The positional unit (Spell4Base creature2IdPositionalAoe) spawned at the point as the cast's primary
  target, so that primary-target effects (Tether Mine's 106, Fear Fetish's UnitPropertyModifier 108392)
  and missiles have a unit to reach.
* Spell4AoeTargetConstraints targeting for spells whose telegraph-target rows have no telegraph (Eldan
  EMP's 34169).
* Client testing: whether the circle, the throw and the Moodies' fear now show where the circle was
  placed. Bot runs prove the server side only.
