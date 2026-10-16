# Day one: warrior (Exile, human), strict mode, 2026-10-15 (4h)

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

This is the 4-hour rerun after the day-one bot's planner wedge was fixed (bez-cb5). With the fix, the run played the whole budget: its last quest event was at 13,619 s of the 14,461 s runtime (the tail was recovery from a run of deaths in Algoroc's group content). The Exile line ends lower than the Dominion's: its chain has more [GROUP 2+] kills and named targets a solo character cannot make (17 distinct blockers: the named-kill stuck objectives, two teleporter failures, Support Training's level-gated portal, and the known Mining Opportunity accept refusal).

| | |
|---|---|
| Commit | `0246e730` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 14461.4 s (budget 14400 s) |
| Quests | 118 completed of 130 attempted |
| Deaths | 152 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=exile ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

- Result: **stopped**; reached level **11** (target 15)
- Runtime: 14461.4 s (241.0 min)
- Character: %{id: 2300, level: 11, world: 51, deaths: 152, faction: 167, class: 1}
- Quests completed: 118; accepted but not completed: 12
- Blockers: 17 distinct (24 occurrences)
- Counters: action_set_in_combat 83, action_set_updates 5, activations 331, amps_taken 7, bags_full 184, cast_refused_0x33 81, cast_refused_0xF 175, casts 5923, client_packets_received 239178, combat_log_entries 8420, creatures_avoided 13, csi_answered 32, deaths 152, equipped_upgrades 5, fight_notes 36, fight_seconds 3199, fight_secs_died 502, fight_secs_futile 26, fight_secs_goal 12, fight_secs_killed 2659, fights_died 34, fights_futile 2, fights_goal 2, fights_killed 253, fights_unfinished 38, junk_deleted 11, kills 253, loot_granted 368, loot_offered 379, objective_attempts 282, quest_abilities_granted 10, quest_abilities_removed 9, quest_ability_casts 22, quests_completed 118, repairs 13, repairs_refused 3, retreats 55, server_warnings_by_tag %{"Ability" => 89, "Challenge" => 11, "Repair" => 3}, spells_started 13390, teleports 143, time_combat_s 3333, time_dialog_s 92, time_housekeeping_s 23, time_loot_s 251, time_overhead_s 140, time_pump_s 14300, time_recover_s 9444, time_stuck_s 2210, time_travel_s 437, time_using_s 742, training_room_entries 1, vacuums 196, xp_kill 10069, xp_kill_events 269, xp_other 578, xp_quest 30108, xp_rest_bonus 0, zone_changes 344

## Levels

| Level | At (s) |
|---|---|
| 3 | 3.3 |
| 4 | 583.9 |
| 5 | 973.1 |
| 6 | 1133.6 |
| 7 | 1475.0 |
| 8 | 2276.9 |
| 9 | 3122.8 |
| 10 | 4194.0 |
| 11 | 7431.2 |

## Worlds

- world 426 at 3.3 s (level 3)
- world 426 at 5.0 s (level 3)
- world 51 at 1009.3 s (level 5)
- world 22 at 1137.2 s (level 6)
- world 51 at 1141.7 s (level 6)
- world 3406 at 1478.3 s (level 7)
- world 51 at 1495.4 s (level 7)

## Quests completed

