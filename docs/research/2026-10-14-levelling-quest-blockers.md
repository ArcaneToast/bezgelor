# Levelling quest blockers of the Dominion and Aurin runs (2026-10-14)

The two-hour Dominion and Aurin day-one runs (#308) stopped on quests in five groups. Each group had one
general cause; the fixes are rules, and the quests are the examples the tests and the replays use. The
issues: #342 (places), #343 (events of another kind), #344 (a trail), #345 (nothing to activate), #353
(a purchase), #354 (a giver that walks).

| Issue | Quests | Cause | Fix |
|---|---|---|---|
| #342 | Turn Up the Heat 5714, Mitey Infestation 5758, Into the Lab Below 5693, Deciphering the Unknown 6878, The Arboretum 8804 | Two causes. (a) 43 EnterArea (22) rows and 51 data-less ActivateEntity (5) rows have no map marker but a `questDirectionId`: the server has no trigger volumes, so nothing placed them and they could never complete (5693 and 5758, for a real player too). (b) EnterZone (17) is credited from the zone the client reports; the harness looked only for a marker in the exact zone, and "Exo-Lab 79" (WorldZone 1263) has none of its own but 41 in the zones inside it (1293, 1294, 1295), and 6878 and 8804 name a zone whose markers are in sub-zones. | QuestDirection.tbl and QuestDirectionEntry.tbl are extracted (`QuestDirection.json`, `QuestDirectionEntry.json`); `Info` places a marker-less EnterArea or data-less ActivateEntity objective at the first entry of its direction (`put_direction/2`). The harness walks to a marker in or inside the zone (or the zone's exit marker, or a spawn) and reports the innermost zone there, as the client does; the server credits the parents (unchanged). |
| #343 | Recognition of Faith 6606, Lost In The Woods 6890, Dark Moodie Magic 5501, A Vigilant Defense 6648 | CompleteEvent for events that are not open-world (an adventure, a dungeon). | Covered by the #310 work (commit not on `main` yet at the time of writing): a quest never waits for content its level cannot enter; the objective's marker stands in. Nothing done here. |
| #344 | Tracking Mistclaw 6584 | Objective 14166 (SucceedCSI) names Mistclaw's Trail, a unit with no activate spell, no activation prompt and Faction2 219; its ActionSet is "Q6584 Mistpaw's Ghosty Trail", a looping particle effect. No message can activate it, so the objective could not complete; Mistclaw himself (30928) is alive and killable, the bot only tried to fight the trail first and gave up the quest. | `ObjectiveRules.trail?/1`: a SucceedCSI with target markers (0x80), a marker, and a unit nothing can use is done by arriving in the marker. Five objectives are like this (14166, 7372 to 7374, 7913). Designed, guess. |
| #345 | No Refunds 6779, Into the Wild 5633, Dark Moodie Magic 5501 | (a) `ActivateEntity` whose `data` is a TargetGroup (8565: group 2815, the A37 Augmentors; about 30 rows) was matched only through `targetGroupIdRewardPane`. (b) Four sequential steps at one marker (6779) needed four movements. (c) The QuestAdvanceObjective spell effect (0x2A) was read as `dataBits00` = QuestObjective id; it is the Quest2 id, with `dataBits01` the objective's index in the quest. | (a) `matches?/3` counts a member of the group `data` names (a creature id wins over a group id). (b) `PlayerQuests.moved/3` repeats until the log stops changing: standing in the marker does the steps it unlocks, in order. (c) `Caster` emits `{:quest_advance_step, player, quest, index, amount}` and `PlayerQuests.objective_advanced/4` finds the objective; scripts keep the objective-id form. Read as (quest, index) the effect names an existing objective in 242 of 251 rows (116 by the old reading, by id collision), so the spell-effect route of the coverage grows from 13 to 100 ActivateEntity rows. 5501's tamper step is optional and the quest waits on #343. |
| #353 | Sobering Up 6612 | "Buy a bottle of Oxian Oil" is a VirtualCollect (virtual item 181) whose TargetGroup is the vendor Vern Virius. The vendor sells Item2 17861 "Oxian Oil" (Quest Item, type 170, from the archived Jabbithole page), but nothing connected a purchase to the virtual item, so the step stayed at 0 and the Mix-O-Matic step (Prerequisite 10759: "quest 6612 is at step 3") never opened. | `ClientVendorPurchase` tells the zone (`Instance.vendor_purchase/4`, after the purchase is saved); `ObjectiveRules.purchase_matches?/3` credits a VirtualCollect whose group holds the vendor for the item that is the virtual item's twin (same Item2Type, same name). Two objectives are like this (10245, 8319). |
| #354 | Baiting the Giant 6656 | Farmer Horato walks a spline 200 units long; the harness looked for him within 40 units of his spawn. Server and data are right (creature, designed Malverine at the Den, quest). | Harness: the search covers the patrol (`Knowledge.patrol_radius/3`). |

## Replays

Single-quest scenarios of the day-one harness (Dominion Mechari Warrior, `DAY_ONE_START_AT`,
`DAY_ONE_ONLY_QUESTS`; fast mode, the client oracle off for speed):

| Quest | Result before | Result now |
|---|---|---|
| 6584 Tracking Mistclaw | trail never credited, "fight futile" | completed in 20 s |
| 6612 Sobering Up (with 6664) | purchase and Mix-O-Matic stuck | completed in 10 s (one purchase, two CSI answers) |
| 6656 Baiting the Giant | giver "not found live" | completed in 50 s |
| 6779 No Refunds (with 6610) | steps stuck at the marker | completed in 2.5 s |
| 5633 Into the Wild | 69 s of activations without progress | completed in 7 s |
| 5693, 5758, 5714 Exo-Labs | places never found ("no marker or spawn") | all three completed (5693 in 2 s; 5714 and 5758 include the kills inside) |
| 6878 Deciphering the Unknown | EnterZone 406 not found | completed in 4 s |
| 8804 The Arboretum (Exile Aurin Esper, with 6296) | EnterZone 1477 not found | completed |
| 6656 with the old 40-unit search | "receiver not found live" (reproduced) | see above |

The command is in the harness documentation (`docs/research/2026-10-12-day-one.md`); for example

    cd apps/bezgelor_world
    DAY_ONE_FACTION=dominion DAY_ONE_RACE=mechari DAY_ONE_CLASSES=warrior DAY_ONE_MODES=fast \
      DAY_ONE_START_AT=22:-2440,-785,-3570:12 DAY_ONE_ONLY_QUESTS=6664,6612 DAY_ONE_STOP_AFTER=6664,6612 \
      ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one

The tests are `apps/bezgelor_world/test/quest/levelling_blockers_test.exs` (zone instances in Deradune with
the real data; every packet goes through the client parser when the oracle is available).

## Open questions

* **How a player gets into an Exo-Lab.** "Enter Exo-Lab 78 using the Eldan Teleporter": the labs sit
  under the hillside in the same world (WorldLocation2 y -1208 against -965 above), the doors are
  Platform entities (entity type 11, "Eldan Teleporter") and invisible units ("Generic Invisible
  Creature - Simple" 21956, "Invis Unit - Task Node - AI Use" 37590), and nothing in our server moves a player
  between them. The harness teleports; whether a person can get in is a client test (#381 style).
* **The first QuestDirection entry as the destination** is a reading, not a rule (see the registry entry
  `questDirectionId`): it holds for 5693 and 5758, and for objectives that have a marker the destination
  is the first entry as often as the last.
* **Trails** are a guess (designed-values.md, Quests): the client check is to follow the mist trail of
  Tracking Mistclaw and see whether "Follow the mist trail" completes where the trail ends.
* **The Veggie Cannon steps** (6779) were quest-ability casts that signalled a script; standing at the
  target stands in for the four.

## Client test checklist

Exile or Dominion character, GM commands `!character level`, `!teleport coordinates`:

1. Tracking Mistclaw (6584, level 7, Ellevar, Dominion): take it at Mistclaw's Fresh Kill (-3027 -816 -3806 in
   world 22), follow the mist trail to the end: objective 1 completes by arriving; Mistclaw is alive
   at (-3312 -773 -3953); kill him; turn in at Guardian Zelcon.
2. Sobering Up (6612, level 10, after The Infamous Corrigan Doon): buy "Oxian Oil" from Vern Virius (the
   Armor Shop): "Buy a bottle of Oxian Oil" completes at the purchase; collect Nap Nap Juice and
   Prayer Wine; the Mix-O-Matic opens only when all three are done.
3. Baiting the Giant (6656): Farmer Horato walks; the quest is offered anywhere along his path.
4. No Refunds (6779, after Glitterfur Assistance): talk to Watti Mozz (the designed spawn), stand at the target
   near the Glitterfur Caravan (-2620 -799 -3723): the four Veggie Cannon steps complete.
5. Into the Wild (5633, level 8): scout Wildwood Grove; the hidden steps follow the Augmentors you defeat.
6. Exo-Labs (5693, 5758, 5714, 6878, 8804): walk to the Eldan Teleporter at the Terminite Mound; does "Enter Exo-Lab"
   complete, and how do you get in?
