# AMP tests per class, levels 1 to 30: scoping and plan (2026-11-01)

Tracker: owner's 2026-11-01 comment on bez-m2-band-a-hzvx, step (1): "test AMPs across all levels for each class,
awarded and working". Scoping only; no code is changed by this document.

## Headline

The AMP system is built and well covered at the unit and zone-process level. What is missing is a **per-class,
per-level sweep over the real wire session**. Nothing today walks levels 1 to 30 for each of the six classes, and
the day-one bot's `amps_taken` counter proves only that the server accepted a request, not that the AMP worked.
Proposal: one new ExUnit module over `TestClient` (the same shape as `class_abilities_16_25_test.exs`) that, per class,
steps the level with the GM `character level` path and checks each level, plus a cheap pure data test for the
per-level numbers. About **9 work units**, roughly 3 to 4 helper-days, a full run of about 10 to 15 minutes. No sb lease
is needed for the core check; a drill is useful only as a later bot-side smoke.

One correction up front: **"AMP points" are not stored or awarded as a counter.** The server awards *AMP power* by
formula from the level (below), and *ability tier points* separately. A test of "points awarded at level up" is a test
that the number the client is told (`ServerAmpPowerUpdate`, `ServerAbilityPoints`) equals the formula at each level.

## 1. How it works in this server

### 1.1 Power and points per level (data and formulas)

| Thing | Where | Rule |
|---|---|---|
| AMP power (the budget for taking AMPs) | `BezgelorData.Abilities.amp_power/2` (apps/bezgelor_data/lib/bezgelor_data/abilities.ex, ~l.204), GameFormula 942 | 0 below level 10; from 10: `base + trunc((level - 10) * perLevel) + bonus`, base 7 (dataint01), start 10 (dataint0). Level 10 = 7, 15 = 12, 30 = 27 (if perLevel is 1.0), 50 = 47. |
| Bonus power | `ActionSets.state.bonus_power` (admin, `Loadout.admin_change`) | added on top; the class-ability e2e test uses 100 to open the rings. |
| Ability tier points | `Abilities.tier_points/1`, sum of `XpPerLevel.abilityPointsPerLevel` | 1 per level from 10 (6 at 15, 21 at 30). `+ bonus_tier_points` (GiveAbilityPointsToPlayer). |
| AMP catalog | `BezgelorData.Amps` (apps/bezgelor_data/lib/bezgelor_data/amps.ex), EldanAugmentation 910 rows | per class 87 own + shared (461 per class after leaving out stray rows); 6 categories; 3 rings (`categoryTier` 0 to 2). |
| Ring unlock | `Amps.validate/2`, `category_power/3` | ring 2 once power spent on ring 1 of the category reaches 3; ring 3 once rings 1 and 2 reach 11. Plus `eldanAugmentationIdRequired` chain, class, inlaid (`item2IdUnlock`) must be unlocked. |
| Action set unlock | `Abilities.spec_unlocked?/3`, `@spec_levels %{1 => 10}` | set 1 opens at 10; sets 2 and 3 only by unlock spell or portal. LAS slots: `Abilities.slot_unlocked?/2` (ActionSlotPrereq, 1,1,1,4,5,7,9,10). |
| AMP system opens | LevelUpUnlock "AMP System" and "Ability Tiering" | level 10. Below 10 there is no power at all. |

**Discrepancy (settled by work unit 1, see section 8: base 7 is right):** `docs/research/2026-10-30-abilities-16-30.md` says AMP power is "4 base from level 10, plus 1 per
level"; `amps.ex`/`abilities.ex` say base 7, and `docs/research/2026-10-11-amps.md` says "7 power plus 1 per level (12 at 15)". The
formula reads GameFormula 942 from the data, so the data decides. The per-level table in unit 1 pins the real values and fixes the stale doc.

### 1.2 Where the award happens in play

* Level up: `Zone.Instance.leveled_up/3` (instance.ex ~l.4977) calls `Zone.SpecHooks.leveled_up/3` (spec_hooks.ex ~l.374). It sends
  `ServerAbilityPoints` (tier points) and `ServerAmpPowerUpdate{bonus_power}` (note: it sends **bonus** power; the client recomputes the
  level part itself, so the wire cannot show the total, only the formula can), opens a newly unlocked action set (level 10), then
  `reconcile/6` for the stance passive.
