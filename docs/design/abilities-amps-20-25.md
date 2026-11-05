# Abilities and AMPs, levels 20 to 25

What a character of each class gets at levels 21 to 25, what the server grants and runs, which AMPs it can take at the
power of each level, and the gaps. Written for milestone 2 (`docs/community/roadmap.json`, band `16-30`), as the
second chunk after `docs/design/abilities-amps-15-20.md` (same method, same helpers). The numbers come from the data
through `scripts/survey_abilities_amps_20_25.exs` (re-run it to refresh the tables below); the behaviour was checked
over the real wire session by `apps/bezgelor_world/test/e2e/amps_abilities_20_25_test.exs`.

## Summary

* **Built.** Every class gets 4 SpellLevel abilities in the band: two at level 22 and two at level 24, none gated, none
  at 21, 23 or 25. The server grants each at its level (24 abilities over six classes). All 24 were cast over the wire at
  level 25, in both factions (48 casts), together with the AMP-gated ability the character held, and every cast started.
* **Power and points.** AMP power is 17 at level 20, then 18, 19, 20, 21, 22 at levels 21 to 25 (7 at level 10, one more
  per level, GameFormula 942). Ability tier points are 11 at level 20, then 12 to 16. Both match the numbers pinned in
  section 8 of `docs/plans/2026-11-01-amp-per-class-tests.md`.
* **AMP sets.** At every level a set of AMPs spending exactly the level's power was accepted over the wire with its
  lasting augment spells on the player, and a set one power over was refused.
* **The gate AMPs are still one at a time.** Each costs 13 power with its ring openers. The cheapest pair found costs 26
  (the same for every pair in every class), which a character has at level 29, and all three cost 39, level 42. At
  level 25 (power 22) a character holds one gated ability and has 9 power left. The three gated abilities do not become
  combinable in this band; the first level where two fit is 29. Whether retail's costs were the same was not verified.
* **Gaps.** None of the 24 abilities of the band has an effect row the server does not run. Field Probes (Medic, level
  24) has a type 17 row that the coverage check calls `visual` (as Bum Rush and Ricochet at level 20 do): the visual part
  is handled. Effect types 55 (ModifySpell), 56 (ModifySpellEffect) and 121 (DelayDeath) are still not run, so the same
  nine AMPs (Healing Cloak, Toughness and Efficiency, I to III) plus one or two at power 17 (list below) are taken
  without their effect, in every class. The band adds none.
* **Takeable AMPs do not grow with power.** The tables below show the same count at levels 20 to 25. Every AMP the
  search builds a set for costs at most 17, so power 18 to 22 only adds room. The other 165 to 171 per class have no
  set from the helper (`invalid_series`, `locked_category_tier`, `locked_inlaid`: a series or ring condition, or an
  inlaid item, not power; checked for the Warrior). So "takeable" is a lower bound, and whether those AMPs can be taken
  in play is not settled by this search.
* **Roadmap wording.** The file is public and was not edited. Proposal for the band challenge and the item note: "Class
  abilities for levels 16 to 25 are built and tested for all six classes; the effects of the AMPs that change other
  spells (ModifySpell) are not yet applied, and levels 26 to 30 have not been tested level by level."

## What was checked, and how

Power and points:

| Level | AMP power | Tier points |
|---|---|---|
| 20 | 17 | 11 |
| 21 | 18 | 12 |
| 22 | 19 | 13 |
| 23 | 20 | 14 |
| 24 | 21 | 15 |
| 25 | 22 | 16 |

`apps/bezgelor_world/test/e2e/amps_abilities_20_25_test.exs` (tagged `:sweep` and `:database`; run with
`mix test test/e2e/amps_abilities_20_25_test.exs --include sweep` from `apps/bezgelor_world`) has 12 tests, one per
class and faction (Exile and Dominion; Human for both). Each logs a level 20 character in, then raises it with the
`character level` command to 21, 22, 23, 24 and 25, so the level-up path runs once per level. The character has the
level's power only, no bonus power. In each test:

| Level | What is checked |
|---|---|
| 20 | `ServerAbilityPoints` is 11 of 11. The first gate AMP's set (13 power) is committed with `ClientCommitAmpSpec`: accepted, the gated ability arrives (one `ServerItemAdd`). The set grown to exactly 17 power is accepted, free of charge, with the augment spells on the player; one power over is refused (the client is sent the old list). |
| 21 | Points 12 of 12, a `ServerAmpPowerUpdate` (bonus power 0, so the client computes 18). No ability is added. The set grown to exactly 18 is accepted, one over refused. |
| 22 | Points 13 of 13. The level's two abilities arrive (`ServerItemAdd` and `ServerSpellUpdate` each, appended to the zone's list). The set grown to exactly 19 is accepted, one over refused. |
| 23 | Points 14 of 14. The second gate AMP's set replaces the first: one `ServerItemDelete`, one `ServerItemAdd`, the first ability's slot is empty in the zone's list (a tombstone). The set grown to exactly 20 is accepted, one over refused. |
| 24 | Points 15 of 15. The level's two abilities arrive after the empty slot, which stays empty. The third gate AMP replaces the second. The set grown to exactly 21 is accepted, one over refused. |
| 25 | Points 16 of 16. A Full respec is charged `Abilities.respec_price(:power, 25, power)`, takes the gated ability out (`ServerItemDelete`) and the augment spells leave the player. The first gate AMP is taken again (one `ServerItemAdd`) and the set grown to exactly 22 is accepted, one over refused. Then the 4 abilities of levels 22 and 24 and the gated one are cast at a yeti with full resources: all started. |

At every step the zone's ability list (without empty slots) equals `AbilityPackets.abilities/2` for the level and the
active AMPs, and a gated ability is in it exactly when its AMP is in the set. Run: 12 tests, 0 failures, 865 seconds.

`apps/bezgelor_world/test/ability/amps_abilities_20_25_data_test.exs` (default suite, no process) pins the same numbers
from the data: power and points per level, the abilities per level (2 at 22, 2 at 24, none at 21, 23 and 25, none
gated, for each class), the gated abilities (granted only with their AMP at every level 20 to 25, each set fitting
all of them), and the cost of the pairs (26) and of all three gate AMPs (39) against the power of level 25.

Not checked here: spending ability tier points; set switching and a relog at each level; the bot-side `ServerAmpList`
read-back; the values the AMP property modifiers produce; whether an effect does what retail's did (a cast "started"
means the server accepted and began the spell, not that the effects are right); AMPs outside the helper's reach (above).

## Per class

Tables are generated by the survey script. "Granted" means `AbilityPackets.abilities/2` returns the ability in the
spell book at its level. "Castable" means a cast over the wire started (`ServerSpellStart` or `ServerSpellConfirmCast`),
at level 25 by the new test. The gate AMPs (level 16 abilities) were cast by the previous chunk and again at level 25;
see `docs/design/abilities-amps-15-20.md` for their rows.

### Warrior (class 1)

