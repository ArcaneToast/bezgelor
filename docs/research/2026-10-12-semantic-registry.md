# Semantic registry pilot: quest objective types and prerequisites (2026-10-12)

A community essay argued that the hard part of emulation is reconstructing the
missing specification (what each data field means) and that an AI tends to
build models that reproduce the observed cases and become "increasingly
coherent while increasingly wrong". It recommended tracking uncertainty
explicitly, preferring generic systems to per-id fixes, and testing whether the
implementation can explain behaviour it was never shown. This pilot does that
for two generic subsystems. The format is in
[docs/design/semantic-registry.md](../design/semantic-registry.md) and the
public report is
[docs/community/semantic-registry.md](../community/semantic-registry.md) (also
on the portal at `/community/docs/semantic-registry`).

## What was built

* **Registry**: `apps/bezgelor_data/priv/semantics/quest_objectives.json` and
  `prerequisites.json`. Each column, flag bit, comparison and enum value has an
  entry: meaning, status, hypotheses, evidence with its kind and source,
  consumers, tests, special cases with their issue, and the next experiment.
* **Generalisation test**: `apps/bezgelor_world/test/semantics/generalisation_test.exs`
  runs all 10,031 QuestObjective rows and all 49,184 Prerequisite conditions
  through our code. It writes `coverage.json`.
* **Report and checks**: `tools/semantics/report.py` (with `--check`) and
  `apps/bezgelor_data/test/semantics_test.exs`. They cover malformed entries,
  the special-case lint and a stale page.
* **Client differential**:
  * `tools/semantics/prereq_oracle.py` runs the client's prerequisite
    evaluator under Unicorn.
  * `tools/semantics/prereq_differential.py` records the client's verdicts on
    6,000 sampled cases. They cover 1,500 of the 7,939 rows whose types the
    oracle models.
  * `apps/bezgelor_world/test/semantics/prereq_differential_test.exs` replays
    those cases against our evaluator, with no client needed.

## Findings

### The client's prerequisite evaluator

| Function (WildStar64.exe 1.7.8.16042) | What it is |
|---|---|
| `Unit:GetPrereqInfo` (0x140660290) | Lua binding |
| Manager at `DAT_140c659a0` | The manager object; vtable 0xB67740 |
| `Evaluate` (FUN_1404a1ca0) | AND/OR over the conditions, recursion |
| Condition switch (FUN_1404a2100) | 295 cases |
| Comparison helpers (FUN_1404a2090, FUN_1404a2010) | Integer and float comparisons |

Of the 271 types with a case, 54 are evaluated inline and 174 through a
per-type virtual function. The other 43 go to a shared `return 0` stub, so the
client always fails them. Those are server-side types, including 243
(Faction), 27 (InTriggerVolume) and 29.

### Differences from the client, fixed (`spell/prerequisite.ex`, tests in `test/spell/prerequisite_test.exs`)

1. **Comparisons 3 to 6.**
   * The client reads 3 as `>`, 4 as `>=`, 5 as `<` and 6 as `<=`
     (`cmp r8d, r9d; seta/setae/setb/setbe`, with r8 the actual value).
   * NexusForever's enum names 3/4 and 5/6 the other way round. We had followed
     it.
   * Three data patterns agree with the client:
     * 36 quests gate on `level >= preq_level`.
     * 116 conditions are "level >= 50".
     * Prerequisites 4106 and 6232 ("level < 1") disable 52 retired quests.
   * Player-visible effects:
     * "Venture into Algoroc!" (9452) is offered at level 6 instead of 7.
     * "From the Wreckage" (3479) and 51 other retired quests are no longer
       offered.
     * Rampage's 19411 now needs more than 250 Kinetic Energy, not 250.
2. **QuestState 0.**
   * The client reads a quest the player doesn't have as state 0. It also
     reads Botched, Mentioned, Abandoned and Ignored (4 to 7) as 0.
   * 103 quests gate on "quest X Equal 0". Examples are the mutually exclusive
     "Dangerous Science" (4830) and "Trouble at the Excavation" (4834). These
     quests could never be offered before.
