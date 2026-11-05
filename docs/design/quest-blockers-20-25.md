# Quest blockers at levels 20 to 25: decisions

Drill 20261105T120747-03194d17 (overkill gear, commit 03194d170) left three quests unfinished in
the bot's hands. Two of them need a design decision, and they are written up here with the options.
The third (Redmoon's Reekage, 5576) was a server and bot fault and is fixed on the branch
`fix-20-25-drills`.

## 1. Quests 5078 and 5655: a CompleteEvent names an event of another world

**Evidence.**

* 5078 Breaking and Entering, objective 7425: CompleteEvent 100, "Defend against ICI Snowshadow
  attackers", marker WorldLocation2 29002 (world 51, zone 240). Public event 100 is Bloodfire Arena
  (`public_events.json`), whose WorldLocation2 17144 is in world 22 (Deradune). Its objectives are
  "Kill Air-Dropped Creatures" waves of TargetGroup 2450. No public event objective in the client data
  carries the text "Defend against ICI Snowshadow attackers".
* 5655, objective 8449: CompleteEvent 163, "Ignite 2nd Signal Flare and repel Zombies", marker
  WorldLocation2 18182 (world 51, zone 1251, Raxen's Holdout). Public event 163 is The Iron Sentry
  (Levian Bay, world 1387, "Defeat the Exile Warbot").
* `Zone.PublicEvents.zone_loaded/1` starts only the events of the zone's own world
  (`Definitions.for_world/1`), so neither event can start in world 51 for these quests. The objective
  waits for a run that never comes (the drill's `event_objective` and `objective_stuck` blockers).
* The rule that covers this case exists only for instanced events
  (`ObjectiveRules.unserved?/1`: an instance of another world with a level below its entry level is
  stood in by its marker). An open-world event of another world is never checked against the quest's
  worlds.
* Scope of the mismatch: 28 of the 29 CompleteEvent objectives in the client data that have a defined
  event and a map marker name an event whose world is not a world of their markers. Quests at levels
  20 to 25 among them: 5078 (level 23), 5655 (25), 5724 (25, objectives 8541 and 8542), 4694 (20).
  The other quests range from level 6 to 50.
* Event 401 (Zombie Invasion, Whitevale, world 51) is the event the bot did join during 5078: its
  kill group 6490 resolves to creature 24066, whose captured spawns lie 230 m and more from the event's
  anchor (the event's radius is 300 m). The bot sat in the event for 240 s and killed none (`units []`).
  Recorded here, not decided.

**Decision: how a quest's event that is in another world is completed.**

1. **Marker stand-in for every such event.** Extend the existing `unserved?/1` rule to open-world
   events: an event whose world is not one of the quest's worlds is unserved, so the objective's marker
   stands in for it (as for the other designed stand-ins, `designed-values.md`, Quests). Fixes 5078,
   5655, 5724, 4694 and the other 23 objectives in one rule. Our design, not retail evidence. The bot already
   walks to markers, so no bot change is needed. Our lean: this.
2. **Re-link each objective to the event its text describes.** For 5655 the candidate is event 401 (it
   is about zombies in world 51), for 5078 none exists in the table. Retail evidence is missing for
   every link, so each one would be a guess, and 401's objective 1665 needs the 240 s the bot could not
   finish, so the bot would need work too.
3. **Leave the objectives as they are and record them as client data mismatches.** The 28 rows go to
   the extractor's review, and the quests are marked as not completable in drills until the data is
   settled. Honest, but these quests stay blocked for every bot run.

## 2. Quest 5397 (Purging the Truth(bound)): the kill top-up is skipped, so no units stand

**Evidence.**

* Objective 7941 is KillTargetGroups (type 8), `data` 2362 (a CreatureIdGroup of seven creatures),
  `count` 12, dynamic. The bot's "0/1000" is per mille: each kill adds 1000 / 12 and the twelfth
  completes it (`Info.max_progress/1`, `QuestLog.apply_progress/3`). Credit is computed right
  (`test/quest/truthbound_kill_credit_test.exs`).
* Captured or designed spawns of the seven: 22890 and 23051 in world 51 (4,470 m and 1,140 m from the
  marker, outside it); 22807 in world 22 only; 23050, 23052, 23053 and 22809 in no world. The marker is
  WorldLocation2 16347 (world 51, radius 71).
* `tools/designed_spawns/generate.py`, `place_top_ups`, skips a kill objective when any captured
  creature lies in its marker area (`if any(in_marker_area(p, mk) for p in captured_creatures[world])`).
  That area holds 52 captured spawns of other creatures (22456, 22458, ...), so nothing is topped up and
  nothing is written to `unplaced`. The 12 kills have no units to take.
* Separately, the bot's fight with 22807 (Holdout: Moodie Mysticism, world 22) was futile: its spells
  were refused with cast result 0x33 at 2.5 m. The meaning of 0x33 is not in the repository, so this is
  open and not part of the decision below.

**Decision: how the designed spawns cover a kill objective whose marker holds other creatures.**

1. **Narrow the rule.** Top up a kill objective when no captured spawn of its target creatures lies in
   its markers (not when no creature at all does). Regenerate `designed_spawns.json` and review the
   diff; it adds units to every kill objective of this shape, so the change is wide. Our lean if the
   capture's density is not the reason the rule exists.
2. **Hand-place one designed set for objective 7941 only.** Twelve units of the seven creatures on the
   marker ring, with a `basis` naming the objective. Narrow and quick, but a one-off rule outside the
   generator.
3. **Keep the rule and mark the quest as data-limited.** The quest stays unfinishable by a drill until
   a capture of those creatures exists. Accurate, and the least work.

## What is fixed on the branch (no decision needed)

Redmoon's Reekage 5576, objective 8221: SpellSuccess (type 11), Spell4 30832, TargetGroup 2591, a
FactionIdGroup (type 3, faction 390; the Marauders' faction 656 is its child). The server credited a cast
only through creature groups (`Relations.target_groups/1`), so no hit on a Marauder counted. The bot
planned no targets for the group, because `Knowledge.plan/1` used creature groups only, and cast at no
creature. Both are fixed, with `test/quest/faction_group_spell_test.exs`. Only two SpellSuccess objectives
in the client data have a faction group (8221 and 6761, Spell4 30173), and both gain credit.

## 3. Quest 5398 (The Ascendant Champion): the Eldan Teleporter that moves the player into zone 1288

**Evidence** (drill d05, Dominion warrior, overkill gear; objective 8051, the first of 5398).

* Objective 8051 is EnterZone (type 17), `data` 1288 (WorldZone "Truthbound Encampment"), marker
  WorldLocation2 17278 (world 51, zone 1175, at 2430.4, -996.4, 197.0). The text says "Use the Eldan
  Teleporter in the Truthbound Encampment to find ..."; objective 7969 follows it.
* The teleporter is a captured prop, creature 23442 "Q5398 - PE105 - W1318 - Eldan Teleporter (Prop -
  Outside) - Whitevale - Tract 2.5 - BB1", 7.3 m from the marker. It has no activate spell
  (`spell4IdActivate00` 0), so it is a pad, not a button.
* `eldan_teleporters.json` (32 pairs) has no pair for it: no `from` at 17278 or 23442, no `to` in zone
  1288. Its inside end is not in the captured spawns (no Eldan Teleporter is captured in zone 1288).
* The teleporter machinery (`BezgelorWorld.Teleporters`) moves a player only through a pair in that
  file. So stepping onto 23442 changes nothing.
* The bot's plan for EnterZone (`Knowledge.plan/1`, `{:zone, 1288}`) walks to a place in the zone and
  reports the zone change. The client then reports zone 1288 at the marker, and the server, whose zone
  map says 1175 there, ignores it (`BezgelorProtocol.WorldZone.compare/2`, "client reports zone 1288,
  the server has 1175 ... ignored"). The server takes a client report only for a subzone, a parent, or
  a zone with a WorldLocation2 marker standing there (`marker_here?/3`). Zone 1288 has none at that spot.
* The bot never walks onto the prop; the server would have moved it if a pair existed.

**Class.** Primarily a data gap: the Eldan Teleporter pair for this door is not in the data, and the
inside end (where the player lands in zone 1288) is not in the client data either. Secondarily a bot
gap: `{:zone, z}` never uses a teleporter that stands at the zone's marker. Server: correct as it is (the
zone map says 1175, and the report is ignored as designed).

**Decision: where the player lands in zone 1288.**

1. **A designed pair.** Add a teleporter from 23442 (or marker 17278) to a designed arrival inside zone
   1288, at WorldLocation2 31095 "Truthbound Encampment" (2538.2, -999.0, 137.3, radius 153; its own
   zone is 1175, so the arrival is a guess). Teleporter machinery and generator (`tools/teleporters/`)
   unchanged; the bot then steps onto the prop. Provenance `guess`. Our lean.
2. **A marker stand-in.** EnterZone 1288 is complete when the player stands in the area of WorldLocation2
   31095 (no teleport, no pair). Cheapest, but the quest's own "use the teleporter" step is skipped, and
   the zone the server records stays 1175.
3. **Data correction.** The client's zone map says 1288 at the marker (the client's report is 1288
   there). Add the marker to zone 1288 in the server's zone map, so the report is taken as the
   `marker_here?` rule. Changes where the server places players for every quest in zone 1288. Needs
   the zone geometry checked first.

## 4. Quest 5655 (drill d03): "never accepted" is the chain, not the accept

**Evidence.**

* 5655 has no prerequisite (`prerequisiteId` 0, `preq_level` 22), a level 25 requirement the bot met,
  and its giver is Victor Lazarin (creature 24937, spawn at 4001.0, -968.5, 223.0 in world 51, the
  receiver of 5689 and 5707 too). The drill's character was at 4028, -965, 165 at the start.
* The drill's chain was 5530, 5531, 5532, 5689, 5707, 5655. It completed 5530, 5531 and 5532 by 268 s,
  then spent 805 s on 5689 ("Datachrons of the Departed"), and the 1200 s budget ended with 5689 still
  accepted. 5707 and 5655 were never reached. The report had no blocker, since nothing was stuck.
* 5689 is a VirtualCollect (type 32): 15 kills of creatures in TargetGroup 3704 (Mutated Soldier 24745
  and others), with the item 159 dropping. The bot's fights with them were futile (the creatures lost
  ~10 to 20% HP per 20 s; "we 50000000/50000000", many `cast_refused_0xF`). The bot's fight log shows one Soldier killed in the 800 s on 5689 (at 864 s).
* `test/quest/chain_5655_accept_test.exs` shows that the server accepts 5655 for a level 25 Exile
  warrior once 5530 to 5707 are done, from its giver's sight. No gate of its own.

**Class.** Bot (combat speed on the chain's kill grind) and the drill's budget. Not an accept, prereq or
giver problem. The grind's damage is the open question; it shares the futile-fight pattern seen in other
drills (see section 2's 22807). Options: rerun d03 with a larger `--budget` (1800 s or more) to see 5655
accept and fail on CompleteEvent 163 (section 1); or treat the futile fights as a separate combat item.
