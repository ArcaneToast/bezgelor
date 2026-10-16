# Day one: engineer (Exile), strict mode - 4h

An automated headless client created a fresh Exile Human Engineer (veteran start, Northern Wilds) and
levelled for up to 4 hours against the strict-mode ruleset, taking every quest it could work and
fighting with its own ability kit. This is the third class of the level 1-15 levelling wave; the
engineer is the first class to reach the day-one target of level 15.

| | |
|---|---|
| Commit | 001bed21 |
| Class / Race | Engineer / Human (Exile, veteran start) |
| Start | world 426 (Northern Wilds) at level 3 |
| Result | reached_target - level 15/15 in 10015.6 s (2h47m) |
| Quests | 175 completed, 13 accepted but not completed |
| Deaths | 78 |
| Reproduce | `DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one` |


- Result: **reached_target**; reached level **15** (target 15)
- Runtime: 10015.6 s (166.9 min)
- Character: %{id: 2301, level: 15, faction: 167, world: 51, class: 2, deaths: 78}
- Quests completed: 175; accepted but not completed: 13
- Blockers: 13 distinct (13 occurrences)
- Counters: action_set_in_combat 20, action_set_updates 10, activations 431, amps_taken 12, bags_full 255, cast_refused_0x33 172, cast_refused_0xF 3, casts 4596, client_packets_received 313635, combat_log_entries 16542, creatures_avoided 6, csi_answered 37, deaths 78, equipped_upgrades 7, fight_notes 32, fight_seconds 5353, fight_secs_died 605, fight_secs_futile 10, fight_secs_goal 14, fight_secs_killed 3944, fight_secs_timeout 780, fights_died 18, fights_futile 1, fights_goal 2, fights_killed 325, fights_timeout 13, fights_unfinished 34, junk_deleted 18, kills 325, loot_granted 569, loot_offered 579, objective_attempts 410, quest_abilities_granted 14, quest_abilities_removed 14, quest_ability_casts 55, quests_completed 175, repairs 8, repairs_refused 1, retreats 33, server_warnings_by_tag %{"Ability" => 20, "Challenge" => 13, "Repair" => 1}, spells_started 18667, teleports 144, time_combat_s 5498, time_dialog_s 112, time_housekeeping_s 13, time_loot_s 305, time_overhead_s 276, time_pump_s 9835, time_recover_s 2356, time_stuck_s 2153, time_travel_s 411, time_using_s 1045, training_room_entries 1, vacuums 285, xp_kill 26138, xp_kill_events 351, xp_other 1632, xp_quest 72240, xp_rest_bonus 0, zone_changes 403

## Levels

| Level | At (s) |
|---|---|
| 3 | 3.7 |
| 4 | 287.2 |
| 5 | 594.0 |
| 6 | 774.2 |
| 7 | 1625.7 |
| 8 | 2025.8 |
| 9 | 3029.0 |
| 10 | 4067.4 |
| 11 | 5157.9 |
| 12 | 6621.4 |
| 13 | 7886.4 |
| 14 | 9343.0 |
| 15 | 10015.2 |

## Worlds

- world 426 at 3.7 s (level 3)
- world 426 at 5.4 s (level 3)
- world 51 at 631.8 s (level 5)
- world 22 at 1347.4 s (level 6)
- world 51 at 1351.8 s (level 6)
- world 3406 at 1668.8 s (level 7)
- world 51 at 1688.2 s (level 7)
- world 51 at 9449.8 s (level 14)

## Quests completed