3. **OtherPrerequisite.**
   * The client negates only for comparison 2. Comparison 0 (22 rows) reads as
     Equal.
   * A nested id that names no row (0, in rows 2457, 2461 and others) is not
     met. The differential found this one.
4. **Path NotEqual** (14 rows) is now handled.
5. **TradeSkillProfession** compares the player's tier with the TradeskillTier
   row's tier. The condition's value is not read. Results for the harvest rows
   don't change.
6. **Flags.** Only bit 0 selects AND or OR. No behaviour change, because the
   data has only 0 and 1.

After the fixes, the differential agrees with the client on all 6,000 cases.

### Found, filed, not fixed

* **#222: objective type 46 never completes.**
  * The data is a rank threshold ("Kill 20 enemies of Prime difficulty or
    higher", data 6). We treat it as a creature id.
  * The client's marker matcher compares the unit's rank getter with `>=`.
  * The fix needs that getter identified.
* **#220**: the Combat Training Room dummies are excluded by id in
  `ObjectiveRules` (`@scripted_dummies`). This is the only per-id path the
  lint finds in the generic quest and prerequisite code.
* **#221**: LAS slot unlocks read type 177 directly, as a second, partial
  evaluator.
* **Unknown50**: the client also matches the spell being evaluated (aura +0x154
  against the context spell). Our designed reading stays a hypothesis
  (designed-values.md, updated).

### Coverage

* **Quest objectives**: 7,717 of 10,031 rows (77%) have a generic route.
  Established or probable types reach 7,641 of 9,648 (79%).
  * The largest gaps are ObtainSchematic (972 rows name no schematic in our
    extract), ActivateEntity (512) and CraftSchematic (131: data mostly isn't a
    schematic id).
  * Types 39 to 48 (PvP, currencies, challenges, momentum, matrix) have no
    consumer.
* **Prerequisites**: 22,481 of 49,184 conditions (46%) are handled. Established
  or probable types reach 21,922 of 22,142 (99%). The large unhandled types are
  43 (3,631), 118 (2,422), 68 (2,132) and 47 (1,788). Their meaning is unknown
  or only a hypothesis.

### Status counts

| Registry | Values | Established | Probable | Hypothesis | Unknown |
|---|---|---|---|---|---|
| Objective types | 40 | 8 | 18 | 10 | 4 |
| Prerequisite types | 273 | 15 | 7 | 199 | 52 |

Most prerequisite hypotheses rest only on the client's failure text, which
says what the condition is about but not what it compares.

## Design decisions

* **Where the registry lives.** It is in the data app's `priv/semantics`, next
  to the data but outside `priv/data`. It is not game data, so it is not in
  `provenance.json`.
* **Coverage is generated, never hand-written.** "Handled" means a generic
  route exists. Correctness is what the status records.
* **One implementation of the lint and the report** (Python). The data-app
  test runs `report.py --check`.
* **Content scripts are not linted.** The lint covers the generic modules only.
* **The differential fixture is committed** (1 MB, ids, states and verdicts, no
  client code), so the comparison runs everywhere. Only regenerating it needs
  the client.

## Open questions

* What unit vtable +0x10 returns (difficulty or tier): #222.
* What the client stores at unit +0x138: objective type 15's match.
* How the client's loader stores empty condition slots. This affects 8 rows
  with a gap.
* Prerequisite 19411 (Rampage): the client says "more than 250". The spell's
  innate requirement row says "at least 250", which is our designed reading
  of eval 2.

## Client test checklist (Exile Warrior "Tester")

1. **Exclusive quests, newly offered.**
   * Run `!character level 11`, then
     `!teleport coordinates 4119.5 -1050.8 -3947.6` (world 51, Algoroc).
   * Chronicler Herrick Grenfell should offer "Dangerous Science" (4830).
   * Accept it, then go to Trooper Gorok at `4423.1 -1105.6 -3927.0`. He
     should no longer offer "Trouble at the Excavation" (4834). Before this
     change neither quest was offered.
   * Report whether the client shows the "!" on each giver and whether that
     matches the server's accept/refuse.
2. **Level gate at its own level.**
   * Run `!character level 6`, then
     `!teleport coordinates 3979.5 -788.1 -2347.6` (Algoroc).
   * The Venture Board should offer "Venture into Algoroc!" (9452) at level 6.
     It used to need level 7.
3. **Retired quest hidden.**
   * In Northern Wilds, Bosun Redmark (`3913.3 -699.6 -5336.1`) should not
     offer "From the Wreckage" (3479) at any level. "Reporting for Duty" still
     arrives by communicator call.
   * Check whether the client shows a "!" over him. The client's own
     evaluator says it shouldn't.
4. **Rampage (Warrior; raise the level with `!character level` if it is not yet on the action set).** With exactly 250 Kinetic
   Energy, does the client allow the cast? Report what the client shows. The
   server now requires more than 250 for prerequisite 19411.

## Recommendation: extending the registry

* **Spell effects (Spell4Effects types and data columns): yes, next.**
  * It is the largest generic system, and its data fields are the least
    understood.
  * The structure transfers directly: one entry per effect type and per
    `dataBits` column per type.
  * The generalisation test would replay every effect row through
    `Caster`'s pure path and count what falls through.
  * The client applies some effects itself (telegraphs, client-side
    movement). Its effect handlers can be found the same way as the
    prerequisite switch, so a differential is possible for a few types.
  * Start with the 20 most used effect types.
* **Public event objectives: yes, smaller.** About 30 PublicEventObjective
  types are named in the client Lua (`PublicEventObjectiveType_*`), which gives
  established names cheaply.
  * Coverage would show how many event objectives the event engine drives
    generically against the per-event scripts. Several dungeon scripts
    hard-code event objective ids (`@trogun_objective 449` and others) and
    would become registered special cases.
  * Prerequisite types 117 to 120 and 200 (public event objectives) would
    then become checkable.
* **Keep the oracle approach for evaluators.** Running the client's own
  function under Unicorn worked in a day once the function was found. Each
  further type costs only its accessor model.

# Spell effects (2026-10-12, second subsystem pass)

The pilot recommended spell effects next: the largest generic system, and the
least understood one. Spell4Effects has 131,010 rows using 134 effect types,
and each type reads ten data columns its own way.

## What was built

* **Registry**: `apps/bezgelor_data/priv/semantics/spell_effects.json`.
  * Every type in the client's enum has an entry: 151 values, 0 to 151 except
    150.
  * Every common column has a field entry, and every parameter type has a
    value entry.
  * Every data column a type uses has a column entry: 593 in all. Each starts
    with the data's statistics (non-zero rows, distinct values, how many look
    like floats, the top values, the table the ids name) and the tooltips that
    print the column.
  * The 30 most used types have hand-written meanings, hypotheses and next
    experiments.
  * The format gained a `columns` map per value and a `lint.allow` list
    (client constants that look like ids).
