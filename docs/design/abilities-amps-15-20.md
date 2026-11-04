# Abilities and AMPs, levels 15 to 20

What a character of each class gets at levels 16 to 20, what the server grants and runs, which AMPs it can take at the
power of each level, and the gaps. Written for milestone 2 (`docs/community/roadmap.json`, band `16-30`). The numbers
come from the data through `scripts/survey_abilities_amps_15_20.exs` (re-run it to refresh the tables below); the
behaviour was checked over the real wire session by `apps/bezgelor_world/test/e2e/amps_abilities_15_20_test.exs`.

## Summary

* **Built.** Every class gets 7 SpellLevel abilities in the band: three at level 16 that an AMP gates, two at level 18
  and two at level 20 that need nothing. The server grants the four ungated ones at their level and the three gated
  ones while the AMP is in the active action set. All 42 were cast over the wire (the four ungated and the first gate AMP's
  ability of each class at level 20, in both factions; the other two gated abilities of each class at level 25) and
  every cast started.
* **Power and points.** AMP power is 12 at level 15, then 13, 14, 15, 16, 17 at levels 16 to 20 (7 at level 10, one more
  per level, GameFormula 942). Ability tier points are 6 at level 15, then 7 to 11 (one per level from level 10).
* **The gate AMPs are expensive.** Each of the 18 gate AMPs is a ring 3 AMP. The cheapest legal set found for any one of
  them costs exactly 13 power (11 on rings 1 and 2 to open ring 3, plus the AMP), so level 16 is the first level it
  fits, and it uses all the power of that level. The three AMPs of a class do not share their ring openers: the cheapest
  set found for all three costs 39 power, which a character has at level 42. In the band a character holds one
  of its three gated abilities at a time. Whether retail behaves the same was not verified.
* **Gaps.** Effect types 55 (ModifySpell), 56 (ModifySpellEffect) and 121 (DelayDeath) are not run. Nine AMPs (Healing Cloak,
  Toughness and Efficiency, I to III) are affected in every class, and one or two more at power 17 in four classes (list below). Two
  granted abilities (Esper Mental Boon at level 18, Mending Banner at level 20) contain type 55 rows through their
  proxy spells. Their casts start; the modifications do not apply.
* **Roadmap wording.** `docs/community/roadmap.json` says "Class abilities past level 15 are not yet built." for the
  band and, on the "Class abilities for levels 16 to 30" item, "Abilities past level 15 are not yet built." That is
  out of date for levels 16 to 20 (evidence below). The file is public and was not edited. Proposal for the band
  challenge and the item note: "Class abilities for levels 16 to 20 are built and tested for all six classes; the
  effects of the AMPs that change other spells (ModifySpell) are not yet applied, and levels 21 to 30 have not been
  tested level by level."

## What was checked, and how

Power and points (A and B of the plan):

| Level | AMP power | Tier points |
|---|---|---|
| 15 | 12 | 6 |
| 16 | 13 | 7 |
| 17 | 14 | 8 |
| 18 | 15 | 9 |
| 19 | 16 | 10 |
| 20 | 17 | 11 |

`apps/bezgelor_world/test/e2e/amps_abilities_15_20_test.exs` (tagged `:sweep` and `:database`; run with
`mix test test/e2e/amps_abilities_15_20_test.exs --include sweep` from `apps/bezgelor_world`) has 12 tests, one per
class and faction (Exile and Dominion; the race is Human for both, as in the other class tests). Each logs a level 15
character in, then raises it with the `character level N` command to 16, 17, 18, 19 and 20, so the level-up path
runs once per level. The character has the level's power only, no bonus power. In each test:

| Level | What is checked |
|---|---|
| 15 | `ServerAbilityPoints` is 6 of 6. A set of AMPs spending exactly 12 power is committed with `ClientCommitAmpSpec`: accepted, nothing charged, the AMPs are in the zone's action set, and every augment spell with a lasting property modifier (effect type 0x0B) is on the player. A set one power over is refused (the client is sent the old list). The ring 3 gate AMP's set (13 power) is refused. One AMP is respecced (`ClientRespecAmps` single) and charged `Abilities.respec_price(:single, 15, power)`. |
| 16 | Points 7 of 7 and a `ServerAmpPowerUpdate` (bonus power 0, so the client computes 13). No ability is added. The first gate AMP's set (exactly 13) is accepted, the old picks are charged at the Full price on the power removed, and the gated ability arrives (one `ServerItemAdd`, one `ServerSpellUpdate`, in the zone's list). |
| 17 | Points 8 of 8, no new ability. The second gate AMP is committed in place of the first: one `ServerItemDelete`, one `ServerItemAdd`, the first ability's slot is empty in the zone's list (a tombstone) and the new one is appended. |
| 18 | Points 9 of 9. The level's two abilities arrive (`ServerItemAdd` and `ServerSpellUpdate` each) after the empty slot, which stays empty. The third gate AMP replaces the second. |
| 19 | Points 10 of 10, no new ability. A Full respec is charged `respec_price(:power, 19, power)`, takes the gated ability out (`ServerItemDelete`), and the augment spells leave the player. |
| 20 | Points 11 of 11. The level's two abilities arrive. A set of the first gate AMP plus other AMPs that spends exactly 17 is accepted, the gated ability comes back in a new slot, a set one power over is refused. Then the 4 ungated abilities and the gated one are cast at a yeti with full resources: all started. |

At every step the zone's ability list (without empty slots) equals `AbilityPackets.abilities/2` for the level and the
active AMPs, and a gated ability is in it exactly when its AMP is in the set. Run: 12 tests, 0 failures, 765 seconds.

`apps/bezgelor_world/test/ability/amps_abilities_15_20_data_test.exs` (default suite, no process) pins the same numbers
from the data: power and points per level, the abilities per level (3 gated at 16, 2 at 18, 2 at 20, none at 17 and 19,
for each class), the gate (granted only with its AMP and only from level 16), and the cost of the gate AMPs (13 each,
not affordable at 15, more than level 20's power together).

Not checked here: spending ability tier points above the level 15 Warrior case in `e2e/ability_session_test.exs`;
set switching and a relog at each level (plan unit 8); the bot-side `ServerAmpList` read-back (unit 9); the values
the AMP property modifiers produce; whether an effect does what retail's did (a cast "started" means the server
accepted and began the spell, not that the effects are right).

## Per class

Tables are generated by the survey script. "Granted" means `AbilityPackets.abilities/2` returns the ability in the
spell book. "Castable" means a cast over the wire started (`ServerSpellStart` or `ServerSpellConfirmCast`). Gate
AMP casts: the first gate AMP of each class was cast at level 20 by the new test; all three, at level 25 with 100 bonus power
to open the rings, by `e2e/class_abilities_16_25_test.exs`.

### Warrior (class 1)

Abilities of the SpellLevel rows at levels 16 to 20 (none at 15, 17 or 19):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 16 | Power Link (53599) | yes, while AMP 98 Power Link is in the active set (from level 16) | yes (started at 20, AMP taken) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Tremor (36227) | yes, while AMP 40 Tremor is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Bolstering Strike (32345) | yes, while AMP 66 Bolstering Strike is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 18 | Unstoppable Force (30568) | yes, at the level | yes (started at 20) | none |
| 18 | Expulsion (47214) | yes, at the level | yes (started at 20) | none |
| 20 | Smackdown (57978) | yes, at the level | yes (started at 20) | none |
| 20 | Bum Rush (59080) | yes, at the level | yes (started at 20) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 15 | 12 | 259 | 181 | 9 |
| 16 | 13 | 275 | 192 | 9 |
| 17 | 14 | 279 | 194 | 9 |
| 18 | 15 | 283 | 195 | 9 |
| 19 | 16 | 283 | 195 | 9 |
| 20 | 17 | 289 | 201 | 11 |

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 98 | Power Link | 3 | 13 | 16 |
| 40 | Tremor | 3 | 13 | 16 |
| 66 | Bolstering Strike | 3 | 13 | 16 |

All 3 gate AMPs together: least power found 39, first level it fits 42.

### Engineer (class 2)

Abilities of the SpellLevel rows at levels 16 to 20 (none at 15, 17 or 19):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 16 | Target Acquisition (38036) | yes, while AMP 424 Target Acquisition is in the active set (from level 16) | yes (started at 20, AMP taken) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Disruptive Module (41815) | yes, while AMP 520 Disruptive Module is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Repairbot (42810) | yes, while AMP 552 Repairbot is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 18 | Shatter Impairment (42803) | yes, at the level | yes (started at 20) | none |
| 18 | Thresher (52133) | yes, at the level | yes (started at 20) | none |
| 20 | Ricochet (41429) | yes, at the level | yes (started at 20) | none |
| 20 | Recursive Matrix (42572) | yes, at the level | yes (started at 20) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 15 | 12 | 263 | 185 | 9 |
| 16 | 13 | 279 | 196 | 9 |
| 17 | 14 | 283 | 198 | 9 |
| 18 | 15 | 287 | 199 | 9 |
| 19 | 16 | 287 | 199 | 9 |
| 20 | 17 | 293 | 205 | 9 |

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 424 | Target Acquisition | 3 | 13 | 16 |
| 520 | Disruptive Module | 3 | 13 | 16 |
| 552 | Repairbot | 3 | 13 | 16 |