| # | Quest | Title | Level | Time (s) |
|---|---|---|---|---|
| 1 | 3480 | Reporting for Duty | 3 | 128.4 |
| 2 | 3667 | The Tower | 3 | 2.0 |
| 3 | 3486 | Empowered Tower | 3 | 54.2 |
| 4 | 8961 | Wreckage Refuge | 3 | 0.6 |
| 5 | 10138 | Stormy Weather | 3 | 0.6 |
| 6 | 3689 | Body in the Snow | 3 | 0.6 |
| 7 | 3671 | Setting Up Camp | 4 | 0.6 |
| 8 | 3712 | Final Farewell | 4 | 19.6 |
| 9 | 4526 | Spatial Anomaly | 4 | 2.0 |
| 10 | 3741 | Scattered Supplies | 4 | 20.6 |
| 11 | 3886 | Fiery Distraction | 4 | 14.3 |
| 12 | 3797 | Securing the Area | 4 | 72.3 |
| 13 | 3673 | Contact with Thayd | 4 | 9.5 |
| 14 | 8960 | Finding the Primal Disruptor | 4 | 0.6 |
| 15 | 3670 | Calm Before the Storm | 5 | 1.0 |
| 16 | 3487 | Shellshock! | 5 | 203.4 |
| 17 | 3963 | More Important Than Revenge | 5 | 2.6 |
| 18 | 3781 | Captives of the Dominion | 5 | 8.9 |
| 19 | 8962 | A Banner Day | 5 | 0.6 |
| 20 | 3780 | Deadstar Annihilation | 6 | 80.0 |
| 21 | 9153 | A Widow's Closure | 4 | 0.6 |
| 22 | 4949 | Tree Hugger | 6 | 16.9 |
| 23 | 4948 | Release the Hounds  | 6 | 10.7 |
| 24 | 4544 | Sweep and Clear | 6 | 19.9 |
| 25 | 4609 | The Loftite Hunt Begins | 6 | 0.6 |
| 26 | 4541 | Troublesome Tremors | 6 | 11.0 |
| 27 | 10126 | Expedition: They Came from Fragment Zero! | 6 | 4.6 |
| 28 | 6680 | Nature's Nightlight | 6 | 4.4 |
| 29 | 9087 | Touring Woodhaven | 6 | 5.7 |
| 30 | 6679 | Flower Brigade | 6 | 154.5 |
| 31 | 6674 | Catch and Release | 6 | 22.5 |
| 32 | 6675 | From the Ashes of Greenbough | 6 | 16.7 |
| 33 | 6671 | A Fiery Escape | 6 | 9.4 |
| 34 | 6670 | Reclaiming Greenbough | 6 | 51.8 |
| 35 | 6678 | Dear to My Heart | 6 | 2.8 |
| 36 | 6677 | Restoring the Balance | 6 | 22.6 |
| 37 | 10071 | Support Training: Tanking | 6 | 22.8 |
| 38 | 9452 | Venture into Algoroc! | 6 | 1.2 |
| 39 | 9164 | Touring Tremor Ridge | 6 | 4.7 |
| 40 | 4520 | Tremor Ridge Kidnappings | 6 | 46.9 |
| 41 | 8953 | The Algoroc Accord | 6 | 0.6 |
| 42 | 4523 | Local Loftite Discoveries | 6 | 4.2 |
| 43 | 5317 | An Eye for the Color | 6 | 0.8 |
| 44 | 4519 | Protostar SOS | 7 | 1.0 |
| 45 | 4525 | Repairing the Core | 7 | 11.1 |
| 46 | 4528 | Bots Can't Swim | 7 | 7.5 |
| 47 | 4527 | Irradiated Creatures | 7 | 52.5 |
| 48 | 4530 | Protostar Pure Loftite Survey | 7 | 14.6 |
| 49 | 4536 | Yeti Extermination | 7 | 25.1 |
| 50 | 4946 | Dragged Off.... | 7 | 14.1 |
| 51 | 4951 | Weapons of War | 7 | 8.2 |
| 52 | 6619 | The Watcher's Way | 7 | 3.5 |
| 53 | 6618 | Sanctuary Enshrined | 7 | 12.4 |
| 54 | 8860 | The Protectors of Celestion | 6 | 545.4 |
| 55 | 6620 | Predators and Prey | 7 | 116.5 |
| 56 | 6621 | Tools of the Trade | 7 | 14.9 |
| 57 | 6623 | Stitched Together | 7 | 11.3 |
| 58 | 6628 | A Heralded Horn | 7 | 34.1 |
| 59 | 6629 | Watcher's Warning | 7 | 78.8 |
| 60 | 9025 | An Explorer's Delicacy | 7 | 0.6 |
| 61 | 6626 | End of the Elders | 8 | 22.2 |
| 62 | 6797 | Tampered Signals | 8 | 12.5 |
| 63 | 6622 | Preyfinder's Demise | 8 | 33.5 |
| 64 | 6660 | Information Extraction | 8 | 30.4 |
| 65 | 6661 | Moodie Necropsy | 8 | 10.0 |
| 66 | 6662 | Grave Robbery | 8 | 8.5 |
| 67 | 6663 | Relic Calling | 8 | 23.9 |
| 68 | 6668 | Science Lesson | 8 | 5.5 |
| 69 | 6666 | Bad Vibes | 8 | 7.0 |
| 70 | 6669 | Dance, Moodie, Dance | 8 | 2.6 |
| 71 | 6667 | Moodoo Voodoo | 8 | 298.3 |
| 72 | 6665 | Vegging Out | 8 | 37.0 |
| 73 | 6659 | A Visit to the Doctor | 8 | 1.2 |
| 74 | 4971 | Marooned | 8 | 4.8 |
| 75 | 5284 | Mining Opportunity | 8 | 0.6 |
| 76 | 3786 | Technical Difficulties | 8 | 15.0 |
| 77 | 4952 | DRED Reckoning | 8 | 37.9 |
| 78 | 3785 | Unwelcome Guests | 8 | 56.5 |
| 79 | 3765 | He's the Brains | 8 | 71.6 |
| 80 | 3771 | Disturbing Data | 8 | 52.2 |
| 81 | 4538 | Expensive Diet | 8 | 135.3 |
| 82 | 3782 | Dead Silence | 8 | 1.9 |
| 83 | 4714 | Miner Savior | 9 | 115.4 |
| 84 | 5024 | Rotten Roan | 9 | 10.9 |
| 85 | 3912 | Roan Killers | 9 | 196.6 |
| 86 | 4764 | A Noble Deed | 9 | 3.8 |
| 87 | 4780 | Sizing Up the Situation | 9 | 0.6 |
| 88 | 5234 | Alerting the Judge | 9 | 0.6 |
| 89 | 4109 | Stop the Drilling | 9 | 13.8 |
| 90 | 6998 | Gargantuan Tale | 9 | 3.1 |
| 91 | 6999 | Hijunga Defenses | 9 | 78.7 |
| 92 | 7000 | Rowsdower at Stake | 9 | 10.0 |
| 93 | 7002 | Breaking Free | 9 | 9.1 |
| 94 | 7055 | Wayfarer's Passage | 9 | 2.2 |
| 95 | 7003 | Swapping Troubles | 9 | 19.9 |
| 96 | 7004 | Biting Back | 9 | 78.0 |
| 97 | 7006 | On to Sylvan Glade | 9 | 2.0 |
| 98 | 7022 | Herbal Remedy | 9 | 6.7 |
| 99 | 7357 | Trials of a Matria | 9 | 1.3 |
| 100 | 7023 | Sylvan Test of Spirit | 9 | 19.1 |
| 101 | 7024 | Sylvan Test of Courage | 9 | 19.7 |
| 102 | 7025 | Sylvan Test of Heart | 9 | 18.4 |
| 103 | 6968 | Gather the Crew | 10 | 18.5 |
| 104 | 6969 | Making Contact | 10 | 13.8 |
| 105 | 6974 | Of Augmentation and Aggression | 10 | 86.0 |
| 106 | 6970 | Follow the Data | 10 | 17.1 |
| 107 | 6971 | A Taste of Augmentation | 10 | 24.7 |
| 108 | 6972 | Caretaker Showdown | 10 | 41.3 |
| 109 | 9763 | [Dungeon] Protogames Preparations | 10 | 0.6 |
| 110 | 6975 | GOOPed! | 10 | 132.2 |
| 111 | 6973 | Careful Pickings | 10 | 12.1 |
| 112 | 5034 | The Lurking Terror | 10 | 28.4 |
| 113 | 4723 | Thieving Skeech | 10 | 32.5 |
| 114 | 3915 | A Freebot Puzzle | 10 | 73.7 |
| 115 | 4711 | Prohibition | 10 | 51.8 |
| 116 | 3927 | The War On Slush | 10 | 140.6 |
| 117 | 3925 | Slushed Away | 10 | 396.8 |
| 118 | 8857 | Crushing the Crowes | 10 | 0.6 |
| 119 | 4718 | Rummage for Clues | 10 | 11.8 |
| 120 | 5408 | A Grim Inquisition | 11 | 268.5 |
| 121 | 4737 | Freedom at Any Cost | 11 | 30.6 |
| 122 | 4741 | Breakout | 11 | 5.8 |
| 123 | 4029 | Choppin' Down Stumpkins | 11 | 131.0 |
| 124 | 7616 | Corrupted Reconnaissance | 11 | 137.4 |
| 125 | 7617 | Rockridge Rascals | 11 | 17.6 |
| 126 | 7618 | Small But Effective | 11 | 3.2 |
| 127 | 7627 | Cat Burglary | 11 | 17.0 |
| 128 | 8842 | Invading Arachnids | 11 | 97.9 |
| 129 | 8853 | Silk Prison | 11 | 8.0 |
| 130 | 8825 | Popping Spiders | 11 | 45.2 |
| 131 | 8816 | Unwinding Webs | 11 | 5.1 |
| 132 | 7051 | Covert Communications | 11 | 0.6 |
| 133 | 6981 | Ghost Intel | 11 | 5.2 |
| 134 | 6982 | Reprogramming Interrogation | 11 | 1.8 |
| 135 | 6983 | Sum Zero Aggressor | 11 | 162.7 |
| 136 | 6987 | Invasive Intelligence | 11 | 10.0 |
| 137 | 6990 | Research and Development | 11 | 87.1 |
| 138 | 7028 | Surf's Way Up | 12 | 5.5 |
| 139 | 6962 | A Caring Nurturer | 12 | 21.7 |
| 140 | 6963 | Indigenous Mapping | 12 | 4.4 |
| 141 | 4983 | Stone Compatriot Rescue | 12 | 4.3 |
| 142 | 4978 | Coming in Hot! | 12 | 2.0 |
| 143 | 4856 | The Best Offense | 12 | 213.2 |
| 144 | 4842 | Power Surge | 12 | 4.0 |
| 145 | 5465 | Shields Up | 12 | 26.4 |
| 146 | 4989 | Clear a Path to Belle | 12 | 297.7 |
| 147 | 5469 | Scientific Sampling | 12 | 377.0 |
| 148 | 4826 | Power Struggle  | 12 | 0.9 |
| 149 | 4984 | Death from Above | 12 | 5.5 |
| 150 | 5318 | Grafted Gronyx | 12 | 362.1 |
| 151 | 4987 | Spawned Out | 12 | 193.3 |
| 152 | 4825 | Closing the Circuit | 12 | 13.9 |
| 153 | 4982 | Following Orders | 12 | 4.9 |
| 154 | 8986 | A Dangerous Discovery | 13 | 92.7 |
| 155 | 10125 | Expedition: Outpost M-13 | 13 | 4.3 |
| 156 | 9137 | Eldan Prismatic Lens | 13 | 4.7 |
| 157 | 7064 | Desperate Times | 13 | 18.8 |
| 158 | 6897 | Decontamination | 13 | 6.7 |
| 159 | 6898 | On Chernobog's Trail | 13 | 4.5 |
| 160 | 6899 | Ring of Fire | 13 | 21.1 |
| 161 | 6900 | Ravenous Dusk | 13 | 1.4 |
| 162 | 6901 | The Reaper's Harvest | 13 | 5.9 |
| 163 | 8750 | To the City of Thayd | 13 | 2.6 |
| 164 | 6903 | Sparks | 13 | 44.0 |
| 165 | 6904 | Tinder | 13 | 42.8 |
| 166 | 6905 | Vital Recovery | 13 | 43.5 |
| 167 | 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | 95.8 |
| 168 | 6902 | Ravenous Reaping | 13 | 202.9 |
| 169 | 9136 | Loftite Crystal Skull | 13 | 4.7 |
| 170 | 4853 | Last One In, Shut the Door  | 13 | 9.9 |
| 171 | 4899 | Confronting the Caretaker | 13 | 0.8 |
| 172 | 4828 | Breaching Security | 13 | 9.1 |
| 173 | 5261 | Caged Science | 13 | 14.4 |
| 174 | 4829 | Precision Strike | 13 | 7.7 |
| 175 | 5270 | Travelin' to Thayd | 13 | 2.6 |