* **Generalisation**:
  * `Caster.run_effect/6` is the per-row effect dispatch, now public.
    `execute/5` uses it for each row.
  * The generalisation test runs all 131,010 rows through it, with hostile
    targets and then friendly ones, and writes per-type coverage. It also
    writes what `EffectCoverage.outcome/1` claims (`static_handled`).
* **Client differential**:
  * `tools/semantics/effect_oracle.py` runs the client's effect value formula
    and its level budget under Unicorn.
  * `effect_differential.py` records 13,080 cases, covering 6,540 of the
    34,083 rows of the eight types the formula covers.
  * `test/semantics/effect_differential_test.exs` replays them against
    `DamageCalculator.base_value/3` and `level_budget/1`.
* **Lint**: 17 spell-effect modules, in `spell/` and the zone's pets, auras,
  mounts, combat hooks and heal threat.

## Findings

### Client sources

| Function or table (WildStar64.exe 1.7.8.16042) | What it gives |
|---|---|
| SpellEffectType enum, name/value table at 0x140C34140 (Lua `Spell.CodeEnumSpellEffectType`) | The name of every type. All 150 match NexusForever's enum. |
| CCState enum (Lua `Unit.CodeEnumCCState`, Stun 0 to AbilityRestriction 27) | CCStateSet dataBits00 |
| Tooltip token evaluator `$(eff=N.attr)` (FUN_1404de8d0) | Where the delay, tick, duration, threat, dataNN and parameter columns sit in the row, and what each suffix does to the raw bits: `pct` is a float x100, `pctAdd` is (x - 1) x 100%, `rawInt` an integer, `ms`/`msf` milliseconds |
| EffectValue (0x140565600), stat part (0x140566d40), unit part (0x140566ad0) | An effect's base value, the number tooltips print with `input0actual` |
| LevelBudget (0x14041f1b0) | Parameter type 18's multiplier |
| FUN_1404de840 | UnitPropertyModifier's dataBits00 is a UnitProperty2 id |

