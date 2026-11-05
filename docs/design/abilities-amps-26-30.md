# Abilities and AMPs, levels 26 to 30

What a character of each class gets at levels 26 to 30, what the server grants and runs, which AMPs it can take at the
power of each level, and the gaps. Written for milestone 2 (`docs/community/roadmap.json`, band `16-30`), as the third
chunk after `docs/design/abilities-amps-15-20.md` and `docs/design/abilities-amps-20-25.md` (same method, same
helpers). The AMP tables come from the data through `scripts/survey_abilities_amps_26_30.exs` (re-run it to refresh
them); the behaviour was checked over the real wire session by `apps/bezgelor_world/test/e2e/amps_abilities_26_30_test.exs`.

## Summary

* **No class gains an ability at levels 26 to 30.** `SpellLevel` has no row for any of the six classes at those levels
  (the last rows are at level 24 for the ungated abilities, level 16 for the three AMP-gated ones). So there is
  nothing to grant, and none was missed: the server grants the same ability list at 30 as at 25. This is pinned in
  `test/ability/amps_abilities_26_30_data_test.exs`. What the band adds is power, tier points and one tier index.
* **The level 29 pair works end to end.** AMP power is 23 at level 26 and one more per level (27 at level 30); ability tier
  points are 17 to 21. A pair of the three AMP-gated abilities costs 26 power (the same for every pair of every class),
  which is level 29's power. Over the wire, for all six classes in both factions (12 tests): at level 28 (power 25) the
  pair's set is refused and the old list comes back; at level 29 it is accepted, two abilities arrive (two
  `ServerItemAdd`) and sit in the zone's ability list, all three together (39 power, level 42) stay refused; at level 30
  both gated abilities are cast at a yeti and every cast started (2 casts per test, 24 in all).
* **Tier index 6 opens at level 30** (`Spell4TierRequirements`: 2 at 10, 3 at 15, 4 at 20, 5 at 25, 6 at 30). The
  request the client's action set builder sends refuses tier 6 at level 29 and holds it at 30, for one six-tier ability
  of every class (`test/ability/tiers_26_30_test.exs`, a unit test of `Loadout`, not a wire test).
* **AMP sets.** At every level of the band a set spending exactly the level's power is accepted with its augment spells
  on the player, a set one power over is refused (the wire test does this at 26, 27, 28, 29 and 30).
* **Real bugs found: none.** The band's wire session passed on the first run. See "Not checked" and the owner
  decisions for what is still open.
* **Roadmap wording.** The file is public and was not edited. Proposal for the band challenge and the item note: "Class
  abilities for levels 16 to 30 are built and tested for all six classes (levels 26 to 30 add no new class ability; the
  first pair of AMP-gated abilities can be taken at level 29); the effects of the AMPs that change other spells
  (ModifySpell) are not yet applied."

## What was checked, and how

Power and points:

| Level | AMP power | Tier points | Tier index opened |
|---|---|---|---|
| 26 | 23 | 17 | none |
| 27 | 24 | 18 | none |
| 28 | 25 | 19 | none |
| 29 | 26 | 20 | none |
| 30 | 27 | 21 | 6 |

`apps/bezgelor_world/test/e2e/amps_abilities_26_30_test.exs` (tagged `:sweep` and `:database`; run with
`mix test test/e2e/amps_abilities_26_30_test.exs --include sweep` from `apps/bezgelor_world`) has 12 tests, one per
class and faction (Exile and Dominion; Human for both). Each logs a level 25 character in (16 tier points) and raises
it with the `character level` command to 26, 27, 28, 29 and 30, so the level-up path runs once per level. The character
has the level's power only, no bonus power. In each test:

| Level | What is checked |
|---|---|
| 26, 27 | `ServerAbilityPoints` is the level's points (17, 18), a `ServerAmpPowerUpdate`, no `ServerItemAdd` or `ServerSpellUpdate` (nothing new). The set grown to exactly the level's power (23, 24) is accepted, free, with its augment spells on the player; one power over is refused. |
| 28 | Points 19, nothing new. The set grown to 25 is accepted, one over refused. The pair of gate AMPs (26 power) is committed and refused: the AMP list sent back is the old set, no ability arrives, the zone's state is unchanged. |
| 29 | Points 20. The pair is committed and accepted (it replaces the level's filler set; the test only checks the credits did not rise, not the respec price): two `ServerItemAdd`, both abilities in the zone's list; the set cannot grow (26 of 26), one over is refused; the triple (39 power) is refused. |
| 30 | Points 21. The pair's set grown to exactly 27 is accepted, one over refused. Both gated abilities are cast at a yeti with full resources: all started. |

At every step the zone's ability list (without empty slots) equals `AbilityPackets.abilities/2` for the level and the
active AMPs, and a gated ability is in it exactly when its AMP is in the set. Run: 12 tests, 0 failures, 559 seconds.

Data tests (default suite, no process): `test/ability/amps_abilities_26_30_data_test.exs` pins power and points per level,
the absence of SpellLevel rows at 26 to 30 (and that the granted list at each level of the band equals level 25's), that
the gated abilities are granted only with their AMP, and that the pair costs 26 (refused by `Amps.validate/2` at level 28,
legal at 29) and the triple 39 (level 42), for every class. `test/ability/tiers_26_30_test.exs` pins tier index 6
at level 30.

Not checked here: spending ability tier points over the wire (the unit test above stands in; the wire `ClientActionSet`
path with tiers was not driven for 26 to 30); set switching and a relog at each level; the bot-side `ServerAmpList`
read-back; the values the AMP property modifiers produce; whether an effect does what retail's did (a cast "started"
means the server accepted and began the spell, not that the effects are right); AMPs outside the helper's reach (the
"takeable" counts are a lower bound, as in `abilities-amps-20-25.md`); the third gated ability's cast at level 29 or 30
(only two fit, the third is untestable until level 42).