* The **GM `character level N`** command (`GmActions.set_level/2`, gm_actions.ex ~l.38) grants the XP a level needs through
  `Instance.grant_xp_to`, so it runs the real level-up path. Jumping from 3 to 25 in one grant fires `leveled_up/3` once with
  `old_level` 3, which is fine for the final state but **does not exercise every intermediate level**. A per-level check must step 1 level at a time.
* Taking and removing: `ClientRequestActionSetChanges` (the bot's path, with AMPs in the changes payload), `ClientCommitAmpSpec`
  (`SpecHooks.handle ... :commit_amps`, spec_hooks.ex ~l.308, `Loadout.commit_amps/3`, loadout.ex ~l.240), `ClientRespecAmps`
  (`:respec`, `Loadout.respec_amps/4`, priced by `Abilities.respec_price/3`), `ClientSetSpec` (switch set), admin change.
  All route through `SpecHooks` and `Ability.Loadout`; state saved by `Ability.Persistence`.
* What an AMP does: its `spell4IdAugment` is a lasting aura spell on the player while its set is active (`SpecHooks.aura_spells/3`),
  applied by the spell system (property modifiers, effect type 0x0B, etc.). 129 AMPs have no augment spell; their effect lives in
  the spells they gate. `ModifySpell`/`ModifySpellEffect` (0x37, 0x38, 21 AMP rows) and type 55 are **unhandled on purpose** (bez-m2-band-a-hzvx.2).

### 1.3 The gate (commits 969db72f2 and 56e815117)

* **969db72f2** (AMP-gated abilities granted): `Spell.Prerequisite` handles type 227 ("the AMP objectId is among the unit's active
  AMP ids"); `BezgelorProtocol.AbilityPackets.abilities/2` grants a `SpellLevel` row gated *only* by type 227 when it passes for the
  active set's AMPs; other gates (types 11, 292) stay ungranted. 18 abilities, 3 per class, all at level 16 (SpellLevel). Examples:
  Warrior Tremor (AMP 40), Bloodthirst (939), Bolstering Strike (66); Spellslinger Power Link (98)... Levels 1 to 15 lists are pinned by a golden fixture.
* **56e815117** (AMP taken or removed in play changes the ability list at once; bez-m2-band-a-hzvx.1, which is therefore **done in code**,
  the bead is still open pending the playtest/verification this plan supplies): `SpecHooks` diffs the active AMPs on a set switch, commit,
  respec; added abilities get Ability items plus `ServerAbilityBook`; removed ones get `ServerItemDelete`, a **tombstone** (empty slot kept in
  `info.spells.abilities` so bag indexes do not move; `AbilityPackets.present/1` strips empties, `drop_abilities/2` makes them), LAS slots cleared,
  action sets re-sent; `CastSpellHandler.ability_at/2` ignores a cast from an empty slot.

## 2. What already exists

| Test | Level of test | Covers | Does not cover |
|---|---|---|---|
| `apps/bezgelor_data/test/abilities_test.exs` | pure data | tier points, power formula, slot unlocks (some) | no per-level x per-class table |
| `apps/bezgelor_world/test/ability/loadout_test.exs` | pure state | commit, respec, validation, switch | not the wire, not the spell |
| `apps/bezgelor_world/test/ability/amp_coverage_test.exs` | pure data | 90 percent of AMP effect rows handled; every class has a 0x0B-modifier AMP | not that any is *applied* |
| `apps/bezgelor_world/test/ability/amp_gated_abilities_test.exs` | pure `abilities/2` | 18 gated rows (3 per class at 16); grant with/without AMP; another class's AMP grants nothing; levels 1-15 golden list; aura spells; `level_up_packets/3` at 16 and 18; tombstone helpers | no session, one level (25) |
| `apps/bezgelor_world/test/bezgelor_world/zone/spec_hooks_test.exs` | zone process, one class (Warrior, class 1) | AMP aura applies and alters a property, removed on unallocate; respec price; AMPs persisted across entry; **switch set adds Tremor to the book and removes it** (the 56e815117 test); level 15 gets no gated ability; set 1 locked below 10; one level-up (9 to 10+) sends `ServerAbilityPoints` and `ServerAmpPowerUpdate` and opens set 1 | other 5 classes, levels 11 to 30, commit/respec in play of a gated AMP |
| `apps/bezgelor_world/test/e2e/ability_session_test.exs` (`:database`) | real wire, one character | tiers, AMPs (ids 23, 24), sets, stance over the wire and after relog; respec over the wire | no gated AMP, no level steps, no cast |
| `apps/bezgelor_world/test/e2e/class_abilities_16_25_test.exs` (`:sweep`, `:database`) | real wire, **6 classes**, level 25 | per class: commit the 3 gated AMPs plus fillers over the wire (`client_commit_amp_spec`), expect `server_amp_list`, 3 `server_item_add`, 3 `server_spell_update`, then **cast each gated ability** (`:started`) | only level 25, only adding (no removal over the wire), not tagged for the default run, no level up, no AMP *effect* check |
| `apps/bezgelor_world/test/support/day_one/bot.ex` `choose_amps/2` (l.~5842) and `update_action_set/1` (l.~5725) | bot | from level 10, greedily takes AMPs with `powerCost > 0 and spell4IdAugment != 0`, sorted `{categoryTier, powerCost, id}`, validated by `Amps.validate/2`; sent inside `ClientRequestActionSetChanges`; on `result: 1` adds to `s.amps` and `Report.count(:amps_taken, n)` | see below |

**What `amps_taken` really measures.** It counts AMP ids the bot *asked for* in an action-set change that the server answered with result 1. It does
not verify: that power was awarded at the level, that the AMP appears in the next `ServerAmpList`, that the ability book changed, that an aura took
hold, or that removal works. The bot never removes an AMP, never commits via `ClientCommitAmpSpec`, and filters out AMPs without an augment spell,
which is exactly the 18 gating AMPs' kind of AMP (several gate abilities and have none). So the levelling lanes cannot see a regression in
the gate; the bot's own `Report` has no per-level AMP record.

**Existing tools that fit.** `TestClient` (real TCP session, `expect/collect/send_packet`), `DataCase` accounts and characters, the ephemeral-port
listener from `class_abilities_16_25_test.exs`, `Ability.Persistence.save/load` to preset a state, the GM chat command `character level N`
(the same one the bot and drills use, scenario_kit.ex), `Zone.Instance.spec_request/3` for zone-process tests, and the drill runner
(`tools/levelling/round.sh drill`, `DAY_ONE_START_AT`/`DAY_ONE_TARGET_LEVEL`) for a bot-side smoke.

## 3. What "awarded and working" needs, per class (levels 1 to 30)

Six classes: Warrior 1, Engineer 2, Esper 3, Medic 4, Stalker 5, Spellslinger 7. For each class and each level L in 1..30:

| # | Check | Expectation | Where it can be verified |
|---|---|---|---|
| A | Power awarded | `Abilities.amp_power(L)` is 0 for L < 10, then the formula value, strictly +1 per level (if perLevel 1.0). `Amps.validate/2` accepts a set costing exactly that power and refuses one power more. | pure data (cheap) |
| B | Tier points awarded | `tier_points(L)` = L-9 for L >= 10 else 0; spending more is refused | pure data |
| C | Told to the client at level up | stepping L-1 to L over the wire yields `ServerAbilityPoints` whose points equal B, and `ServerAmpPowerUpdate` (bonus power); at L = 10 also the set-1 `ServerActionSet` and `ServerUnlockedAmps` | wire |
| D | Gating below 10 | at L < 10 a `ClientCommitAmpSpec` is refused (no power) and nothing changes | wire |
| E | Take | at L >= 10 commit a legal set that spends all the power (greedy as the bot, plus the class's gated AMPs from 16): reply `ServerAmpList` (spec 0, ids as sent), credits charged only for what was removed, `Ability.Persistence` row matches | wire |
| F | Remove | respec one (`{:single, id}`), a section and `:full`: `ServerAmpRespecResult` ok, `ServerAmpList` shrinks, price equals `Abilities.respec_price/3`, dependents go with it; insufficient credits changes nothing | wire |
| G | Ability list and book change at once (the in-play gap, .1) | from L >= 16: taking the class's 3 gated AMPs gives per AMP one `ServerItemAdd` + `ServerAbilityBook` + `ServerSpellUpdate`; removing it gives `ServerItemDelete` + `ServerAbilityBook` + `ServerActionSet` (LAS slot cleared), `info.spells.abilities` slot is `nil` (tombstone), later slots did not move, `CastSpellHandler.ability_at` returns `nil`; re-adding appends a new slot. At L < 16 taking the same AMP changes nothing (golden fixture). A level up after a removal fills slots after the empties. | wire for the packets; zone process or `:sys.get_state` for the slot indexes |
| H | Effect applied to the spell / player | for AMPs with a lasting 0x0B property modifier: after take, the player's property (read through the zone's `info`/entity property) differs from before by the modifier and returns on removal. For gated abilities: the cast starts (`ServerSpellStart`), and removal makes the same press a no-op. For AMPs whose only effect is ModifySpell (0x37/0x38) the check is "taken, aura present, effect not applied" and is a **known-gap row**, not a failure. | wire plus zone state |
| I | Persistence | relog at L keeps the AMPs, book, and tombstones (`ability_session_test` already does this for one character) | wire |
| J | Set switch | with set 1 holding the gated AMP set and set 0 not (level >= 16, 10 s switch cooldown, out of combat), switching adds/removes (done in spec_hooks_test for Warrior only) | zone process, all 6 |

Level bands that matter, so not every level needs every check: **9 (nothing), 10 (power 7, set 1 opens, tiering opens), 11 to 15 (power grows, no gated ability),
16 (three gated abilities become grantable), 17 to 30 (power grows; ring 3 opens around 11 power on ring 1+2, so ring-3 AMPs become takeable only when
power allows), and any level where a new SpellLevel ability or LAS slot arrives.** A, B, C run at all 30 levels for all 6 classes (cheap); D at 9; E, F at
10, 15, 16, 20, 25, 30; G at 15, 16, 17, 25, 30; H at 16, 25, 30.

## 4. Proposed test design

### 4.1 Layer 1: `AmpProgressionTest` (pure data, `:no_client_data`-incompatible, no DB, async, seconds)

`apps/bezgelor_data/test/amp_progression_test.exs` (or `apps/bezgelor_world/test/ability/amp_progression_test.exs`). For each class (6) and L in 1..30: checks A and B,
a "greedy fill" per level that proves the class can spend *all* its power legally (as the bot's `choose_amps` would), and that the 3 gated AMPs per class are takeable
at their cheapest legal path at the level where power first allows (find that level; this is the real answer to "when do class abilities unlock via AMPs").
Prints a per-class, per-level table (power, tier points, takeable AMP count, first level each gated AMP is affordable) which is the documentation the owner can read.
180 cases, no process.

### 4.2 Layer 2: `AmpLevelsSessionTest` (real wire, `:database`, tag `:amp_levels`, not in the default run until stable)

New `apps/bezgelor_world/test/e2e/amp_levels_session_test.exs`, copying the harness of `class_abilities_16_25_test.exs` (listener on port 0, account, realm, `create(ctx, class)`,
`log_in`, `TestClient.collect`, `commit_packet/1`, `gated_rows/1`, `amp_list/2` are all there; extract them into a shared `test/support/amp_wire.ex` first, unit 2).
One test per class; inside, a character is created at level 3 (Veteran start) and the test walks it:

1. **Level walk 3 to 30, one level per step**, each step the GM `character level L` chat command (or `Instance.grant_xp_to` with `Experience.min_xp_for_level(L)`), `collect`
   the answer, assert checks C (every level) and the level-specific rows above. Because each step runs the level-up path once, `old_level` is L-1 each time.
2. At 10: commit greedy AMPs (E), assert the amp list, then respec one (F), assert price and list.
3. At 16: add the class's 3 gated AMPs plus fillers (the `amp_list` helper), assert G add; respec the single AMP, assert G remove (item delete, book, tombstone, LAS slot cleared);
   re-add; level to 17 and assert the new ability takes the slot after the empty one.
4. At 25 and 30: cast every gated ability (`cast_all`, reuse) and press from the tombstone slot (ignored: no `ServerSpellStart`).
5. Check H on one property-modifier AMP per class (pick the first with a 0x0B effect from the catalog): property before, after take, after removal.
6. Relog at 30: the state is what it was (I).

Cost: one session per class, about 30 level steps of 100 to 300 ms each plus casts, so about 1 to 2 minutes a class if the world app boots once per module (the sweep file takes
minutes for the same six sessions). Parallel across classes is possible (`async: false` on DataCase, so use one module, six tests, run serially; total ~10 to 15 min).

### 4.3 Layer 3 (optional): bot-side record and drill

* Extend the bot's `Report` with `amp_events` (level, ids taken, `ServerAmpList` ids read back), and make `update_action_set/1` compare the server's next `ServerAmpList` with `s.amps` and
  raise a blocker `amp_mismatch` when they differ. That turns every levelling lane into an AMP check for the free. Small (50 lines) but touches the bot; ask first.
* A **drill** is the cheap way to prove the bot path at a chosen level: `tools/levelling/round.sh drill` starts a fresh character at the quest's minimum level using `character level` (level at
  least 3), and the segment form (`--segments 15-17`) starts at a set level with a free run. Both use the fast `character level N` jump, so the intermediate levels are skipped: they
  prove checks E to G at the start level (say 16 and 25 with the gated AMPs) but not C at each level. Use a segment 15 to 17 once per class (6 lanes packed, one lease, about 30 minutes)
  to confirm the gated abilities appear in a bot run (the band A runs reached 20 without anyone looking at the AMP counters).
  Do this *after* layer 2 is green; it costs sb time and adds only the bot-path confidence.

### 4.4 Why this design

* The wire session is the only place where the packets, the zone state and the spell cast meet; `spec_hooks_test` covers the zone half for one class and `class_abilities_16_25_test`
  covers the add half at one level. The new module closes the class x level x remove gaps without a second harness.
* Stepping the level is required to test "awarded at level up"; the GM jump hides it.
* Pure layer 1 gives the owner a per-level table on day one and costs nothing to run in the default suite.

## 5. Cost

| Item | Estimate |
|---|---|
| Layer 1 (data test and table) | 0.5 day |
| Shared wire helpers extraction | 0.5 day |
| Layer 2 skeleton plus level walk (C, D) | 1 day |
| Layer 2 take/remove/book/tombstone (E, F, G, I) | 1 day |
| Layer 2 effect checks (H), the harder one: finding a property read for the aura | 0.5 to 1 day |
| Full run, flake hunting | 0.5 day |
| Layer 3 bot report and one drill round | 0.5 day plus about 30 min of sb |
| **Total** | **about 4 to 5 helper-days, ~10 to 15 min per full test run**, no sb needed except layer 3 |

## 6. Work units (one helper each, in order)

1. **Pin the numbers.** Print `amp_power/1`, `tier_points/1`, `slot_unlocked?/2` for levels 1 to 30 from the real data; settle the base-4 vs base-7 discrepancy; fix the stale line in
   `docs/research/2026-10-30-abilities-16-30.md`. Output: a table in this doc's follow-up and the expected values for unit 3. (No dependency; 2 hours.)
2. **Extract the wire helpers** (`create/2`, `log_in/2`, `commit_packet/1`, `gated_rows/1`, `amp_list/2`, `cast_all/4`, `yeti_in_front/1`) from `class_abilities_16_25_test.exs` into `test/support/amp_wire.ex`; that
   test must pass unchanged. (Independent; 0.5 day.)
3. **Layer 1 data test** `AmpProgressionTest`: checks A, B and the first-affordable level of each gated AMP, with the printed table. (After 1; 0.5 day.)
4. **Level walk over the wire** (new module, skeleton, `:amp_levels` tag): create at 3, step to 30 one level at a time, check C and D for all six classes. (After 2; 1 day.)
5. **Take and respec over the wire**: E and F at levels 10, 15, 16, 20, 25, 30, including the price and the persistence row. (After 4; 0.5 day.)
6. **Book and tombstone over the wire**: G, including the level-up-after-removal slot, press from an empty slot, the sub-16 no-op. (After 5; 1 day.)
7. **Effect check**: H, a property-modifier AMP per class (property before/after/removed), the gated casts at 25 and 30, and the explicit known-gap rows for 0x37/0x38/55. (After 5; 1 day.)
8. **Relog and set switch**: I and J for all six classes (the Warrior case in `spec_hooks_test` is the template); then run the whole module, fix flakes, decide the default-run tag. (After 6 and 7; 0.5 day.)
9. **Bot record and drill** (optional): `amp_events` in the report, the `ServerAmpList` read-back blocker, one packed segment drill 15 to 17 for the six lanes; then close or re-scope .1 with the evidence. (After 8; 0.5 day plus sb.)

Units 1, 2 can start together; 3 follows 1; 4 to 8 are strictly in order (they share one file); 9 is separate.

## 7. Risks and open questions

* The gated AMPs may need a chain of other AMPs to open their category ring; the existing `amp_list/2` helper uses `bonus_power: 100` to get there. At a real level's power the same set may
  be unaffordable (power 12 at 15, 27 at 30). Unit 3 finds the true first-affordable level per gated AMP; unit 6 should use the real level's power where it can and `bonus_power` only where it cannot, and say so.
* `ServerAmpPowerUpdate` carries only bonus power, so the "power" the client shows cannot be checked on the wire; the test pins the formula and the validate result instead.
* Efficiency: the GM level path is a chat command and needs `gm_commands_for_all` (set in the existing sweep test).
* Effects of type 0x37/0x38/55 are unhandled by design; unit 7 records them as known gaps. The owner decides later whether to build them.
* A removal takes AMP dependents with it (`Amps.respec`), so the removal assertions must be computed from the catalog, not hard-coded.
* I did not run any test or boot the server for this pass; the line numbers and counts above come from reading the code in this branch (verified by reading, not by execution).

## 8. Pinned numbers (work unit 1, 2026-11-01)

Printed from the real data with a throwaway `mix run` script (not committed) calling `Abilities.amp_power/1`, `tier_points/1` and
`slot_unlocked?/2` for levels 1 to 30.

**Base settled: 7.** GameFormula 942 reads `dataint0 = 10` (start level), `dataint01 = 7` (base), `datafloat0 = 1.0` (per level), so
power is `7 + (level - 10)` from level 10 and 0 below. `docs/research/2026-10-11-amps.md` and `abilities.ex` were right; the "4 base"
line in `docs/research/2026-10-30-abilities-16-30.md` was stale and is fixed.

Headline: power is 0 for levels 1 to 9, 7 at 10, 12 at 15, 13 at 16, 17 at 20, 22 at 25, 27 at 30 (strictly +1 per level); tier points
are 0 below 10, then `level - 9` (1 at 10, 6 at 15, 21 at 30). Slot unlocks (`ActionSlotPrereq`, slots 0 to 7 plus always-open 8 and 9,
both counted below): slot 3 at level 4, slot 4 at 5, slot 5 at 7, slot 6 at 9, slot 7 at 10; nothing new after 10. Slots 10 and 11 never unlock by level.

| Level | AMP power | Tier points | Unlocked slots (of 0 to 9) |
|---|---|---|---|
| 1 | 0 | 0 | 5 |
| 2 | 0 | 0 | 5 |
| 3 | 0 | 0 | 5 |
| 4 | 0 | 0 | 6 |
| 5 | 0 | 0 | 7 |
| 6 | 0 | 0 | 7 |
| 7 | 0 | 0 | 8 |
| 8 | 0 | 0 | 8 |
| 9 | 0 | 0 | 9 |
| 10 | 7 | 1 | 10 |
| 11 | 8 | 2 | 10 |
| 12 | 9 | 3 | 10 |
| 13 | 10 | 4 | 10 |
| 14 | 11 | 5 | 10 |
| 15 | 12 | 6 | 10 |
| 16 | 13 | 7 | 10 |
| 17 | 14 | 8 | 10 |
| 18 | 15 | 9 | 10 |
| 19 | 16 | 10 | 10 |
| 20 | 17 | 11 | 10 |
| 21 | 18 | 12 | 10 |
| 22 | 19 | 13 | 10 |
| 23 | 20 | 14 | 10 |
| 24 | 21 | 15 | 10 |
| 25 | 22 | 16 | 10 |
| 26 | 23 | 17 | 10 |
| 27 | 24 | 18 | 10 |
| 28 | 25 | 19 | 10 |
| 29 | 26 | 20 | 10 |
| 30 | 27 | 21 | 10 |