Ability tooltips are a systematic source. 23,017 token references name a
column of a specific effect row, and the suffix the writer chose says how the
column is encoded. The text says what the column means, for example "Pierces
`$(eff=96242.data04pct)` Armor" or "Destroys `$(eff=53673.data03rawint)`
Interrupt Armor".

### Differences from the client, fixed (`spell/damage_calculator.ex`, `spell/support_effects.ex`)

The differential compared 13,080 cases.
* **Before**: 4,378 differed.
* **After**: all agree, except 123 recorded ones. In those, creature casters
  with extreme stats reach the client's 16-bit limit on the stat part.

1. **Absorption reads no dataBits in the formula, and dataBits01 is a flat
   float amount.**
   * The client's multiplier switch doesn't include Absorption.
   * We read dataBits01 as an integer base. The 241 rows that hold a float
     there (650.0, 1500.0) gave absorbs of about 10^9.
   * Example: "Grants `$(eff=70396.data01raw)` Absorb", where effect 70396
     holds 1500.0.
   * The absorb is now the formula's part plus dataBits01. Adding the two is
     designed (4 rows have both).
2. **The stat part rounds half away from zero.** NexusForever's formula rounds
   up. At 1,000 Assault Rating, Kick deals 28 base damage, not 29.
3. **Parameter type 18 (ItemBudget) multiplies the level budget.**
   * The budget is 5 + 0.3 x level to level 49, then 20 x e^(0.01 x
     (level - 50)).
   * We squared the parameter's value instead.
   * 340 rows use it: 43 Damage, 31 Heal and 17 Absorption among them.
4. **Every type except Damage, Transference and DamageShields uses at least 1x
   the caster's DamageDealtMultiplier.** Heals under a damage debuff no longer
   shrink.
5. **Non-player casters' stat part is capped by GameFormula 712.**
   * Above (level x 70 + 100) times the mean stat parameter, the stat part
     grows towards twice the cap.
   * Effect on creature auto-attacks:
     * 25 of 360 sampled values change.
     * The mean is 0.2% lower at level 3 and 2.5% lower at level 50.
     * The largest drop is 30% lower, at level 50.
   * This doesn't explain #169 (dungeon damage about 12x too high).
6. **Telemetry: EffectCoverage counted seven dispatched types as unhandled.**
   * The types are HousingTeleport, HousingEscape, TitleGrant, LearnDyeColor,
     UnlockPetFlair, UnlockVanityPet and SummonVanityPet: 1,181 rows.
   * The portal's effect stats said they were unhandled.

### Found, filed, not fixed

* **#234 (bug): interrupt armor.**
  * CCStateSet's dataBits03 is the armor removed. 154 tooltips say "Destroys
    N Interrupt Armor".
  * Values vary within a state: 199 Stun rows hold 0, 113 Snare rows hold 1.
  * Our designed per-state list disagrees with the data both ways.
* **#235 (bug)**: `prerequisiteIdTargetApply` is checked only for aura
  effects.