| # | Quest | Title | Level | Time (s) |
|---|---|---|---|---|
| 1 | 3480 | Reporting for Duty | 3 | 227.0 |
| 2 | 8961 | Wreckage Refuge | 3 | 0.6 |
| 3 | 3667 | The Tower | 3 | 2.0 |
| 4 | 3486 | Empowered Tower | 3 | 104.7 |
| 5 | 10138 | Stormy Weather | 3 | 0.6 |
| 6 | 3689 | Body in the Snow | 3 | 0.6 |
| 7 | 3671 | Setting Up Camp | 4 | 0.6 |
| 8 | 3668 | Indigenous Intelligence | 4 | 236.8 |
| 9 | 3741 | Scattered Supplies | 4 | 20.6 |
| 10 | 3886 | Fiery Distraction | 4 | 14.3 |
| 11 | 3797 | Securing the Area | 4 | 137.7 |
| 12 | 4526 | Spatial Anomaly | 4 | 2.0 |
| 13 | 3673 | Contact with Thayd | 4 | 9.5 |
| 14 | 8960 | Finding the Primal Disruptor | 4 | 0.6 |
| 15 | 3712 | Final Farewell | 4 | 0.6 |
| 16 | 3487 | Shellshock! | 5 | 217.3 |
| 17 | 3963 | More Important Than Revenge | 5 | 2.6 |
| 18 | 3781 | Captives of the Dominion | 5 | 6.2 |
| 19 | 8962 | A Banner Day | 5 | 0.6 |
| 20 | 3670 | Calm Before the Storm | 5 | 1.0 |
| 21 | 3780 | Deadstar Annihilation | 6 | 85.9 |
| 22 | 9153 | A Widow's Closure | 4 | 0.6 |
| 23 | 4949 | Tree Hugger | 6 | 15.3 |
| 24 | 4948 | Release the Hounds  | 6 | 10.7 |
| 25 | 4544 | Sweep and Clear | 6 | 10.3 |
| 26 | 10126 | Expedition: They Came from Fragment Zero! | 6 | 5.3 |
| 27 | 6680 | Nature's Nightlight | 6 | 4.4 |
| 28 | 9087 | Touring Woodhaven | 6 | 5.7 |
| 29 | 6679 | Flower Brigade | 6 | 145.1 |
| 30 | 6674 | Catch and Release | 6 | 22.5 |
| 31 | 6675 | From the Ashes of Greenbough | 6 | 16.7 |
| 32 | 6671 | A Fiery Escape | 6 | 7.8 |
| 33 | 6670 | Reclaiming Greenbough | 6 | 82.4 |
| 34 | 6678 | Dear to My Heart | 6 | 2.8 |
| 35 | 6677 | Restoring the Balance | 6 | 22.6 |
| 36 | 10071 | Support Training: Tanking | 6 | 20.5 |
| 37 | 9452 | Venture into Algoroc! | 6 | 1.2 |
| 38 | 9164 | Touring Tremor Ridge | 6 | 4.7 |
| 39 | 4520 | Tremor Ridge Kidnappings | 6 | 46.5 |
| 40 | 4609 | The Loftite Hunt Begins | 6 | 0.6 |
| 41 | 4541 | Troublesome Tremors | 6 | 11.0 |
| 42 | 8953 | The Algoroc Accord | 6 | 0.6 |
| 43 | 4523 | Local Loftite Discoveries | 6 | 4.2 |
| 44 | 5317 | An Eye for the Color | 6 | 0.8 |
| 45 | 4519 | Protostar SOS | 7 | 1.0 |
| 46 | 4525 | Repairing the Core | 7 | 11.1 |
| 47 | 4528 | Bots Can't Swim | 7 | 7.5 |
| 48 | 4527 | Irradiated Creatures | 7 | 48.3 |
| 49 | 4530 | Protostar Pure Loftite Survey | 7 | 14.6 |
| 50 | 4536 | Yeti Extermination | 7 | 42.4 |
| 51 | 4946 | Dragged Off.... | 7 | 14.1 |
| 52 | 4951 | Weapons of War | 7 | 8.2 |
| 53 | 6619 | The Watcher's Way | 7 | 3.6 |
| 54 | 6618 | Sanctuary Enshrined | 7 | 12.4 |
| 55 | 8860 | The Protectors of Celestion | 6 | 1140.9 |
| 56 | 6620 | Predators and Prey | 7 | 121.7 |
| 57 | 6621 | Tools of the Trade | 7 | 14.9 |
| 58 | 6623 | Stitched Together | 7 | 11.3 |
| 59 | 6628 | A Heralded Horn | 7 | 34.6 |
| 60 | 6629 | Watcher's Warning | 7 | 107.7 |
| 61 | 9025 | An Explorer's Delicacy | 7 | 0.6 |
| 62 | 6626 | End of the Elders | 8 | 23.0 |
| 63 | 6797 | Tampered Signals | 8 | 12.5 |
| 64 | 6622 | Preyfinder's Demise | 8 | 44.5 |
| 65 | 6660 | Information Extraction | 8 | 49.3 |
| 66 | 6661 | Moodie Necropsy | 8 | 10.0 |
| 67 | 6662 | Grave Robbery | 8 | 8.5 |
| 68 | 6663 | Relic Calling | 8 | 20.9 |
| 69 | 6668 | Science Lesson | 8 | 5.5 |
| 70 | 6666 | Bad Vibes | 8 | 7.0 |
| 71 | 6669 | Dance, Moodie, Dance | 8 | 2.6 |
| 72 | 6665 | Vegging Out | 8 | 35.6 |
| 73 | 6659 | A Visit to the Doctor | 8 | 1.2 |
| 74 | 4971 | Marooned | 8 | 4.8 |
| 75 | 3786 | Technical Difficulties | 8 | 15.0 |
| 76 | 4952 | DRED Reckoning | 8 | 45.8 |
| 77 | 3785 | Unwelcome Guests | 8 | 93.9 |
| 78 | 3765 | He's the Brains | 8 | 69.9 |
| 79 | 3771 | Disturbing Data | 8 | 54.1 |
| 80 | 4538 | Expensive Diet | 8 | 177.6 |
| 81 | 3782 | Dead Silence | 8 | 1.9 |
| 82 | 4714 | Miner Savior | 9 | 50.3 |
| 83 | 5024 | Rotten Roan | 9 | 10.9 |
| 84 | 3912 | Roan Killers | 9 | 193.8 |
| 85 | 4764 | A Noble Deed | 9 | 3.8 |
| 86 | 4780 | Sizing Up the Situation | 9 | 0.6 |
| 87 | 5234 | Alerting the Judge | 9 | 0.6 |
| 88 | 4109 | Stop the Drilling | 9 | 32.8 |
| 89 | 6998 | Gargantuan Tale | 9 | 22.1 |
| 90 | 6999 | Hijunga Defenses | 9 | 188.0 |
| 91 | 7000 | Rowsdower at Stake | 9 | 67.0 |
| 92 | 7002 | Breaking Free | 9 | 85.3 |
| 93 | 7055 | Wayfarer's Passage | 9 | 40.2 |
| 94 | 7003 | Swapping Troubles | 9 | 152.9 |
| 95 | 7004 | Biting Back | 9 | 670.4 |
| 96 | 7006 | On to Sylvan Glade | 9 | 40.1 |
| 97 | 7022 | Herbal Remedy | 9 | 44.7 |
| 98 | 7357 | Trials of a Matria | 9 | 39.3 |
| 99 | 7023 | Sylvan Test of Spirit | 9 | 149.7 |
| 100 | 7024 | Sylvan Test of Courage | 9 | 93.7 |
| 101 | 7025 | Sylvan Test of Heart | 9 | 134.4 |
| 102 | 6968 | Gather the Crew | 10 | 113.5 |
| 103 | 6969 | Making Contact | 10 | 146.9 |
| 104 | 6974 | Of Augmentation and Aggression | 10 | 550.6 |
| 105 | 6970 | Follow the Data | 10 | 150.2 |
| 106 | 6971 | A Taste of Augmentation | 10 | 120.6 |
| 107 | 6972 | Caretaker Showdown | 10 | 243.5 |
| 108 | 9763 | [Dungeon] Protogames Preparations | 10 | 0.7 |
| 109 | 6975 | GOOPed! | 10 | 1530.1 |
| 110 | 6973 | Careful Pickings | 10 | 50.5 |
| 111 | 5034 | The Lurking Terror | 10 | 246.1 |
| 112 | 4723 | Thieving Skeech | 10 | 71.1 |
| 113 | 3915 | A Freebot Puzzle | 10 | 92.5 |
| 114 | 4711 | Prohibition | 10 | 52.1 |
| 115 | 3927 | The War On Slush | 10 | 515.6 |
| 116 | 3925 | Slushed Away | 10 | 882.2 |
| 117 | 8857 | Crushing the Crowes | 10 | 19.7 |
| 118 | 4718 | Rummage for Clues | 10 | 50.2 |