All 3 gate AMPs together: least power found 39, first level it fits 42.

### Esper (class 3)

Abilities of the SpellLevel rows at levels 16 to 20 (none at 15, 17 or 19):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 16 | Spectral Swarm (36200) | yes, while AMP 940 Spectral Swarm is in the active set (from level 16) | yes (started at 20, AMP taken) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Mirage (33366) | yes, while AMP 941 Mirage is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Fixation (33272) | yes, while AMP 942 Fixation is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 18 | Mental Boon (33257) | yes, at the level | yes (started at 20) | effect type 55 (ModifySpell, through a proxy) runs nothing |
| 18 | Haunt (32943) | yes, at the level | yes (started at 20) | none |
| 20 | Catharsis (33270) | yes, at the level | yes (started at 20) | none |
| 20 | Mending Banner (33345) | yes, at the level | yes (started at 20) | effect type 55 (ModifySpell, through a proxy) runs nothing |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 15 | 12 | 261 | 183 | 9 |
| 16 | 13 | 277 | 194 | 9 |
| 17 | 14 | 281 | 196 | 9 |
| 18 | 15 | 285 | 197 | 9 |
| 19 | 16 | 285 | 197 | 9 |
| 20 | 17 | 291 | 203 | 10 |

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 940 | Spectral Swarm | 3 | 13 | 16 |
| 941 | Mirage | 3 | 13 | 16 |
| 942 | Fixation | 3 | 13 | 16 |

All 3 gate AMPs together: least power found 39, first level it fits 42.

### Medic (class 4)

Abilities of the SpellLevel rows at levels 16 to 20 (none at 15, 17 or 19):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 16 | Annihilation (42892) | yes, while AMP 643 Annihilation is in the active set (from level 16) | yes (started at 20, AMP taken) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Rejuvenator (40653) | yes, while AMP 675 Rejuvenator is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Protection Probes (41416) | yes, while AMP 708 Protection Probes is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 18 | Shield Surge (30354) | yes, at the level | yes (started at 20) | none |
| 18 | Antidote (41420) | yes, at the level | yes (started at 20) | none |
| 20 | Collider (70953) | yes, at the level | yes (started at 20) | none |
| 20 | Calm (41603) | yes, at the level | yes (started at 20) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 15 | 12 | 259 | 181 | 9 |
| 16 | 13 | 275 | 192 | 9 |
| 17 | 14 | 279 | 194 | 9 |
| 18 | 15 | 283 | 195 | 9 |
| 19 | 16 | 283 | 195 | 9 |
| 20 | 17 | 289 | 201 | 9 |

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 643 | Annihilation | 3 | 13 | 16 |
| 675 | Rejuvenator | 3 | 13 | 16 |
| 708 | Protection Probes | 3 | 13 | 16 |

All 3 gate AMPs together: least power found 39, first level it fits 42.

### Stalker (class 5)

Abilities of the SpellLevel rows at levels 16 to 20 (none at 15, 17 or 19):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 16 | Bloodthirst (39497) | yes, while AMP 939 Bloodthirst is in the active set (from level 16) | yes (started at 20, AMP taken) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Clone (38973) | yes, while AMP 937 Clone is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Amplification Spike (39642) | yes, while AMP 938 Amplification Spike is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 18 | Phlebotomize (38899) | yes, at the level | yes (started at 20) | none |
| 18 | Nano Field (39180) | yes, at the level | yes (started at 20) | none |
| 20 | Collapse (39372) | yes, at the level | yes (started at 20) | none |
| 20 | Stim Drone (39565) | yes, at the level | yes (started at 20) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 15 | 12 | 261 | 183 | 9 |
| 16 | 13 | 279 | 196 | 9 |
| 17 | 14 | 283 | 198 | 9 |
| 18 | 15 | 287 | 199 | 9 |
| 19 | 16 | 289 | 201 | 9 |
| 20 | 17 | 295 | 207 | 10 |

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 939 | Bloodthirst | 3 | 13 | 16 |
| 937 | Clone | 3 | 13 | 16 |
| 938 | Amplification Spike | 3 | 13 | 16 |

