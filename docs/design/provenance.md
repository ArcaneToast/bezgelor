# Provenance of generated data

Bezgelor generates or extrapolates much of its content where the retail data is
incomplete: spawn placements, boss abilities and timers, housing anchors, public
events, vendor stock, drop pools. This page defines how each piece says where it
came from and how sure we are. The result for readers is
[docs/community/wildstar-delta.md](../community/wildstar-delta.md), generated
from these fields.

## The convention

Every record of a generated data file carries two fields:

| field | values | meaning |
|---|---|---|
| `provenance` | `reference`, `derived`, `guess` | how the record is known |
| `basis` | free text | what it rests on; **required for a guess** |

* **reference**: a retail source says so: a client table row used as it is, the
  NexusForever world database (built from retail captures), or a cited public
  record (patch note, wiki, recorded guide). Put the citation (URL, table and
  row) in `basis`.
* **derived**: computed from client tables by a rule. Cite the table and row
  in `basis` where it is not obvious.
* **guess**: extrapolated or designed: nothing retail says. State the reasoning
  and what would settle it in `basis`.

A record that mixes classes takes **guess** if any part is a guess, otherwise
the first class named; the full text stays in `basis`. A behaviour that is
simply designed (no source, but a stated reason) is a **guess**: the delta
document is about distance from retail, not about how good the reasoning is.

A phase or ability inside a script may leave `basis` out and inherit the
enclosing record's `basis` (or a `source` citation on it). `source` that is
not one of the three classes is a citation (URL, file) and is not provenance.

Old spellings (`source: "guess"`, free-text `label`) are gone from the data.
The generators under `tools/research/` run their output through
`tools/provenance/canon.py`, which rewrites them, so regenerating keeps the new
fields. `tools/provenance/migrate.py` did the one-time migration of the checked-in files.

## What is covered, what is excluded

`apps/bezgelor_data/priv/provenance.json` is the registry:

* **records**: files whose records carry `provenance` themselves (all
  `instances/*.json`, `designed_spawns.json`, `public_event_{definitions,dungeons,expeditions,pvp}.json`,
  `path_mission_targets.json`);
* **files**: generated files classified as a whole (loot pools, vendor stock,
  housing props, the NexusForever imports, hand-written placeholder files);
* **excluded**: raw client-table extracts, reference by definition: every file
  whose name starts with a capital letter (`Spell4Effects.json`, one client
  table each) and the lower-case extracts listed in the registry
  (`quests.json`, `creatures.json`, `texts.json`, ...).

Every JSON file under `priv/data` must be in exactly one of the three. A new
file that is in none fails the test.

## The check

`apps/bezgelor_data/test/provenance_test.exs` (via `BezgelorData.Provenance`)
fails when:

* a data file is neither covered nor excluded, or the registry names a missing file;
* an element of a required section (`spawns`, `objectives`, `encounters`,
  `events`, `holdouts`, `scans`, ...) has no `provenance` anywhere in it;
* a `provenance` is not reference, derived or guess;
* a guess has no `basis` (own, inherited or cited);
* `docs/community/wildstar-delta.md` is stale against the data
  (`python -I tools/provenance/report.py` regenerates it).

## The report

```
python -I tools/provenance/report.py          # write docs/community/wildstar-delta.md
python -I tools/provenance/report.py --check  # exit 1 if it is stale
```

It organises by game area (instances and bosses, open world and spawns, quests,
housing, PvP, economy, ...), lists every guess with its basis, then counts. It
also folds in the entries of [designed-values.md](designed-values.md) whose
status is guess, basis unknown or to tune ("chosen in code"). Reproducible: no
timestamps, same inputs give the same bytes.

## Convention for new work (agent preamble)

New generated data must carry `provenance` and `basis` on each record, and a
new data file must be added to `priv/provenance.json`. Run
`python -I tools/provenance/report.py` and commit the regenerated
`docs/community/wildstar-delta.md` with the change. A value chosen in code
still goes in `designed-values.md`; give it status `guess` (or `to tune`) when
nothing retail supports it, so it appears in the delta document.

Instance and boss work (a new simulator run, a `tuning` change, an instance
reaching a new level) must also regenerate `docs/community/instance-testing.md`
with `python3 -I tools/community/instance_results.py` (`--check` reports it
stale). It picks the newest simulator report of each instance. Describe retail
comparisons exactly: kill-time references taken from video need a person to read them, so they are
guesses unless a source states the time.