## Quests not completed

| Quest | Title | Level | Last state |
|---|---|---|---|
| 6672 | Greenbough Guardian | 6 | accepted |
| 3777 | By Leaps and Bounds | 6 | accepted |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted |
| 6667 | Moodoo Voodoo | 8 | accepted |
| 3766 | They're Back! | 8 | accepted |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | accepted |
| 5408 | A Grim Inquisition | 11 | accepted |
| 4743 | Fiery Vengeance | 11 | accepted |
| 4029 | Choppin' Down Stumpkins | 11 | accepted |
| 5284 | Mining Opportunity | 8 | offered |

## Blockers

- **objective_stuck** ×1 (quest 6672 (Greenbough Guardian), objective 10392): activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 3777 (By Leaps and Bounds), objective 4859): activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (181 s last)

- **objective_stuck** ×1 (quest 7613 (WANTED: Grevitch the Gruesome [GROUP 2+]), objective 13866): kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last)

- **spell_not_known** ×3 (quest 6667, objective 10488): SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list

- **objective_stuck** ×1 (quest 6667 (Moodoo Voodoo), objective 10488): {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last)

- **accept_refused** ×1 (quest 5284 (Mining Opportunity)): no ServerQuestStateChange Accepted from "Loftite" Pike (21146)