## Quests not completed

| Quest | Title | Level | Last state |
|---|---|---|---|
| 3668 | Indigenous Intelligence | 4 | accepted |
| 3777 | By Leaps and Bounds | 6 | accepted |
| 6672 | Greenbough Guardian | 6 | accepted |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted |
| 3766 | They're Back! | 8 | accepted |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | accepted |
| 4743 | Fiery Vengeance | 11 | accepted |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | accepted |
| 6995 | Primal Extraction | 12 | accepted |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | accepted |
| 7118 | Helping Hamhorn | 13 | accepted |

## Blockers

- **objective_stuck** ×1 (quest 3668 (Indigenous Intelligence), objective 4745): activate [14124]; objective text: "Rescue Exile Prisoners"; progress 2/5 after 3 attempts (6 s last)

- **objective_stuck** ×1 (quest 3777 (By Leaps and Bounds), objective 4859): activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (190 s last)

- **objective_stuck** ×1 (quest 6672 (Greenbough Guardian), objective 10392): activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 7613 (WANTED: Grevitch the Gruesome [GROUP 2+]), objective 13866): kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last)

- **unsupported_objective** ×1 (quest 3766 (They're Back!), objective 4855): {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last)

- **teleport_failed** ×1: no ServerChangeWorld or ServerLoadingScreen for world 51 {3202.64, -930.9461, -2923.296}; server said [""]

- **objective_stuck** ×1 (quest 3889 (WANTED: Demonclaw [GROUP 2+]), objective 5057): kill [13639]; objective text: "Find and kill $(creature=13639)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 7001 (WANTED: Gormash the Lopp-Crusher [GROUP 2+]), objective 12705): kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (97 s last)

- **objective_stuck** ×1 (quest 3913 (WANTED: Blackpaw [GROUP 2+]), objective 5097): kill [13803]; objective text: "Kill $(creature=13803)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 4743 (Fiery Vengeance), objective 6553): activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 7108 (WANTED: Darkbite [GROUP 2+]), objective 13078): kill [33850]; objective text: "Kill $(creature=33850)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 4973 (WANTED: The Dredger [GROUP 2+]), objective 7051): kill [18630]; objective text: "Kill the Dredger"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 7118 (Helping Hamhorn), objective 13110): {:zone, 1805}; objective text: "Head to District Falls"; progress 0/1 after 3 attempts (1 s last)