All 3 gate AMPs together: least power found 39, first level it fits 42.

### Spellslinger (class 7)

Abilities of the SpellLevel rows at levels 16 to 20 (none at 15, 17 or 19):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 16 | Assassinate (38905) | yes, while AMP 196 Assassinate is in the active set (from level 16) | yes (started at 20, AMP taken) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Healing Torrent (39116) | yes, while AMP 470 Healing Torrent is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 16 | Void Pact (52233) | yes, while AMP 254 Void Pact is in the active set (from level 16) | yes (started at 25, survey) | ring 3 AMP, 13 power with the ring openers: not before level 16, one of the three at a time before level 42 |
| 18 | Purify (38881) | yes, at the level | yes (started at 20) | none |
| 18 | Sustain (43326) | yes, at the level | yes (started at 20) | none |
| 20 | Spatial Shift (30006) | yes, at the level | yes (started at 20) | none |
| 20 | True Shot (36052) | yes, at the level | yes (started at 20) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 15 | 12 | 262 | 184 | 9 |
| 16 | 13 | 278 | 195 | 9 |
| 17 | 14 | 282 | 197 | 9 |
| 18 | 15 | 286 | 198 | 9 |
| 19 | 16 | 286 | 198 | 9 |
| 20 | 17 | 294 | 206 | 10 |

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 196 | Assassinate | 3 | 13 | 16 |
| 470 | Healing Torrent | 3 | 13 | 16 |
| 254 | Void Pact | 3 | 13 | 16 |

All 3 gate AMPs together: least power found 39, first level it fits 42.

### AMPs a level 20 character can take whose augment spell has an effect row the server does not run

Common to all six classes:

| AMP | Name | Power | Effect type |
|---|---|---|---|
| 211 | Healing Cloak I | 1 | 55 |
| 212 | Healing Cloak II | 2 | 55 |
| 213 | Healing Cloak III | 4 | 55 |
| 401 | Toughness I | 1 | 56 |
| 402 | Toughness II | 2 | 56 |
| 403 | Toughness III | 4 | 56 |
| 852 | Efficiency I | 4 | 55 |
| 853 | Efficiency II | 5 | 55 |
| 854 | Efficiency III | 6 | 55 |

Only some classes:

| Class | AMP | Name | Power | Effect type |
|---|---|---|---|---|
| Warrior (class 1) | 71 | To the Pain | 17 | 121 |
| Warrior (class 1) | 104 | Can't Stop, Won't Stop | 17 | 56 |
| Esper (class 3) | 409 | Cheat Death | 17 | 121 |
| Stalker (class 5) | 822 | Last Stand | 17 | 121 |
| Spellslinger (class 7) | 926 | Homeward Bound | 17 | 121 |

## Rerunning

```bash
cd apps/bezgelor_world
MIX_ENV=test mix run ../../scripts/survey_abilities_amps_15_20.exs      # the tables above
mix test test/ability/amps_abilities_15_20_data_test.exs                # the numbers, default suite
mix test test/e2e/amps_abilities_15_20_test.exs --include sweep         # the wire session, 12 tests
```

## Sources

* `SpellLevel`, `Prerequisite` (type 227), `EldanAugmentation`, `EldanAugmentationCategory`, `GameFormula` 942 and
  1190, `XpPerLevel`: the tables read through `BezgelorData.Store`, `Amps` and `Abilities`.
* Effect verdicts: `BezgelorWorld.Spell.EffectCoverage.outcome/1` on the spell's `Spell4Effects` rows and those of the
  spells its Proxy (26) rows cast. Effect names: `apps/bezgelor_data/priv/semantics/spell_effects.json` (55
  ModifySpell, 56 ModifySpellEffect, 121 DelayDeath; what they do is not established there).
* Earlier surveys: `docs/research/2026-10-30-abilities-16-30.md` (levels 16 to 30 rows; its note that type 106
  SummonTrap is unhandled is out of date, `Zone.Traps` runs it), `docs/research/2026-10-11-amps.md`,
  `docs/plans/2026-11-01-amp-per-class-tests.md`.
* "Least power found" is a greedy set (`BezgelorWorld.AmpWire.cheapest_set/2`) checked by `Amps.validate/2`: an upper
  bound on the least power a legal set holding the AMP costs. The AMPs-on-offer counts use the same bound per AMP.
