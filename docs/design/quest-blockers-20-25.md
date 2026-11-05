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