## Notes

- created Day1508 (character 2301) from CharacterCreation 340; ServerCharacterCreate world 426
- [287 s, level 4] action set: [26468, 25473, 25635, 27002], tiers %{}, AMPs []
- [594 s, level 5] action set: [26468, 25473, 25635, 27002, 25951], tiers %{}, AMPs []
- [1350 s, level 6] back to world 51 (the run was taken to world 22)
- [1626 s, level 7] action set: [26468, 25473, 25635, 27002, 25951, 20628], tiers %{}, AMPs []
- [1638 s, level 7] fight futile: creature 30840 "Firestorm Flingatron" L9 hp 3977/3977 -> 3977/3977 after 10 s, 7 casts; we 3065/3065; distance 3; ai :idle, faction 219, flags nil, shield nil
- [1686 s, level 7] 10071 "Support Training: Tanking" is turned in in world 51
- [1686 s, level 7] back to world 51 to hand in quests
- [2303 s, level 8] fight timeout: creature 37213 "Grevitch the Gruesome" L9 hp 10989/10989 -> 4657/10989 after 60 s, 40 casts; we 178/3265; distance 3; ai :combat, faction 195, flags nil, shield nil
- [2306 s, level 8] fight died: creature 37213 "Grevitch the Gruesome" L9 hp 4657/10989 -> 4061/10989 after 3 s, 4 casts; we 0/3265; distance 2; ai :combat, faction 195, flags nil, shield nil
- [2389 s, level 8] fight timeout: creature 37213 "Grevitch the Gruesome" L9 hp 10989/10989 -> 4919/10989 after 60 s, 40 casts; we 204/3265; distance 2; ai :combat, faction 195, flags nil, shield nil
- [2499 s, level 8] fight timeout: creature 37213 "Grevitch the Gruesome" L9 hp 10989/10989 -> 4967/10989 after 60 s, 40 casts; we 333/3265; distance 2; ai :combat, faction 195, flags nil, shield nil
- [2519 s, level 8] repair at "Trader Lukadat": :server_repair_completed 
- [2616 s, level 8] fight timeout: creature 37213 "Grevitch the Gruesome" L9 hp 10989/10989 -> 5550/10989 after 60 s, 40 casts; we 106/3265; distance 3; ai :combat, faction 195, flags nil, shield nil
- [2618 s, level 8] fight died: creature 37213 "Grevitch the Gruesome" L9 hp 5550/10989 -> 5247/10989 after 2 s, 3 casts; we 0/3265; distance 3; ai :combat, faction 195, flags nil, shield nil
- [2618 s, level 8] avoiding creature 37213 "Grevitch the Gruesome" (L9, 10989 health): it has killed us twice
- [3086 s, level 9] action set: [26468, 25473, 25635, 27002, 25951, 20628, 25472], tiers %{}, AMPs []
- [3333 s, level 9] fight died: creature 13639 "Demonclaw" L9 hp 10667/10667 -> 4493/10667 after 50 s, 49 casts; we 0/3465; distance 2; ai :combat, faction 189, flags nil, shield nil
- [3421 s, level 9] fight died: creature 13639 "Demonclaw" L9 hp 10667/10667 -> 3827/10667 after 58 s, 53 casts; we 0/3465; distance 2; ai :combat, faction 189, flags nil, shield nil
- [3421 s, level 9] avoiding creature 13639 "Demonclaw" (L9, 10667 health): it has killed us twice
- [3504 s, level 9] repair at "Merchant Petroko": :server_generic_error 11
- [3597 s, level 9] repair at "Merchant Clara Clearfield": :server_repair_completed 
- [4068 s, level 10] action set: [26468, 25473, 25635, 27002, 25951, 20628, 25472, 25623], tiers %{26468 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234]
- [4159 s, level 10] fight died: creature 32894 "Gormash the Lopp-Crusher" L10 hp 13099/13099 -> 5817/13099 after 58 s, 63 casts; we 0/3665; distance 2; ai :combat, faction 242, flags nil, shield nil
- [4243 s, level 10] fight timeout: creature 32894 "Gormash the Lopp-Crusher" L10 hp 13099/13099 -> 5883/13099 after 60 s, 56 casts; we 483/3665; distance 3; ai :combat, faction 242, flags nil, shield nil
- [4374 s, level 10] fight timeout: creature 32894 "Gormash the Lopp-Crusher" L10 hp 13074/13099 -> 6027/13099 after 60 s, 60 casts; we 225/3665; distance 3; ai :combat, faction 242, flags nil, shield nil
- [4491 s, level 10] fight timeout: creature 32894 "Gormash the Lopp-Crusher" L10 hp 13099/13099 -> 6064/13099 after 60 s, 60 casts; we 432/3665; distance 3; ai :combat, faction 242, flags nil, shield nil
- [4626 s, level 10] fight timeout: creature 32894 "Gormash the Lopp-Crusher" L10 hp 13049/13099 -> 6183/13099 after 60 s, 53 casts; we 301/3665; distance 15; ai :combat, faction 242, flags nil, shield nil
- [4741 s, level 10] fight died: creature 32894 "Gormash the Lopp-Crusher" L10 hp 13099/13099 -> 5793/13099 after 59 s, 64 casts; we 0/3665; distance 3; ai :combat, faction 242, flags nil, shield nil
- [4741 s, level 10] avoiding creature 32894 "Gormash the Lopp-Crusher" (L10, 13099 health): it has killed us twice
- [4742 s, level 10] repair at "Trader Lukadat": :server_repair_completed 
- [5158 s, level 11] action set: [26468, 25473, 25635, 27002, 25951, 20628, 25472, 25623], tiers %{26468 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235]
- [5704 s, level 11] fight died: creature 20952 "Crowe Marksman" L11 hp 2151/2151 -> 578/2151 after 7 s, 7 casts; we 0/3865; distance 2; ai :combat, faction 1228, flags nil, shield nil
- [5760 s, level 11] repair at "Merchant Holdster": :server_repair_completed 
- [5901 s, level 11] fight timeout: creature 11255 "Discovery" L47 hp 39771/41809 -> 27625/41809 after 60 s, 52 casts; we 2459/3865; distance 3; ai :combat, faction 219, flags nil, shield nil
- [5961 s, level 11] fight timeout: creature 11255 "Discovery" L47 hp 27625/41809 -> 17043/41809 after 60 s, 60 casts; we 2459/3865; distance 3; ai :combat, faction 219, flags nil, shield nil
- [6021 s, level 11] fight timeout: creature 11255 "Discovery" L47 hp 17043/41809 -> 5707/41809 after 60 s, 46 casts; we 415/3865; distance 3; ai :combat, faction 219, flags nil, shield nil
- [6034 s, level 11] fight died: creature 20953 "Crowe Swordsman{p:Crowe Swordsmen}" L10 hp 2804/2881 -> 424/2881 after 13 s, 15 casts; we 0/3865; distance 2; ai :combat, faction 1228, flags nil, shield nil
- [6213 s, level 11] fight died: creature 13803 "Blackpaw" L11 hp 14833/14833 -> 8292/14833 after 37 s, 39 casts; we 0/3865; distance 3; ai :combat, faction 327, flags nil, shield nil
- [6293 s, level 11] fight died: creature 13803 "Blackpaw" L11 hp 14833/14833 -> 6071/14833 after 55 s, 50 casts; we 0/3865; distance 2; ai :combat, faction 327, flags nil, shield nil
- [6293 s, level 11] avoiding creature 13803 "Blackpaw" (L11, 14833 health): it has killed us twice
- [6351 s, level 11] repair at "Merchant Holdster": :server_repair_completed 
- [6568 s, level 11] fight died: creature 20902 "Headmistress Hilda Grim" L12 hp 3840/3840 -> 391/3840 after 20 s, 17 casts; we 0/3865; distance 3; ai :combat, faction 714, flags nil, shield nil
- [6622 s, level 12] action set: [26468, 25473, 25635, 27002, 25951, 20628, 25472, 25623], tiers %{26468 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236]
- [7229 s, level 12] fight died: creature 33850 "Darkbite" L12 hp 16506/16506 -> 6083/16506 after 47 s, 43 casts; we 0/4065; distance 2; ai :combat, faction 1179, flags nil, shield nil
- [7297 s, level 12] fight died: creature 33850 "Darkbite" L12 hp 16506/16506 -> 6488/16506 after 44 s, 42 casts; we 0/4065; distance 2; ai :combat, faction 1179, flags nil, shield nil
- [7297 s, level 12] avoiding creature 33850 "Darkbite" (L12, 16506 health): it has killed us twice
- [7298 s, level 12] repair at "Far-Trader Merrithistle": :server_repair_completed 
- [7887 s, level 13] action set: [26468, 25473, 25635, 27002, 25951, 20628, 25472, 25623], tiers %{26468 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237]
- [8083 s, level 13] fight timeout: creature 11254 "Discovery" L43 hp 33686/35314 -> 20574/35314 after 60 s, 76 casts; we 2550/4265; distance 2; ai :combat, faction 219, flags nil, shield nil
- [8137 s, level 13] fight died: creature 11254 "Discovery" L43 hp 20506/35314 -> 9129/35314 after 54 s, 48 casts; we 0/4265; distance 2; ai :combat, faction 219, flags nil, shield nil
- [8558 s, level 13] fight died: creature 21001 "Augmented Slateform Slammer" L13 hp 3870/3870 -> 9/3870 after 15 s, 17 casts; we 0/4265; distance 3; ai :combat, faction 763, flags nil, shield nil
- [8559 s, level 13] repair at "Merchant Brookstone Clemons": :server_repair_completed 
- [8653 s, level 13] fight died: creature 18630 "The Dredger" L14 hp 17501/17501 -> 8676/17501 after 35 s, 35 casts; we 0/4265; distance 2; ai :combat, faction 1064, flags nil, shield nil
- [8714 s, level 13] fight died: creature 18630 "The Dredger" L14 hp 17501/17501 -> 11374/17501 after 32 s, 29 casts; we 0/4265; distance 2; ai :combat, faction 1064, flags nil, shield nil
- [8714 s, level 13] avoiding creature 18630 "The Dredger" (L14, 17501 health): it has killed us twice
- [9218 s, level 13] fight died: creature 21955 "Augmented Slateform Charger" L13 hp 3870/3870 -> 778/3870 after 16 s, 15 casts; we 0/4265; distance 3; ai :combat, faction 763, flags nil, shield nil
- [9219 s, level 13] repair at "Merchant Kuga": :server_repair_completed 
- [9442 s, level 14] action set: [26468, 25473, 25635, 27002, 25951, 20628, 25472, 25623], tiers %{26468 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237, 238]
- [9448 s, level 14] back to world 51 (the run was taken to world 22)
- [9722 s, level 14] fight timeout: creature 32689 "Drugaur the Rotted" L14 hp 21630/21630 -> 8305/21630 after 60 s, 59 casts; we 4465/4465; distance 2; ai :combat, faction 740, flags nil, shield nil
- [10015 s, level 15] action set: [26468, 25473, 25635, 27002, 25951, 20628, 25472, 25623], tiers %{26468 => 3}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237, 238, 240]
- [10015 s, level 15] reached level 15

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
