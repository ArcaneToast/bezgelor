# The Siege of Tempest Refuge to Level 2 (2026-10-13)

Wave E. The adventure's research is `docs/dungeons/siege-of-tempest-refuge.md`; this note is what was built from it, with the basis of each choice and a
client test checklist. Every placement, ability, rule and number in the data carries a label (derived from the client tables, reference from a public
source, guess) and a basis; the choices are in `docs/design/designed-values.md` ("The Siege of Tempest Refuge"). The generator is
`tools/research/siege.py` (with `siege_events.py`, `siege_bosses.py`, `siege_kits.py`, `siege_common.py`, `siege_jh.py`; the last is rebuilt from the page
cache by `siege_jh_build.py`); it patches `siege-of-tempest-refuge.json` and writes events 173, 174, the twenty divisions, 78, 83, 84, 90, 91 and 204 into
`public_event_dungeons.json` (both already in `provenance.json`). `docs/community/wildstar-delta.md`, `docs/community/instance-testing.md` and the
semantic and reconciliation reports are regenerated.

## Level reached

| Part | Level | What stops it there |
|---|---|---|
| Entry (`!instance enter 1233`, Sim Core 51593 in Whitevale), start at Kit Brinny's place, no lockout | 1 | the start is an anchor beside the intro NPC (guess) |
| The adventure: the side, Position Your Troops, five rounds of a division (four waves and a boss) and a regroup, the finale, the debriefing, the bridge fallback, medals | 2 | lanes, flags and wave sizes are our reading of the anchors and the guides (guess, #297) |
| The defence: troopers (the class tree), turrets, tanks, saboteurs and bombs, Bunker Busters, the generator's integrity, morale and fatigue | 2 | every number is a guess (#297, #298) |
| The 26 bosses (nine pairs and the four of the A-team on each side) | 2 | cadences and thresholds are guesses; position switch, tether, overcharge not built (#296) |
| Trash (22 attacker kits, 16 helper kits and mines) | 2 | health is the archived figure; cadences are guesses |
| Medals | 2 | three held objectives (guess that 5231-5233 / 5234-5236 are the medals) |
| Loot (group boss tier) | 1 | no dungeon tables exist in the client; Catalog data is #217 |
| Veteran | 2 | health from the archived veteran pages; the Dominion units have no veteran rows, so one row serves both difficulties for them |

## Sources used

* The client tables: World 1233, PublicEvent 57-66, 67-76, 78, 83, 84, 90, 91, 173, 174, 204 with their 153 objectives (type, count, failure time, flags,
  anchors), TargetGroup 2508, 6070, 6071, 7703 and the groups under it, Creature2 with its descriptions (the 26 bosses, the 22 attacker rows, the troopers,
  the turrets, the helpers), Spell4 with casts, telegraphs and effects (every spell named "... - Galeras Adventure", the Minion Training spells 34332-34395, the
  morale and fatigue spells), Faction2Relationship, WorldLocation2 anchors (the generators, the entrances, the troop spots).
* Archived Jabbithole NPC pages (Wayback Machine, Drop 4 and 5, snapshots 2014-2022, zone "The Siege of Tempest Refuge"): 115 pages were fetched for this
  work, politely (one request every 2.5 s), into `$XDG_DATA_HOME/bezgelor/re/ground-truth-cache/jabbithole/npcs`, never committed: **health, level, rank and the
  ability lists with Spell4 ids** of every boss and the 22 attackers (`tools/research/siege_jh.py` keeps the facts and the citation, not the pages). The fact store
  (`tools/ground_truth/query.py`) held Vizrek, the Warbot, the Dominion Saboteur and Feraakh and agrees with the pages.
* [ML] mmorpg-life's guide and [GS] GameSkinny's, as summarised in the research doc: the waves, the middle lane for the bosses, the unit types, morale, the
  generator and the medals. Their boss figures are earlier and lower than the Drop 5 pages'.
* Searched and not found: any page of numbers for the troopers, a wave's size, a timer between waves, the airstrike. Every such number is therefore a guess,
  labelled.

## What the tables gave, and what they did not

They gave the events with their objectives (the chain of every division: four waves and a boss, the two 30 s windows, "Survive Waves of Enemies"), the
three medal carriers, the integrity bar, the finale's two timed wins, the bridge, the debriefing, the creatures (Grunts, Rally Points, turrets, the
generator, the Saboteur's charge, the mines, the ships) and every spell. **The anchors give the geography** (the generator, a second generator at Skywatch
(QuestDirectionEntry 3690 / 3691), three groups of three anchors in "Western Siege" and two in "Eastern Siege", five anchors beside each generator).
They did not give which anchors are entrances and flags, how big a wave is, how the troopers fight, or any server behaviour; the archived pages gave the one
thing no table has: how much health each creature had and which spells it used.

The table's `parentPublicEventId` of the divisions is the other way round to their texts ("Dominion Cybernetics Corps" has parent 174, whose own objective says
"Defeat waves of Exile attackers"); the texts win: an Exile group meets the Dominion divisions 57-66 under event 173.

## Engine additions (small, additive)