- **unsupported_objective** ×1 (quest 3766 (They're Back!), objective 4855): {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last)

- **objective_stuck** ×1 (quest 3889 (WANTED: Demonclaw [GROUP 2+]), objective 5057): kill [13639]; objective text: "Find and kill $(creature=13639)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 7001 (WANTED: Gormash the Lopp-Crusher [GROUP 2+]), objective 12705): kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last)

- **spell_not_known** ×1 (quest 7023, objective 12879): SpellSuccess needs Spell4 36715 (base 22190): not on the quest tracker, not in the ability list

- **teleport_failed** ×1: no ServerChangeWorld or ServerLoadingScreen for world 51 {2711.002, -927.1533, -2345.442}; server said [""]

- **action_set_refused** ×6: ClientRequestActionSetChanges refused (result 0x1B): las [18309, 37968, 38017, 18359, 19778, 37245, 39339, 18578] tiers %{18309 => 2} amps [28]
    > [Ability] Day36: changes refused: :player_is_dead

- **teleport_failed** ×1: no ServerChangeWorld or ServerLoadingScreen for world 51 {3830.174, -842.2667, -1714.659}; server said [""]

- **objective_stuck** ×1 (quest 3913 (WANTED: Blackpaw [GROUP 2+]), objective 5097): kill [13803]; objective text: "Kill $(creature=13803)"; progress 0/1 after 3 attempts (0 s last)

- **teleport_failed** ×1: no ServerChangeWorld or ServerLoadingScreen for world 51 {4440.15, -1105.721, -3939.031}; server said [""]
    > [Challenge] Character 2300 activate 58 refused: cooldown

- **objective_stuck** ×1 (quest 5408 (A Grim Inquisition), objective 7910): kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 4743 (Fiery Vengeance), objective 6553): activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (220 s last)

## Notes

- created Day36 (character 2300) from CharacterCreation 339; ServerCharacterCreate world 426
- [584 s, level 4] action set: [18309, 37968, 38017, 18359], tiers %{}, AMPs []
- [827 s, level 4] fight futile: creature 11951 "Dominion Swordsman{p:Dominion Swordsmen}" L6 hp 884/884 -> 447/884 after 16 s, 39 casts; we 164/1445; distance 0; ai :combat, faction 170, flags nil, shield nil
- [833 s, level 4] fight died: creature 11951 "Dominion Swordsman{p:Dominion Swordsmen}" L6 hp 447/884 -> 56/884 after 6 s, 14 casts; we 0/1445; distance 2; ai :combat, faction 170, flags nil, shield nil
- [973 s, level 5] action set: [18309, 37968, 38017, 18359, 19778], tiers %{}, AMPs []
- [1140 s, level 6] back to world 51 (the run was taken to world 22)
- [1448 s, level 6] fight futile: creature 30840 "Firestorm Flingatron" L1 hp 261/261 -> 261/261 after 10 s, 19 casts; we 2044/2265; distance 3; ai :idle, faction 219, flags nil, shield nil
- [1475 s, level 7] action set: [18309, 37968, 38017, 18359, 19778, 37245], tiers %{}, AMPs []
- [1494 s, level 7] 10071 "Support Training: Tanking" is turned in in world 51
- [1494 s, level 7] back to world 51 to hand in quests
- [2718 s, level 8] fight died: creature 37213 "Grevitch the Gruesome" L9 hp 10989/10989 -> 6569/10989 after 43 s, 81 casts; we 0/2665; distance 2; ai :combat, faction 195, flags nil, shield nil
- [2785 s, level 8] fight died: creature 37213 "Grevitch the Gruesome" L9 hp 10989/10989 -> 6299/10989 after 43 s, 81 casts; we 0/2665; distance 3; ai :combat, faction 195, flags nil, shield nil
- [2785 s, level 8] avoiding creature 37213 "Grevitch the Gruesome" (L9, 10989 health): it has killed us twice
- [2824 s, level 8] repair at "Trader Lukadat": :server_repair_completed 
- [3197 s, level 9] action set: [18309, 37968, 38017, 18359, 19778, 37245, 39339], tiers %{}, AMPs []
- [3522 s, level 9] fight died: creature 13639 "Demonclaw" L9 hp 10667/10667 -> 7144/10667 after 30 s, 41 casts; we 0/2865; distance 2; ai :combat, faction 189, flags nil, shield nil
- [3618 s, level 9] fight died: creature 13639 "Demonclaw" L9 hp 10667/10667 -> 5871/10667 after 45 s, 70 casts; we 0/2865; distance 0; ai :combat, faction 189, flags nil, shield nil
- [3618 s, level 9] avoiding creature 13639 "Demonclaw" (L9, 10667 health): it has killed us twice
- [3697 s, level 9] repair at "Merchant Clara Clearfield": :server_repair_completed 
- [4194 s, level 10] action set: [18309, 37968, 38017, 18359, 19778, 37245, 39339, 18578], tiers %{18309 => 2}, AMPs [16, 17, 18, 23, 24, 25, 27]
- [4316 s, level 10] fight died: creature 32894 "Gormash the Lopp-Crusher" L10 hp 13099/13099 -> 7490/13099 after 50 s, 68 casts; we 0/3065; distance 0; ai :combat, faction 242, flags nil, shield nil
- [4387 s, level 10] fight died: creature 32894 "Gormash the Lopp-Crusher" L10 hp 13099/13099 -> 8443/13099 after 43 s, 61 casts; we 0/3065; distance 2; ai :combat, faction 242, flags nil, shield nil
- [4387 s, level 10] avoiding creature 32894 "Gormash the Lopp-Crusher" (L10, 13099 health): it has killed us twice
- [4445 s, level 10] repair at "Trader Lukadat": :server_repair_completed 
- [5348 s, level 10] fight died: creature 32912 "Tanglemore Gobbler" L10 hp 2716/2716 -> 2716/2716 after 0 s, 0 casts; we 0/3065; distance 2; ai :idle, faction 574, flags nil, shield nil
- [5538 s, level 10] fight died: creature 32912 "Tanglemore Gobbler" L10 hp 2716/2716 -> 2716/2716 after 0 s, 0 casts; we 0/3065; distance 3; ai :idle, faction 574, flags nil, shield nil
- [5538 s, level 10] avoiding creature 32912 "Tanglemore Gobbler" (L10, 2716 health): it has killed us twice
- [6364 s, level 10] repair at "Armorer Rogall": :server_repair_completed 
- [7892 s, level 11] repair at "Merchant Windstem": :server_repair_completed 
- [8156 s, level 11] fight died: creature 61526 "N22 Servitor" L11 hp 2637/2637 -> 2637/2637 after 0 s, 0 casts; we 0/3265; distance 3; ai :idle, faction 1180, flags nil, shield nil
- [8201 s, level 11] repair at "Merchant Windstem": :server_generic_error 11
- [8308 s, level 11] repair at "Merchant Windstem": :server_repair_completed 
- [8371 s, level 11] fight died: creature 61526 "N22 Servitor" L11 hp 2637/2637 -> 918/2637 after 9 s, 13 casts; we 0/3265; distance 2; ai :combat, faction 1180, flags nil, shield nil
- [8371 s, level 11] avoiding creature 61526 "N22 Servitor" (L11, 2637 health): it has killed us twice
- [8588 s, level 11] fight died: creature 32683 "N22 Protector" L11 hp 3290/3290 -> 1702/3290 after 9 s, 13 casts; we 0/3265; distance 2; ai :combat, faction 1180, flags nil, shield nil
- [8714 s, level 11] fight died: creature 32683 "N22 Protector" L11 hp 3290/3290 -> 625/3290 after 14 s, 21 casts; we 0/3265; distance 2; ai :combat, faction 1180, flags nil, shield nil
- [8714 s, level 11] avoiding creature 32683 "N22 Protector" (L11, 3290 health): it has killed us twice
- [8953 s, level 11] fight died: creature 61437 "N22 Executioner" L11 hp 3321/3321 -> 695/3321 after 14 s, 21 casts; we 0/3265; distance 3; ai :combat, faction 1180, flags nil, shield nil
- [9192 s, level 11] fight died: creature 32684 "N22 Augmentor" L11 hp 2688/2688 -> 88/2688 after 14 s, 21 casts; we 0/3265; distance 3; ai :combat, faction 1180, flags nil, shield nil
- [9237 s, level 11] repair at "Merchant Brello": :server_generic_error 11
- [9347 s, level 11] repair at "Merchant Brello": :server_repair_completed 
- [9572 s, level 11] fight died: creature 14136 "The Lurking Terror" L11 hp 4080/4080 -> 3946/4080 after 0 s, 1 casts; we 0/3265; distance 2; ai :combat, faction 501, flags nil, shield nil
- [9882 s, level 11] repair at "Merchant Holdster": :server_repair_completed 
- [10021 s, level 11] repair at "Merchant Windsmith": :server_repair_completed 
- [10146 s, level 11] fight died: creature 20960 "Crowe Attack Dagun{p:Crow Attack Dagun}" L10 hp 1830/1830 -> 1308/1830 after 4 s, 7 casts; we 0/3265; distance 2; ai :combat, faction 1228, flags nil, shield nil
- [10280 s, level 11] fight died: creature 20955 "Crowe Blademaster" L11 hp 2215/2215 -> 320/2215 after 9 s, 12 casts; we 0/3265; distance 3; ai :combat, faction 1228, flags nil, shield nil
- [10795 s, level 11] fight died: creature 20953 "Crowe Swordsman{p:Crowe Swordsmen}" L10 hp 2881/2881 -> 315/2881 after 16 s, 24 casts; we 0/3265; distance 0; ai :combat, faction 1228, flags nil, shield nil
- [11027 s, level 11] fight died: creature 20953 "Crowe Swordsman{p:Crowe Swordsmen}" L10 hp 2881/2881 -> 1492/2881 after 9 s, 13 casts; we 0/3265; distance 2; ai :combat, faction 1228, flags nil, shield nil
- [11027 s, level 11] avoiding creature 20953 "Crowe Swordsman{p:Crowe Swordsmen}" (L10, 2881 health): it has killed us twice
- [11028 s, level 11] repair at "Merchant Lilyford": :server_repair_completed 
- [11289 s, level 11] fight died: creature 20960 "Crowe Attack Dagun{p:Crow Attack Dagun}" L10 hp 1830/1830 -> 1010/1830 after 6 s, 9 casts; we 0/3265; distance 2; ai :combat, faction 1228, flags nil, shield nil
- [11289 s, level 11] avoiding creature 20960 "Crowe Attack Dagun{p:Crow Attack Dagun}" (L10, 1830 health): it has killed us twice
- [11668 s, level 11] fight died: creature 13803 "Blackpaw" L11 hp 14833/14833 -> 13451/14833 after 7 s, 11 casts; we 0/3265; distance 2; ai :combat, faction 327, flags nil, shield nil
- [11784 s, level 11] fight died: creature 13803 "Blackpaw" L11 hp 14833/14833 -> 10567/14833 after 22 s, 35 casts; we 0/3265; distance 2; ai :combat, faction 327, flags nil, shield nil
- [11784 s, level 11] avoiding creature 13803 "Blackpaw" (L11, 14833 health): it has killed us twice
- [11785 s, level 11] repair at "Merchant Holdster": :server_repair_completed 
- [12090 s, level 11] fight died: creature 20901 "Grim Overseer" L11 hp 2561/2561 -> 2561/2561 after 0 s, 0 casts; we 0/3265; distance 2; ai :combat, faction 714, flags nil, shield nil
- [12302 s, level 11] fight died: creature 61605 "Grim Controller" L12 hp 3656/3656 -> 399/3656 after 14 s, 21 casts; we 0/3265; distance 3; ai :combat, faction 714, flags nil, shield nil
- [12421 s, level 11] fight died: creature 61605 "Grim Controller" L12 hp 3656/3656 -> 1895/3656 after 6 s, 9 casts; we 0/3265; distance 3; ai :combat, faction 714, flags nil, shield nil
- [12421 s, level 11] avoiding creature 61605 "Grim Controller" (L12, 3656 health): it has killed us twice
- [12676 s, level 11] fight died: creature 20902 "Headmistress Hilda Grim" L12 hp 3840/3840 -> 2700/3840 after 6 s, 9 casts; we 0/3265; distance 3; ai :combat, faction 714, flags nil, shield nil
- [12782 s, level 11] fight died: creature 20902 "Headmistress Hilda Grim" L12 hp 3840/3840 -> 1425/3840 after 12 s, 18 casts; we 0/3265; distance 2; ai :combat, faction 714, flags nil, shield nil
- [12782 s, level 11] avoiding creature 20902 "Headmistress Hilda Grim" (L12, 3840 health): it has killed us twice
- [12828 s, level 11] repair at "Merchant Brookstone Clemons": :server_generic_error 11
- [12907 s, level 11] repair at "Merchant Brookstone Clemons": :server_repair_completed 
- [13009 s, level 11] fight died: creature 17397 "Cartel Slaver Shack" L10 hp 2473/2473 -> 1394/2473 after 6 s, 9 casts; we 0/3265; distance 2; ai :combat, faction 219, flags nil, shield nil
- [13489 s, level 11] fight died: creature 17398 "Cartel Slaver Shack" L10 hp 2473/2473 -> 51/2473 after 17 s, 24 casts; we 0/3265; distance 2; ai :combat, faction 219, flags nil, shield nil
- [13753 s, level 11] fight died: creature 61601 "Pinewrath Stumpmaker" L12 hp 4540/4540 -> 679/4540 after 21 s, 33 casts; we 0/3265; distance 2; ai :combat, faction 502, flags nil, shield nil
- [13754 s, level 11] repair at "Merchant Brookstone Clemons": :server_repair_completed 
- [13870 s, level 11] fight died: creature 61601 "Pinewrath Stumpmaker" L12 hp 4540/4540 -> 1557/4540 after 21 s, 34 casts; we 0/3265; distance 3; ai :combat, faction 502, flags nil, shield nil
- [13870 s, level 11] avoiding creature 61601 "Pinewrath Stumpmaker" (L12, 4540 health): it has killed us twice
- [14099 s, level 11] fight died: creature 20931 "Pinewrath Barktooth" L12 hp 2452/2452 -> 1294/2452 after 3 s, 5 casts; we 0/3265; distance 2; ai :combat, faction 502, flags nil, shield nil
- [14328 s, level 11] fight died: creature 20931 "Pinewrath Barktooth" L12 hp 2452/2452 -> 1365/2452 after 3 s, 5 casts; we 0/3265; distance 2; ai :combat, faction 502, flags nil, shield nil
- [14328 s, level 11] avoiding creature 20931 "Pinewrath Barktooth" (L12, 2452 health): it has killed us twice
- [14461 s, level 11] time budget (14400 s) spent during a step at level 11: stopped

## Content readiness (static: tables and spawn lists)

307 of 313 quests have no static issue. With issues:

| Quest | Level | Title | Issues |
|---|---|---|---|
| 10510 | 3 | Learning to Shop | objective 21267: location objective without a map marker |
| 6675 | 6 | From the Ashes of Greenbough | objective 13432 (type 10): no creatures named |
| 6620 | 7 | Predators and Prey | objective 10516 (type 10): no creatures named |
| 3766 | 8 | They're Back! | objective 4855: location objective without a map marker |
| 4947 | 14 | Crash Site Chaos | objective 7259 (type 10): no creatures named |
| 4753 | 15 | Defense Breach | objective 17804 (type 14): no creatures named |