* **#236: Proxy dataBits03 is possibly the proxied cast's chance.**
  * Tooltips say so: "There is a 30% chance ...".
  * 657 rows hold 100.0 or 1000.0, so the reading stays a hypothesis.
* **#237: columns tooltips name that we don't read.**
  * Damage dataBits04 looks like armor pierce, but 1,404 rows hold 1.0.
  * VitalModifier dataBits05 looks like a share of the maximum.
  * PersonalDmgHealMod has a damage multiplier in dataBits02. This answers
    the F2 doc's open question about the Stalker stances.
  * Self-targeted CC (873 rows) and damage to oneself (41 rows) do nothing.
  * ForcedMove kinds 6 to 8 (781 rows) aren't modelled.
* **#238**: the two per-id paths the lint finds (`DesignedLinks @links`,
  `Mounts @riding_spells`).

### Coverage

* **All rows**: 106,928 of 131,010 (82%) are handled generically, across 43 of
  the 134 used types.
* **Established or probable types**: 104,662 of 109,532 rows (96%).
* **The largest unhandled types**:
  * RavelSignal: 5,262 rows, client-side scripting, unknown.
  * NpcExecutionDelay: 3,288.
  * Activate: 2,711.
  * SummonCreature: 1,951.
  * ItemVisualSwap: 1,542.
  * DespawnUnit: 855.
* `EffectCoverage.outcome/1` claims 108,310 rows handled, 1,382 more than
  the dispatch handles: their conditions stop them, or the
  classification is broader than the handler (ThreatModification).

### Status counts

| Registry | Values | Established | Probable | Hypothesis | Unknown |
|---|---|---|---|---|---|
| Effect types | 151 | 15 | 29 | 16 | 91 (17 unused) |
| Per-type data columns | 593 | 18 | 18 | 12 | 545 |
| Fields and parameter types | 49 | 30 | 9 | 6 | 4 |

Most column entries stay unknown on purpose. Each carries its statistics and
tooltip quotes, which are the material for the next pass.

## Design decisions

* **The formula is the client's; its final rounding is not.** The base value
  is now a float (`base_value/3`), truncated as before by `base_damage/3`.
  The client's tooltip rounds. Recorded in designed-values.md as guess.
* **The client's 16-bit stat part is not reproduced.** It is unreachable for
  players and harmful if reproduced.
* **Level budget uses the caster's level.** The tooltip uses an item level
  when it has one.
* **Absorption = formula + flat dataBits01**, with the flat part exact.
* **The registry was bootstrapped by a script and is hand-maintained from now
  on.** The script lives outside the repository (scratch). The data
  statistics in each column entry are a snapshot; regenerate them by hand if
  the extract changes.

## Client test checklist (Exile Warrior "Tester")

1. **Damage matches the tooltip.**
   * Run `!character level 10`. Hover Relentless Strikes and note the damage
     number. If the tooltip shows a percentage of Assault Power instead,
     report that.
   * Hit the Northern Wilds yetis (`!teleport coordinates 4150 -724 -5383`)
     with Relentless Strikes. In the combat log, the raw damage before armor
     should be 95 to 102% of the tooltip's number. Before this change it ran
     about 1 point higher.
2. **Heals and absorbs (another class).**
   * As an Esper at level 15, cast Phantasmal Armor on yourself. The absorb
     bar should show about the tooltip's number. Phantasmal Armor's value
     doesn't change with this work; this checks the absorb path is intact.
   * If you can get a "Defensive Effect Buff - Absorption Shield" potion
     (Spell4 35216), its absorb should be 1,500 and not a huge number.
3. **Portal.** Admin → Characters → Tester → Spells: after casting the
   appearance and title effects (a dye, a vanity pet), the effect telemetry
   should list them as handled, not unhandled.