* There are no votes in this adventure (`PublicEventVote` has none for events 57-91, 173, 174 or 204), so the vote machinery is not used; `no_complete` is not
  needed either (the boss's objective, which completes its division, is the last step of every chain).

* Nothing in the engine changed. The adventure runs on `Scripts.AdventureChain` (the divisions: two variants, the first generator and Skywatch), the map hooks
  `on_public_event_objective` and `on_public_event_finish`, `Script.Encounter` (bosses and kits, `tuning`, veteran bindings, `hazard`), the Hycrest
  Insurrection's `Mine` module (land mines, shadow mines and traps, the medpack), medals by points with held objectives, and `instance.completed`.
* The creature AI fights players, not creatures, so the fight between the troopers and turrets and the attackers is scripted (`Scripts.SiegeOfTempestRefuge.Defence`,
  pure: the script calls it every two seconds and carries out the answer as `{:hurt, ...}`).

## The scripts

* `Scripts.SiegeOfTempestRefuge` (map script, once per instance): picks the side from the first player; puts the generator, three flags, six turrets and five
  Grunts in place and starts event 204; five deployed starts the first division; the divisions run through `.Event`; hears the objectives (the barrage and mine
  windows turn their hazards on and off, each wave survived counts), the end of a division (the regroup, or the finale after the fifth), the integrity
  (the bar, the medals, the fall), morale, deaths and the dead who are back on their feet; plays the finale, the debriefing, the bridge and the end.
* `.Event`: the divisions' chains (57-76). A division that is won does not despawn its creatures when it ends (the dying boss's own death hooks run after the
  event has ended and would be lost); the map script removes what is left three seconds later. `.Troops`, `.Morale`, `.Defence`: pure. `.Training`: the nine level-up spells tell the map script.
* The bosses and the kits are data (`encounters[].script`, `trash[].script`), run by `Script.Encounter`; the A-team's rage is the map script's `boss_down`.

Telemetry and game events: `encounter.phase`, `encounter.defeated`, `encounter.reset`, `encounter.mechanic` (`start`, `round n`, `regroup`, `level up`, `finale`,
`hold out`, `debrief`, `generator fell`, `bridge crossed`, `morale`, `bomb`, `defused`, `medal`, `troopers lost`, `fatigue`), `instance.completed` (with the medal),
`instance.entered`.

GM signals (`!script signal <name>`): `skip`, `division_<event>`, `integrity_<n>`, `morale_<n>`, `fall`, `finale`, `flag_<north|mid|south>`, `level_up`.

## Tests

* `apps/bezgelor_world/test/bezgelor_world/script/siege_test.exs` (22): the data (every boss and kit labelled and bound once, spells and creatures exist, health
  matches the archived figures and the counterparts, the places, the levels), the events (all 20 divisions have two variants whose chain, credit and counts name
  the client's objectives, every credited creature is spawned in the number the objective needs, the attackers' factions are hostile, each division is won on
  the pure event engine in chain order), the troopers' tree, morale and the exchange of blows as pure functions.
* `apps/bezgelor_world/test/bezgelor_world/script/siege_zone_test.exs` (51): zone tests with the client oracle on every packet: each of the 26 bosses
  casts its rotation (telegraphs accepted), the projections, mines, turret, bots and medpacks, the A-team's rage; the opening for both sides, commanding and
  deploying, a whole round (waves, hazards, boss, its `encounter.defeated` after the division has ended, regroup), the A-team division (the rage, four deaths), the regroup's level-ups, the defence (hurts, a tank at the generator, veteran gold, a bomb defused
  and one that goes off, a Bunker Buster), the bridge to Skywatch and the second fall, morale and fatigue, the finale and the debriefing with the medal (gold,
  silver), and the Exile's attack.
* `apps/bezgelor_world/test/e2e/siege_session_test.exs`: a headless client enters, the GM begins division 57 and advances its waves, the Warbot comes down
  the middle, the group pulls it (spell start), kills it (objective 155, loot on the floor, no lockout), and the group regroups (78).

## Open questions (need the client)

1. Does the client deliver an activation of a Grunt or a Rally Point to the server as an interaction (the units have no quest or vendor)? Do the training
   spells' action bars (34343-34346) appear from the Commanding Troops aura (43992)? The script also levels a trooper when it is activated in the regroup.
2. Where are the flags, which lane is North, and how long do the attackers take to come? The anchors are used as written in the designed values.
3. Do the troopers' and turrets' shots, which are scripted hurts, look right (no projectile or cast is shown)?
4. Is the 30 s "Avoid" window failed by being hit, and by what exactly?
5. Do the generator's integrity and the troopers' health bars read right in the tracker?

## Client test checklist

See the client-test issue #295.

## Issues

Client test: #295. Leftovers (enhancement): #296 boss mechanics beyond the ability lists; #297 lanes, flags, wave sizes and troop numbers, the ending vignette, the
rookie challenge (5196 / 5197), achievements (category 85); #298 Level 3. The registry lint (#242) finds no per-id objective references in the new scripts: the
debriefing's, the bridge's and the finale's objectives are data.