Abilities of the SpellLevel rows at levels 21 to 25 (two each at 22 and 24, none at 21, 23 or 25; the level 20 pair is the previous chunk's):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 22 | Ripsaw (70016) | yes, at the level | yes (started at 25) | none |
| 22 | Tether Bolt (49557) | yes, at the level | yes (started at 25) | none |
| 24 | Augmented Blade (46935) | yes, at the level | yes (started at 25) | none |
| 24 | Sentinel (54395) | yes, at the level | yes (started at 25) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 20 | 17 | 289 | 201 | 11 |
| 21 | 18 | 289 | 201 | 11 |
| 22 | 19 | 289 | 201 | 11 |
| 23 | 20 | 289 | 201 | 11 |
| 24 | 21 | 289 | 201 | 11 |
| 25 | 22 | 289 | 201 | 11 |

Not takeable at power 22: 171 with no legal set found (17 of the catalog need an inlaid item), 0 whose cheapest set found costs more than 22.

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 98 | Power Link | 3 | 13 | 16 |
| 40 | Tremor | 3 | 13 | 16 |
| 66 | Bolstering Strike | 3 | 13 | 16 |

* Power Link + Tremor: 26, first level it fits 29
* Tremor + Bolstering Strike: 26, first level it fits 29
* Power Link + Bolstering Strike: 26, first level it fits 29

All 3 gate AMPs together: least power found 39, first level it fits 42.

### Engineer (class 2)

Abilities of the SpellLevel rows at levels 21 to 25 (two each at 22 and 24, none at 21, 23 or 25; the level 20 pair is the previous chunk's):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 22 | Energy Auger (34426) | yes, at the level | yes (started at 25) | none |
| 22 | Diminisherbot (42833) | yes, at the level | yes (started at 25) | none |
| 24 | Unstable Anomaly (34669) | yes, at the level | yes (started at 25) | none |
| 24 | Shock Pulse (42585) | yes, at the level | yes (started at 25) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 20 | 17 | 293 | 205 | 9 |
| 21 | 18 | 293 | 205 | 9 |
| 22 | 19 | 293 | 205 | 9 |
| 23 | 20 | 293 | 205 | 9 |
| 24 | 21 | 293 | 205 | 9 |
| 25 | 22 | 293 | 205 | 9 |

Not takeable at power 22: 167 with no legal set found (17 of the catalog need an inlaid item), 0 whose cheapest set found costs more than 22.

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 424 | Target Acquisition | 3 | 13 | 16 |
| 520 | Disruptive Module | 3 | 13 | 16 |
| 552 | Repairbot | 3 | 13 | 16 |

* Target Acquisition + Disruptive Module: 26, first level it fits 29
* Disruptive Module + Repairbot: 26, first level it fits 29
* Target Acquisition + Repairbot: 26, first level it fits 29

All 3 gate AMPs together: least power found 39, first level it fits 42.

### Esper (class 3)

Abilities of the SpellLevel rows at levels 21 to 25 (two each at 22 and 24, none at 21, 23 or 25; the level 20 pair is the previous chunk's):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 22 | Shockwave (32819) | yes, at the level | yes (started at 25) | none |
| 22 | Illusionary Blades (43568) | yes, at the level | yes (started at 25) | none |
| 24 | Warden (33392) | yes, at the level | yes (started at 25) | none |
| 24 | Meditate (32818) | yes, at the level | yes (started at 25) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 20 | 17 | 291 | 203 | 10 |
| 21 | 18 | 291 | 203 | 10 |
| 22 | 19 | 291 | 203 | 10 |
| 23 | 20 | 291 | 203 | 10 |
| 24 | 21 | 291 | 203 | 10 |
| 25 | 22 | 291 | 203 | 10 |

Not takeable at power 22: 169 with no legal set found (17 of the catalog need an inlaid item), 0 whose cheapest set found costs more than 22.

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 940 | Spectral Swarm | 3 | 13 | 16 |
| 941 | Mirage | 3 | 13 | 16 |
| 942 | Fixation | 3 | 13 | 16 |

* Spectral Swarm + Mirage: 26, first level it fits 29
* Mirage + Fixation: 26, first level it fits 29
* Spectral Swarm + Fixation: 26, first level it fits 29

All 3 gate AMPs together: least power found 39, first level it fits 42.

### Medic (class 4)

Abilities of the SpellLevel rows at levels 21 to 25 (two each at 22 and 24, none at 21, 23 or 25; the level 20 pair is the previous chunk's):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 22 | Dematerialize (41539) | yes, at the level | yes (started at 25) | none |
| 22 | Empowering Probes (41533) | yes, at the level | yes (started at 25) | none |
| 24 | Field Probes (41398) | yes, at the level | yes (started at 25) | none |
| 24 | Extricate (42241) | yes, at the level | yes (started at 25) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 20 | 17 | 289 | 201 | 9 |
| 21 | 18 | 289 | 201 | 9 |
| 22 | 19 | 289 | 201 | 9 |
| 23 | 20 | 289 | 201 | 9 |
| 24 | 21 | 289 | 201 | 9 |
| 25 | 22 | 289 | 201 | 9 |

Not takeable at power 22: 171 with no legal set found (17 of the catalog need an inlaid item), 0 whose cheapest set found costs more than 22.

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 643 | Annihilation | 3 | 13 | 16 |
| 675 | Rejuvenator | 3 | 13 | 16 |
| 708 | Protection Probes | 3 | 13 | 16 |

* Annihilation + Rejuvenator: 26, first level it fits 29
* Rejuvenator + Protection Probes: 26, first level it fits 29
* Annihilation + Protection Probes: 26, first level it fits 29

All 3 gate AMPs together: least power found 39, first level it fits 42.

### Stalker (class 5)

Abilities of the SpellLevel rows at levels 21 to 25 (two each at 22 and 24, none at 21, 23 or 25; the level 20 pair is the previous chunk's):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 22 | Concussive Kicks (39671) | yes, at the level | yes (started at 25) | none |
| 22 | Reaver (39371) | yes, at the level | yes (started at 25) | none |
| 24 | Preparation (50184) | yes, at the level | yes (started at 25) | none |
| 24 | Nano Dart (39581) | yes, at the level | yes (started at 25) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 20 | 17 | 295 | 207 | 10 |
| 21 | 18 | 295 | 207 | 10 |
| 22 | 19 | 295 | 207 | 10 |
| 23 | 20 | 295 | 207 | 10 |
| 24 | 21 | 295 | 207 | 10 |
| 25 | 22 | 295 | 207 | 10 |

Not takeable at power 22: 165 with no legal set found (17 of the catalog need an inlaid item), 0 whose cheapest set found costs more than 22.

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 939 | Bloodthirst | 3 | 13 | 16 |
| 937 | Clone | 3 | 13 | 16 |
| 938 | Amplification Spike | 3 | 13 | 16 |

* Bloodthirst + Clone: 26, first level it fits 29
* Clone + Amplification Spike: 26, first level it fits 29
* Bloodthirst + Amplification Spike: 26, first level it fits 29

All 3 gate AMPs together: least power found 39, first level it fits 42.

### Spellslinger (class 7)

Abilities of the SpellLevel rows at levels 21 to 25 (two each at 22 and 24, none at 21, 23 or 25; the level 20 pair is the previous chunk's):

| Level | Ability (Spell4) | Granted | Castable | Gap reason |
|---|---|---|---|---|
| 22 | Affinity (39063) | yes, at the level | yes (started at 25) | none |
| 22 | Regenerative Pulse (39646) | yes, at the level | yes (started at 25) | none |
| 24 | Phase Shift (35170) | yes, at the level | yes (started at 25) | none |
| 24 | Arcane Missiles (43570) | yes, at the level | yes (started at 25) | none |

AMPs on offer, by the cheapest legal set found for each AMP of the class (power cost at most the level's power):

| Level | Power | AMPs takeable (of 460) | of those with an augment spell | whose augment has an unhandled row |
|---|---|---|---|---|
| 20 | 17 | 294 | 206 | 10 |
| 21 | 18 | 294 | 206 | 10 |
| 22 | 19 | 294 | 206 | 10 |
| 23 | 20 | 294 | 206 | 10 |
| 24 | 21 | 294 | 206 | 10 |
| 25 | 22 | 294 | 206 | 10 |

Not takeable at power 22: 166 with no legal set found (17 of the catalog need an inlaid item), 0 whose cheapest set found costs more than 22.

Gate AMPs:

| AMP | Name | Ring | Least power found | First level it fits |
|---|---|---|---|---|
| 196 | Assassinate | 3 | 13 | 16 |
| 470 | Healing Torrent | 3 | 13 | 16 |
| 254 | Void Pact | 3 | 13 | 16 |

* Assassinate + Healing Torrent: 26, first level it fits 29
* Healing Torrent + Void Pact: 26, first level it fits 29
* Assassinate + Void Pact: 26, first level it fits 29

All 3 gate AMPs together: least power found 39, first level it fits 42.

### AMPs a level 25 character can take whose augment spell has an effect row the server does not run

Unchanged from level 20: the power of 18 to 22 adds none. Common to all six classes:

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

Effect names: 55 ModifySpell, 56 ModifySpellEffect, 121 DelayDeath. The server ignores these rows (it neither fakes nor
approximates them), so taking such an AMP spends power and shows the aura but changes no spell. No ability of levels 21
to 25 reaches a type 55, 56 or 121 row, directly or through a proxy.

## Rerunning

```bash
cd apps/bezgelor_world
MIX_ENV=test mix run ../../scripts/survey_abilities_amps_20_25.exs      # the tables above
mix test test/ability/amps_abilities_20_25_data_test.exs                # the numbers, default suite
mix test test/e2e/amps_abilities_20_25_test.exs --include sweep         # the wire session, 12 tests
```

## Sources

* `SpellLevel`, `Prerequisite` (type 227), `EldanAugmentation`, `EldanAugmentationCategory`, `GameFormula` 942 and
  1190, `XpPerLevel`: the tables read through `BezgelorData.Store`, `Amps` and `Abilities`.
* Effect verdicts: `BezgelorWorld.Spell.EffectCoverage.outcome/1` on the spell's `Spell4Effects` rows and those of the
  spells its Proxy (26) rows cast. Effect names: `apps/bezgelor_data/priv/semantics/spell_effects.json`.
* "Least power found" is a greedy set (`BezgelorWorld.AmpWire.cheapest_set/2`) checked by `Amps.validate/2`: an upper
  bound on the least power a legal set holding the AMP(s) costs. The AMPs-on-offer counts use the same bound per AMP.