4. **Interrupt armor (#234, unchanged; please report).** On a yeti with
   interrupt armor pips, use an ability whose tooltip says "Destroys 2
   Interrupt Armor" (any class). Report how many pips go. The server removes
   one today.

## Recommendation: what to register next

* **The rest of the spell-effect columns, by tooltip.** The token survey
  turns the 545 unknown columns into a work list sorted by tooltip
  references. Each referenced column has its quote in the registry. Settle
  the columns of the next 20 types (RavelSignal, SummonCreature,
  NpcExecutionDelay, Activate, DespawnUnit, SetBusy, Disguise, ItemVisualSwap)
  from their tooltips and the creature scripts that need them.
* **Spell4 itself (casting columns, cast methods, the `spell=N.attr` tokens),
  next.**
  * The same tooltip evaluator has a `spell=` branch (FUN_1404df2c0, already
    decompiled). It names castTime, channel pulses, aoeMax/aoeTc target counts
    and the LAS tier data. That gives established readings for Spell4Base and
    Spell4 columns cheaply.
  * Its `lasDataNN` tokens read the tier tables, which the ability tier work
    needs.
* **Public event objectives** remain a good small subsystem (the pilot's
  second recommendation).
* **Keep using the client's tooltip functions as oracles.** They are
  side-effect-free and take data rows directly. The value formula's
  differential found five errors in an afternoon. The remaining `actual`
  values (heals, shields) come from the same function.

# Public event objectives (2026-10-12, third subsystem pass)

The recommendation from the first two passes: PublicEventObjective is a smaller
system with about 30 type names in the client's Lua. The registry now covers
its 3,703 rows (33 types in use, the flag bits, the category, the timers and
each type's data columns), compares them with the event engine, lists the
per-id references of the content scripts and reads the client's own display
functions.

## What was built

* **Registry**: `apps/bezgelor_data/priv/semantics/public_event_objectives.json`.
  * 33 type entries (the 32 names of the client's enum plus the unnamed type 28
    the data uses), each with its evidence, consumers and tests.
  * 126 per-type column entries (`objectId`, `count`, `failureTimeMs`,
    `worldLocation2Id`, the type specific flags), each starting with the data's
    statistics and what the ids resolve to.
  * 20 field entries, the 21 flag bits of `publicEventObjectiveFlags`, the type
    specific bits and the four categories.
  * Counts: the 33 types are 11 established, 16 probable, 6 hypothesis and 0
    unknown; fields and bits are 15 established, 9 probable, 11 hypothesis and
    21 unknown (flag bits and columns nobody reads).
* **Generalisation**: `generalisation_test.exs` builds, for every row, the
  event from its real template and definition (reduced to that objective),
  applies the stimulus its type calls for and checks that the objective moves.
  It writes the per-type coverage and a split by kind of event to
  `coverage.json`.
* **Special cases**: `tools/semantics/report.py` gained a lint for content
  scripts (`lint.objective_files`): a literal that is the id of an objective of
  an event the script declares is a per-id reference. It finds 111; all are
  registered under the objective's type with #242 (dungeons and expeditions) or
  #243 (battlegrounds and arenas). A script added later without registering its
  ids fails the data-app test: after the rebase it found Genetic Archives,
  Dreadphage Ohmna and Protogames Academy.
* **Prerequisites 117 and 118** are evaluated (below).
* **Client differential**: `objective_oracle.py` runs the client's display
  methods for an objective under Unicorn; `objective_differential.py` records
  2,400 statuses of 600 real rows and a 2,340-case grid of all 35 types;
  `objective_differential_test.exs` replays them against
  `BezgelorWorld.ClientObjectiveDisplay` and asks what the tracker shows for
  what the engine sends.

## Findings

### Client sources

| Function (WildStar64.exe 1.7.8.16042) | What it gave |
|---|---|
| Lua constant registration FUN_14068c2c0 | The 32 type names with their values (the Lua order is not the value order: ScriptWithoutMax is 25 and State 24), the categories and PublicEventStatus (Inactive 0, Active 1, Succeeded 2, Failed 3). Type 28 has no name. |
| `PublicEventObjective` binding functions 0x14068e020-0x140690e80 | GetCount, GetRequiredCount, ShowPercent, ShowHealthBar, ShouldShowRequiredCount, IsHidden, GetTotalTime, GetMedalPoints, ShouldShowOnMinimap and its edge |
| Objective class vtable 0x140b6e670 | The row layout (+8 flags, +0xC type flags, +0x28 type, +0x2C count, +0x34 failure time, +0x40 live event counter), the status layout (+0x10 status, +0x18 count, +0x1C dynamic max, +0x24 ratio) and the display rules (below) |
| Prerequisite functions FUN_1404a0540, 0590, 0650, 0760, 0bf0 | Types 117, 118, 119, 120 and 200 |
| PublicEventTracker.lua, RewardIcons.lua | How each type's progress is printed |

Rules the oracle verified over the full grid:

* **Checklist types (4 and 18)**: GetCount is the number of set bits of the
  status count. No other type reads a bitmask.
* **Percent bar**: flag 0x4000 always; flag 0x80 for 18 of the types (not
  4, 6, 9, 12, 18-21, 24-26, 30 or 31, and not a unit type that draws a health
  bar); types 11, 23, 27 and 32 always. A percent bar or health bar reads 100
  as its required count.
* **Hidden**: flag 0x200, or flag 0x800 while the objective is busy. **Minimap**:
  0x400, edge 0x10000. **Health bar**: type flag 0x2 on types 1, 8, 12, 15, 16
  and 20.
* **Required count**: 0 for types 24, 25 and 30; scaled by 0.001 (as is the
  count) for 27 and 32; the failure time in seconds for TimedWin; otherwise the
  live event's counter when the row has one, else the status' dynamic max
  (except types 9, 25 and 31, and always for a health bar), else the team's size
  times `count` for a Turnstile with flag 0x80, else `count`. The client reads
  `count` as a signed 32-bit number: eight rows hold 4294967295 (-1).
* **TimedWin**: the count the tracker prints is the elapsed time in seconds,
  computed by the client; the server's count does not matter.

### Difference from the client, fixed (`public_event.ex`, tests in `public_event_test.exs`)

* **Checklist objectives** (types 4 and 18; 113 rows) were sent as a plain
  count. The client counts its set bits, so the tracker of a six-forge
  objective read 1, 1, 2, 1, 2, 2 for one to six forges. The status now carries
  a bitmask with that many low bits set. The differential test feeds the
  engine's output through the client's rules for seven generic types.
* **Prerequisites 117 and 118** were unhandled (2,880 conditions, 6% of all).
  The client's functions are decoded: 117 asks whether the client knows the
  event (Equal) or not (NotEqual), without reading the value; 118 compares the
  objective's status with `value` (0 for an objective of an unknown event).
  `Zone.PublicEvents.unit_view/2` supplies the player's events and objective
  statuses, and `Instance.quest_ctx/3` passes them to quest checks. Spell and
  aura units carry no events, so they read as in no event (117 Equal fails, 118
  reads 0). 119, 120 and 200 are decoded in the registry (they ask the event or
  objective object, whose answers are unknown) and stay unhandled.

### Coverage

* **All rows**: 1,208 of 3,703 (33%) are handled generically, 105 are scripted
  (a content script names them), 93 name an event the PublicEvent table lacks
  and 2,297 are not handled.
* **By kind of event**:

  | events | objectives | generic | scripted | not handled |
  |---|---:|---:|---:|---:|
  | open world (10 events) | 40 | 36 | 0 | 4 |
  | expeditions (2) | 51 | 31 | 1 | 19 |
  | dungeons (7) | 223 | 103 | 86 | 34 |
  | battlegrounds and arenas (7) | 26 | 3 | 18 | 5 |
  | no definition (547) | 3,270 | 1,035 | 0 | 2,235 |
  | no event row (16 ids) | 93 | 0 | 0 | 0 |

  "No definition" events cannot start on this server: of 642 events only 26
  have a definition. Their rows are counted by what the type rule would do.
* **By type**: the kill, activate, talk and depot types are 85 to 99% generic;
  TimedWin 95%; ParticipantsInTriggerVolume 67% (the rest have no
  WorldLocation2: the area must come from `objectId`, probably a TargetGroup of
  trigger-volume creatures); the unit types (1, 8, 15, 20) 2 to 6% because a
  definition has to say which creatures are the units; Script (type 5, 1,068
  rows) 0.3% generic, 7% scripted. 19 types have no rule at all (#245).
* **33 scripted rows also have a generic route.** The scripts "ensure" an
  objective (activate it if it is inactive, then advance it) so that a group
  taking the route in another order still gets credit. A definition option for
  that would move them (#242).

### Found, filed, not fixed

* **#242 / #243 (enhancement)**: the 111 per-id references in the dungeon,
  expedition, battleground and arena scripts. #243 also records that the client
  scales victory pool and capture-defend counts by 0.001 while Halls of the
  Bloodsworn sends 0 to 1000.
* **#244 (enhancement)**: nothing counts a pickup for CollectItem (2),
  VirtualCollect (22) and the unnamed type 28 (virtual item deposit:
  `objectId` is a PublicEventVirtualItemDepot row, confirmed by the depot
  creature names in the objective texts). The engine's CollectItem rule also
  reads `objectId` as an item, but none of its three ids is one.
* **#245 (enhancement)**: types with no engine rule; 93 objective rows belong to
  events that PublicEvent.tbl does not have.
* Not filed: Exterminate objectives with `count` 0 print "n of m" instead of
  the client's "Remaining N" (designed, in the registry's known differences).
  TimedWin rows without a failure time (three) keep their duration in `count`
  (hypothesis).

## Design decisions

* **Handled means the engine moves the objective on the row's own data**, not
  that an event runs: most events have no definition. Both numbers are shown.
* **Each objective is tried alone** in a copy of its event's template, so a
  sibling's timer cannot end the event first.
* **Scripted comes from the registry**, not from a second scan: the lint keeps
  the special-case list complete and the test reads the ids from it.
* **`ClientObjectiveDisplay` lives in test support**: it is a checked statement
  of the client's rules, not server code.

## Open questions

* What objective vtable +0x90 (prerequisite 119), the event's +0x170 (120; the
  phase?) and the objective's +0xA0 (200; a checklist bitmask?) return.
* Whether the client shows Halls of the Bloodsworn's point bars: types 27 and 32
  scale count and requirement by 0.001 (#243).
* What `liveEventIdCounter` (six rows) points at: the client uses the live
  event's counter as the requirement.
* What the flag bits other than 0x1, 0x80, 0x200, 0x400, 0x800, 0x4000 and
  0x10000 do (0x4, 0x8, 0x10, 0x20 and 0x2000000 are the large unknown ones).

## Client test checklist (Exile Warrior "Tester")

1. **Checklist objective count.** Queue Ruins of Kel Voreth in the group finder
   (the optional "Destroy the forges of Kel Voreth", six forges) or any run
   with a "place explosives" objective. Destroy them one by one and report the
   tracker's number after each: it should read 1/6, 2/6, 3/6 ... . Before this
   change it read 1, 1, 2, 1, 2, 2.
2. **Quest availability gated on an event.** 61 quests carry prerequisites of
   type 117 or 118. Report any quest that is offered (or refused) during a
   public event; no GM command sets an event's state, so this is a watch-for
   item. `Zone.PublicEvents.unit_view/2` is covered by tests only.
3. **Halls of the Bloodsworn point bars** (#155, #243): watch the two bars while
   a pool fills; report whether they fill from empty to full or stay near empty.

## Client differential: what is and is not covered

Done: the display methods above, over every type. Not done: the status the
client holds after each server message (the apply function, vtable +0x1b0, is
read only for its field layout), and the prerequisite functions 119, 120 and 200
(they need the event and objective objects' other methods). Both are the same
technique: build the fake object, run the real methods.

## Recommendation: what to register next

* **Spell4 and the casting columns** (the second pass's recommendation), now
  with the technique of running a client object's real methods under the
  emulator.
* **Quest objective types 39 to 48**: quest objectives have an equivalent client
  class with the same kind of display methods.