## Per class

No class has SpellLevel rows in the band, so there are no ability tables. "Cast" below is the pair the test took at
level 29 and cast at level 30 (the first two gated abilities of the class in table order). Takeable counts are the same
at levels 26 to 30 as at level 20: every AMP the search builds a set for costs at most 17.

| Class | New abilities 26 to 30 | Pair taken at 29 and cast at 30 | AMPs takeable (of 460) | with augment spell | unhandled row | no legal set found |
|---|---|---|---|---|---|---|
| Warrior (1) | none | Power Link + Tremor (AMPs 98, 40) | 289 | 201 | 11 | 171 |
| Engineer (2) | none | Target Acquisition + Disruptive Module (424, 520) | 293 | 205 | 9 | 167 |
| Esper (3) | none | Spectral Swarm + Mirage (940, 941) | 291 | 203 | 10 | 169 |
| Medic (4) | none | Annihilation + Rejuvenator (643, 675) | 289 | 201 | 9 | 171 |
| Stalker (5) | none | Bloodthirst + Clone (939, 937) | 295 | 207 | 10 | 165 |
| Spellslinger (7) | none | Assassinate + Healing Torrent (196, 470) | 294 | 206 | 10 | 166 |

Third gated ability per class (needs level 42): Bolstering Strike (66), Repairbot (552), Fixation (942), Protection
Probes (708), Amplification Spike (938), Void Pact (254). Every gate AMP is ring 3 and costs 13 with its ring openers.
Any two of the three cost 26 in every class.

### AMPs a level 30 character can take whose augment spell has an effect row the server does not run

Unchanged from level 20 (the extra power adds none). Common to all six classes: Healing Cloak I to III (211, 212,
213; type 55), Toughness I to III (401, 402, 403; type 56), Efficiency I to III (852, 853, 854; type 55). Only some
classes: Warrior To the Pain (71; 121) and Can't Stop, Won't Stop (104; 56); Esper Cheat Death (409; 121); Stalker Last
Stand (822; 121); Spellslinger Homeward Bound (926; 121). Effect names: 55 ModifySpell, 56 ModifySpellEffect, 121
DelayDeath. The server ignores these rows, so taking such an AMP spends power and shows the aura but changes no spell.
This is a gap carried over from the earlier chunks; the band adds none.

## Owner decisions

1. **Are levels 26 to 30 "done" with no new abilities?** The client data says the class ability lists stop at level 24
   (ungated) and 16 (gated); nothing was found to build. If retail granted something else here (a spec ability, an
   innate, a tier-6 upgrade being the "ability" of level 30), it is not in `SpellLevel`.
   * Accept: the band is power, points and the level 30 tier only (what is built and tested).
   * Look at the tier-6 spells' own rows (Spell4 tier 6 effects) for gaps in the next chunk.
   * Compare against a retail ground-truth page for levels 26 to 30 before closing.
2. **Wire-test tier spending.** The tier 6 check is a unit test of `Loadout`. A wire test would need the
   `ClientActionSet` commit path driven by the test client.
   * Add it to this chunk's sweep (about 20 more lines, one more minute per class).
   * Leave it to the LAS / action set chunk.
3. **The ModifySpell family (55, 56, 121)** is still not run: 9 to 11 takeable AMPs per class change nothing.
   * Implement 55 / 56 now (largest group, 9 AMPs per class).
   * Leave and word the roadmap as proposed above.

## Rerunning

```bash
cd apps/bezgelor_world
MIX_ENV=test mix run ../../scripts/survey_abilities_amps_26_30.exs      # the AMP tables above
mix test test/ability/amps_abilities_26_30_data_test.exs test/ability/tiers_26_30_test.exs
mix test test/e2e/amps_abilities_26_30_test.exs --include sweep         # the wire session, 12 tests
```

## Sources

* `SpellLevel`, `Prerequisite` (type 227), `EldanAugmentation`, `EldanAugmentationCategory`, `GameFormula` 942 and
  1190, `XpPerLevel`, `Spell4TierRequirements`: the tables read through `BezgelorData.Store`, `Amps` and `Abilities`.
* "Least power found" is a greedy set (`BezgelorWorld.AmpWire.cheapest_set/2`) checked by `Amps.validate/2`: an upper
  bound on the least power a legal set holding the AMP(s) costs.
