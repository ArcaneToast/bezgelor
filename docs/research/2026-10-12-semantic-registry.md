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
