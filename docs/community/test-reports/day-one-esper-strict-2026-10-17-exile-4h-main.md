# Day one: esper (Exile), strict mode - 4h

An automated headless client created a fresh Exile Human Esper (veteran start) and levelled
against the strict ruleset. The Exile esper reached 15/15 in just under 3.25 hours - 40 deaths
along the way, the most of any strict run yet.

| | |
|---|---|
| Commit | 27912f63 |
| Class / Race | Esper / Human (Exile, veteran start) |
| Start | world 426 (Northern Wilds) at level 3 |
| Result | reached_target - level 15/15 in 11632.2 s (3h14m) |
| Quests | 171 completed, 30 accepted but not completed |
| Deaths | 40 |
| Reproduce | `DAY_ONE_CLASSES=esper DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one` |


- Result: **reached_target**; reached level **15** (target 15)
- Runtime: 11632.2 s (193.9 min)
- Character: %{id: 3111, level: 15, class: 3, faction: 167, world: 51, deaths: 40}
- Quests completed: 171; accepted but not completed: 30
- Blockers: 35 distinct (37 occurrences)
- Counters: action_set_dead_retry 1, action_set_in_combat 19, action_set_updates 10, activations 578, amps_taken 12, bags_full 313, cast_refused_0x33 445, cast_refused_0xB6 588, cast_refused_0xF 5, casts 7068, client_packets_received 265529, combat_log_entries 10192, csi_answered 44, deaths 40, equipped_upgrades 5, fight_notes 40, fight_seconds 7008, fight_secs_died 40, fight_secs_futile 446, fight_secs_killed 5502, fight_secs_timeout 1020, fights_died 2, fights_futile 25, fights_killed 362, fights_timeout 17, fights_unfinished 44, heals_cast 614, junk_deleted 15, kills 362, loot_granted 698, loot_offered 712, objective_attempts 435, quest_abilities_granted 15, quest_abilities_removed 12, quest_ability_casts 35, quests_completed 171, repairs 4, rest_heals 249, retreats 18, server_warnings_by_tag %{"Ability" => 20, "Challenge" => 24}, shields_cast 99, spells_started 15543, teleports 93, time_combat_s 7260, time_dialog_s 131, time_housekeeping_s 11, time_loot_s 343, time_overhead_s 261, time_pump_s 11414, time_recover_s 1990, time_stuck_s 1828, time_travel_s 356, time_using_s 1281, training_room_entries 1, vacuums 331, xp_kill 31852, xp_kill_events 416, xp_other 1546, xp_quest 67011, xp_rest_bonus 0, zone_changes 373

## Levels

| Level | At (s) |
|---|---|
| 3 | 3.6 |
| 4 | 395.0 |
| 5 | 870.3 |
| 6 | 1606.0 |
| 7 | 2084.8 |
| 8 | 3073.2 |
| 9 | 4085.5 |
| 10 | 4987.1 |
| 11 | 5976.0 |
| 12 | 7258.9 |
| 13 | 8663.7 |
| 14 | 10062.3 |
| 15 | 11631.8 |

## Worlds

- world 426 at 3.6 s (level 3)
- world 426 at 5.5 s (level 3)
- world 51 at 908.2 s (level 5)
- world 22 at 1723.3 s (level 6)
- world 51 at 1727.6 s (level 6)
- world 3406 at 2133.5 s (level 7)
- world 51 at 2214.0 s (level 7)

## Quests completed

| # | Quest | Title | Level | Time (s) |
|---|---|---|---|---|
| 1 | 3480 | Reporting for Duty | 3 | 174.0 |
| 2 | 3667 | The Tower | 3 | 2.0 |
| 3 | 3486 | Empowered Tower | 3 | 116.4 |
| 4 | 8961 | Wreckage Refuge | 3 | 0.6 |
| 5 | 10138 | Stormy Weather | 3 | 0.6 |
| 6 | 3689 | Body in the Snow | 3 | 0.6 |
| 7 | 3671 | Setting Up Camp | 4 | 0.6 |
| 8 | 3712 | Final Farewell | 4 | 19.6 |
| 9 | 4526 | Spatial Anomaly | 4 | 2.0 |
| 10 | 3741 | Scattered Supplies | 4 | 20.6 |
| 11 | 3886 | Fiery Distraction | 4 | 14.3 |
| 12 | 3797 | Securing the Area | 4 | 142.9 |
| 13 | 3673 | Contact with Thayd | 4 | 9.5 |
| 14 | 8960 | Finding the Primal Disruptor | 4 | 0.6 |
| 15 | 3670 | Calm Before the Storm | 5 | 1.0 |
| 16 | 3487 | Shellshock! | 5 | 301.3 |
| 17 | 3963 | More Important Than Revenge | 5 | 2.6 |
| 18 | 3781 | Captives of the Dominion | 5 | 8.9 |
| 19 | 8962 | A Banner Day | 5 | 0.6 |
| 20 | 3780 | Deadstar Annihilation | 6 | 92.9 |
| 21 | 9153 | A Widow's Closure | 4 | 0.6 |
| 22 | 4949 | Tree Hugger | 6 | 36.6 |
| 23 | 4609 | The Loftite Hunt Begins | 6 | 0.6 |
| 24 | 4541 | Troublesome Tremors | 6 | 11.0 |
| 25 | 5317 | An Eye for the Color | 6 | 0.8 |
| 26 | 8953 | The Algoroc Accord | 6 | 0.6 |
| 27 | 4520 | Tremor Ridge Kidnappings | 6 | 55.3 |
| 28 | 10126 | Expedition: They Came from Fragment Zero! | 6 | 4.9 |
| 29 | 6680 | Nature's Nightlight | 6 | 4.5 |
| 30 | 9087 | Touring Woodhaven | 6 | 5.7 |
| 31 | 6679 | Flower Brigade | 6 | 183.8 |
| 32 | 6674 | Catch and Release | 6 | 22.5 |
| 33 | 6675 | From the Ashes of Greenbough | 6 | 16.7 |
| 34 | 6671 | A Fiery Escape | 6 | 9.1 |
| 35 | 6670 | Reclaiming Greenbough | 6 | 106.9 |
| 36 | 6678 | Dear to My Heart | 6 | 2.8 |
| 37 | 10072 | Support Training: Healing | 6 | 83.8 |
| 38 | 4948 | Release the Hounds  | 6 | 10.7 |
| 39 | 4544 | Sweep and Clear | 6 | 19.9 |
| 40 | 9164 | Touring Tremor Ridge | 6 | 4.8 |
| 41 | 9452 | Venture into Algoroc! | 6 | 1.2 |
| 42 | 4519 | Protostar SOS | 7 | 1.1 |
| 43 | 4525 | Repairing the Core | 7 | 11.1 |
| 44 | 4946 | Dragged Off.... | 7 | 14.1 |
| 45 | 4527 | Irradiated Creatures | 7 | 78.4 |
| 46 | 3792 | Trapped | 7 | 78.3 |
| 47 | 4951 | Weapons of War | 7 | 27.2 |
| 48 | 6619 | The Watcher's Way | 7 | 3.5 |
| 49 | 6618 | Sanctuary Enshrined | 7 | 12.4 |
| 50 | 6620 | Predators and Prey | 7 | 197.6 |
| 51 | 8860 | The Protectors of Celestion | 6 | 1013.9 |
| 52 | 6621 | Tools of the Trade | 7 | 33.9 |
| 53 | 6623 | Stitched Together | 7 | 30.3 |
| 54 | 6624 | Composing a Toxoid | 7 | 191.8 |
| 55 | 6628 | A Heralded Horn | 7 | 36.1 |
| 56 | 6629 | Watcher's Warning | 7 | 101.9 |
| 57 | 9025 | An Explorer's Delicacy | 7 | 0.6 |
| 58 | 6626 | End of the Elders | 8 | 37.9 |
| 59 | 6797 | Tampered Signals | 8 | 12.5 |
| 60 | 6622 | Preyfinder's Demise | 8 | 27.0 |
| 61 | 6660 | Information Extraction | 8 | 49.4 |
| 62 | 6661 | Moodie Necropsy | 8 | 10.0 |
| 63 | 6662 | Grave Robbery | 8 | 8.5 |
| 64 | 6663 | Relic Calling | 8 | 24.4 |
| 65 | 6668 | Science Lesson | 8 | 5.5 |
| 66 | 6669 | Dance, Moodie, Dance | 8 | 2.6 |
| 67 | 6659 | A Visit to the Doctor | 8 | 1.2 |
| 68 | 4971 | Marooned | 8 | 5.0 |
| 69 | 3769 | Up, Up, and Away | 8 | 25.9 |
| 70 | 4952 | DRED Reckoning | 8 | 39.0 |
| 71 | 3785 | Unwelcome Guests | 8 | 64.7 |
| 72 | 3765 | He's the Brains | 8 | 69.9 |
| 73 | 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | 139.2 |
| 74 | 3782 | Dead Silence | 8 | 2.0 |
| 75 | 4538 | Expensive Diet | 8 | 135.7 |
| 76 | 3771 | Disturbing Data | 8 | 33.3 |
| 77 | 4714 | Miner Savior | 9 | 105.7 |
| 78 | 5024 | Rotten Roan | 9 | 11.1 |
| 79 | 3912 | Roan Killers | 9 | 155.1 |
| 80 | 4764 | A Noble Deed | 9 | 3.8 |
| 81 | 4780 | Sizing Up the Situation | 9 | 0.6 |
| 82 | 5234 | Alerting the Judge | 9 | 0.8 |
| 83 | 4784 | The Justice Assembly | 9 | 3.7 |
| 84 | 4789 | The Next Steps | 9 | 1.1 |
| 85 | 4786 | An Explosive Disruption | 9 | 11.4 |
| 86 | 4705 | Vigilante Justice | 9 | 13.5 |
| 87 | 4707 | An Emergency of Granok Proportions | 9 | 0.8 |
| 88 | 4713 | Medical Mishap | 9 | 118.7 |
| 89 | 5021 | Fire and Forget | 9 | 10.5 |
| 90 | 4109 | Stop the Drilling | 9 | 13.8 |
| 91 | 6998 | Gargantuan Tale | 9 | 39.3 |
| 92 | 6999 | Hijunga Defenses | 9 | 108.9 |
| 93 | 7000 | Rowsdower at Stake | 9 | 10.1 |
| 94 | 7005 | Risky Riches | 9 | 81.2 |
| 95 | 7004 | Biting Back | 9 | 112.3 |
| 96 | 7055 | Wayfarer's Passage | 9 | 2.2 |
| 97 | 7022 | Herbal Remedy | 9 | 6.7 |
| 98 | 7357 | Trials of a Matria | 9 | 1.3 |
| 99 | 6968 | Gather the Crew | 10 | 18.5 |
| 100 | 6969 | Making Contact | 10 | 13.8 |
| 101 | 6974 | Of Augmentation and Aggression | 10 | 105.7 |
| 102 | 6970 | Follow the Data | 10 | 17.1 |
| 103 | 6971 | A Taste of Augmentation | 10 | 24.7 |
| 104 | 6972 | Caretaker Showdown | 10 | 53.3 |
| 105 | 9763 | [Dungeon] Protogames Preparations | 10 | 0.6 |
| 106 | 6975 | GOOPed! | 10 | 161.5 |
| 107 | 8813 | In Memory | 10 | 11.6 |
| 108 | 5034 | The Lurking Terror | 10 | 34.0 |
| 109 | 4719 | Beyond the Realm of Medicine | 10 | 3.0 |
| 110 | 4785 | Emergency Extraction | 10 | 184.7 |
| 111 | 4023 | Gallow's Departed | 9 | 1.5 |
| 112 | 4723 | Thieving Skeech | 10 | 13.5 |
| 113 | 3915 | A Freebot Puzzle | 10 | 13.9 |
| 114 | 4711 | Prohibition | 10 | 32.8 |
| 115 | 3927 | The War On Slush | 10 | 180.0 |
| 116 | 3925 | Slushed Away | 10 | 455.7 |
| 117 | 8857 | Crushing the Crowes | 10 | 0.6 |
| 118 | 4718 | Rummage for Clues | 10 | 11.8 |
| 119 | 6973 | Careful Pickings | 10 | 12.4 |
| 120 | 8825 | Popping Spiders | 11 | 45.5 |
| 121 | 8816 | Unwinding Webs | 11 | 6.1 |
| 122 | 8842 | Invading Arachnids | 11 | 98.9 |
| 123 | 8853 | Silk Prison | 11 | 8.0 |
| 124 | 7051 | Covert Communications | 11 | 0.6 |
| 125 | 6981 | Ghost Intel | 11 | 5.2 |
| 126 | 6982 | Reprogramming Interrogation | 11 | 1.8 |
| 127 | 6983 | Sum Zero Aggressor | 11 | 172.5 |
| 128 | 6984 | Divert Attention | 11 | 50.4 |
| 129 | 6985 | Going Out with a Blast | 11 | 28.8 |
| 130 | 6986 | Shoot for the Stars | 11 | 19.8 |
| 131 | 6989 | Listen Like Shadows | 11 | 60.6 |
| 132 | 7617 | Rockridge Rascals | 11 | 47.8 |
| 133 | 7618 | Small But Effective | 11 | 3.2 |
| 134 | 7627 | Cat Burglary | 11 | 17.0 |
| 135 | 5408 | A Grim Inquisition | 11 | 125.1 |
| 136 | 4737 | Freedom at Any Cost | 11 | 32.4 |
| 137 | 4029 | Choppin' Down Stumpkins | 11 | 114.7 |
| 138 | 4771 | Automated Demolition | 11 | 5.2 |
| 139 | 4294 | A Call to Arm | 11 | 4.8 |
| 140 | 3939 | Alpha Strike | 11 | 42.2 |
| 141 | 3918 | Too Many Girrok! | 11 | 138.3 |
| 142 | 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | 121.6 |
| 143 | 7616 | Corrupted Reconnaissance | 11 | 108.5 |
| 144 | 4983 | Stone Compatriot Rescue | 12 | 4.3 |
| 145 | 4978 | Coming in Hot! | 12 | 2.0 |
| 146 | 4856 | The Best Offense | 12 | 176.0 |
| 147 | 4842 | Power Surge | 12 | 4.0 |
| 148 | 5465 | Shields Up | 12 | 26.5 |
| 149 | 4989 | Clear a Path to Belle | 12 | 146.6 |
| 150 | 7635 | Augmentation Case Study | 12 | 13.6 |
| 151 | 5469 | Scientific Sampling | 12 | 262.2 |
| 152 | 4826 | Power Struggle  | 12 | 0.9 |
| 153 | 4987 | Spawned Out | 12 | 323.6 |
| 154 | 5318 | Grafted Gronyx | 12 | 299.0 |
| 155 | 4973 | WANTED: The Dredger [GROUP 2+] | 12 | 197.2 |
| 156 | 4825 | Closing the Circuit | 12 | 13.9 |
| 157 | 4982 | Following Orders | 12 | 4.6 |
| 158 | 6961 | A Meeting of Minds | 12 | 1.7 |
| 159 | 6953 | Trespasser | 12 | 1.8 |
| 160 | 6957 | Further Analysis | 12 | 190.4 |
| 161 | 6955 | Seeking the Source | 12 | 10.6 |
| 162 | 6956 | The Lifeblood Pool | 12 | 2.1 |
| 163 | 6964 | Spilling Lifeblood | 12 | 100.4 |
| 164 | 6959 | Horizon | 12 | 8.1 |
| 165 | 6960 | Revealing the Source | 12 | 2.3 |
| 166 | 6952 | Primal Blades | 12 | 248.3 |
| 167 | 6962 | A Caring Nurturer | 12 | 21.7 |
| 168 | 6963 | Indigenous Mapping | 12 | 4.4 |
| 169 | 7028 | Surf's Way Up | 12 | 5.5 |
| 170 | 6909 | Botched Negotiations | 12 | 15.6 |
| 171 | 6966 | Sapwork | 12 | 92.8 |

## Quests not completed

| Quest | Title | Level | Last state |
|---|---|---|---|
| 3668 | Indigenous Intelligence | 4 | accepted |
| 3777 | By Leaps and Bounds | 6 | accepted |
| 4523 | Local Loftite Discoveries | 6 | accepted |
| 6672 | Greenbough Guardian | 6 | accepted |
| 6677 | Restoring the Balance | 6 | accepted |
| 4528 | Bots Can't Swim | 7 | accepted |
| 6625 | Flush the Ambush | 7 | accepted |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted |
| 6666 | Bad Vibes | 8 | accepted |
| 6667 | Moodoo Voodoo | 8 | accepted |
| 6665 | Vegging Out | 8 | accepted |
| 3786 | Technical Difficulties | 8 | accepted |
| 3766 | They're Back! | 8 | accepted |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted |
| 7002 | Breaking Free | 9 | accepted |
| 7003 | Swapping Troubles | 9 | accepted |
| 7023 | Sylvan Test of Spirit | 9 | accepted |
| 9798 | [Dungeon] Academic Excellence | 10 | accepted |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | accepted |
| 6987 | Invasive Intelligence | 11 | accepted |
| 6990 | Research and Development | 11 | accepted |
| 4741 | Breakout | 11 | accepted |
| 4743 | Fiery Vengeance | 11 | accepted |
| 3930 | The Final Showdown | 11 | accepted |
| 4984 | Death from Above | 12 | accepted |
| 6995 | Primal Extraction | 12 | accepted |
| 6978 | Auger Enhancements | 12 | accepted |
| 7027 | Data Mining | 12 | accepted |
| 6954 | Alchemy Hunt | 12 | accepted |
| 5284 | Mining Opportunity | 8 | offered |

## Blockers

- **objective_stuck** ×1 (quest 3668 (Indigenous Intelligence), objective 4745): activate [14124]; objective text: "Rescue Exile Prisoners"; progress 2/5 after 3 attempts (6 s last)

- **objective_stuck** ×1 (quest 3777 (By Leaps and Bounds), objective 4859): activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (187 s last)

- **objective_stuck** ×1 (quest 4523 (Local Loftite Discoveries), objective 6174): activate [16663]; objective text: "Set Loftite Thumpers near loftite eruption sites"; progress 0/3 after 3 attempts (18 s last)

- **objective_stuck** ×1 (quest 6672 (Greenbough Guardian), objective 10392): activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6677 (Restoring the Balance), objective 10390): activate [30829]; objective text: "Commune with the Shrine of Protection"; progress 0/1 after 3 attempts (6 s last)

- **objective_stuck** ×1 (quest 4528 (Bots Can't Swim), objective 6168): activate [16649]; objective text: "Initiate protocols on $m(creature=16649)"; progress 0/5 after 3 attempts (15 s last)

- **objective_stuck** ×1 (quest 6625 (Flush the Ambush), objective 10299): kill [30600]; objective text: "Kill $m(creature=30600)"; progress 0/5 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 7613 (WANTED: Grevitch the Gruesome [GROUP 2+]), objective 13866): kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6666 (Bad Vibes), objective 10473): activate [30940]; objective text: "Scan a $(creature=30940)"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 6666 (Bad Vibes), objective 10581): activate [31220]; objective text: "Scan a second $(creature=31220)"; progress 0/1 after 3 attempts (1 s last)

- **spell_not_known** ×3 (quest 6667, objective 10488): SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list

- **objective_stuck** ×1 (quest 6667 (Moodoo Voodoo), objective 10488): {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 6665 (Vegging Out), objective 10464): activate [30920]; objective text: "Commune with $(creature=30920)"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 6665 (Vegging Out), objective 10465): activate [45216]; objective text: "Hide in a Veggie Burrow"; progress 0/1 after 3 attempts (10 s last)

- **accept_refused** ×1 (quest 5284 (Mining Opportunity)): no ServerQuestStateChange Accepted from "Loftite" Pike (21146)

- **objective_stuck** ×1 (quest 3786 (Technical Difficulties), objective 5854): activate [16680]; objective text: "Destroy $(creature=16680)"; progress 3/4 after 3 attempts (10 s last)

- **objective_stuck** ×1 (quest 3765 (He's the Brains), objective 4848): kill [13081]; objective text: "Kill $(creature=13081)"; progress 0/1 after 3 attempts (0 s last)

- **unsupported_objective** ×1 (quest 3766 (They're Back!), objective 4855): {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last)

- **objective_stuck** ×1 (quest 7001 (WANTED: Gormash the Lopp-Crusher [GROUP 2+]), objective 12705): kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 7002 (Breaking Free), objective 12801): activate [33127, 33255]; objective text: "Rescue trapped Lopp"; progress 3/5 after 3 attempts (3 s last)

- **objective_stuck** ×1 (quest 7003 (Swapping Troubles), objective 12729): activate [33159]; objective text: "Place the Eggs back in the Denmother's nests"; progress 1/5 after 3 attempts (3 s last)

- **objective_stuck** ×1 (quest 7023 (Sylvan Test of Spirit), objective 12879): {:spell, 36715, []}; objective text: "Use the Vind's Tracking Sense"; progress 0/1 after 3 attempts (2 s last)

- **objective_stuck** ×1 (quest 9798 ([Dungeon] Academic Excellence), objective 18782): kill [67944]; objective text: "Complete the Protogames Academy"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 7108 (WANTED: Darkbite [GROUP 2+]), objective 13078): kill [33850]; objective text: "Kill $(creature=33850)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6987 (Invasive Intelligence), objective 12777): activate [33087]; objective text: "Place the $(vitem=365) on the $(creature=33087)"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 6990 (Research and Development), objective 12800): kill [32589]; objective text: "Collect $m(vitem=227)"; progress 1/5 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 4741 (Breakout), objective 6546): activate [17371]; objective text: "Disable the first $(creature=17371)"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 4741 (Breakout), objective 7624): activate [17383]; objective text: "Disable the second $(creature=17383)"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 4741 (Breakout), objective 6608): activate [17614]; objective text: "Disable the third $(creature=17614)"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 4743 (Fiery Vengeance), objective 6553): activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 3930 (The Final Showdown), objective 7953): activate [17463]; objective text: "Use the Strange Lever"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 4984 (Death from Above), objective 7094): activate [19344]; objective text: "Set the Explosive Charges"; progress 0/3 after 3 attempts (3 s last)

- **objective_stuck** ×1 (quest 6978 (Auger Enhancements), objective 12672): activate [52860]; objective text: "Upgrade the $m(creature=52860)"; progress 3/4 after 3 attempts (11 s last)

- **objective_stuck** ×1 (quest 7027 (Data Mining), objective 12851): activate [33347]; objective text: "Activate the $(creature=33347)"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 7027 (Data Mining), objective 13554): location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Complete one Data Mining session"; progress 0/1 after 3 attempts (0 s last)

## Notes

- created Day18098 (character 3111) from CharacterCreation 341; ServerCharacterCreate world 426
- [395 s, level 4] action set: [19102, 19019, 19022, 28756], tiers %{}, AMPs []
- [803 s, level 4] fight died: creature 12526 "Dominion Ultrabot" L6 hp 1139/1139 -> 280/1139 after 26 s, 20 casts; we 0/1475; distance 2; ai :combat, faction 170, flags nil, shield nil
- [870 s, level 5] action set: [19102, 19019, 19022, 28756, 19136], tiers %{}, AMPs []
- [927 s, level 5] fight futile: creature 20806 "Deadstar Scrapper" L6 hp 1047/1047 -> 829/1047 after 17 s, 19 casts; we 1840/1840; distance 1; ai :combat, faction 797, flags nil, shield nil
- [1726 s, level 6] back to world 51 (the run was taken to world 22)
- [2085 s, level 7] action set: [19102, 19019, 19022, 28756, 19136, 19030], tiers %{}, AMPs []
- [2098 s, level 7] fight futile: creature 30840 "Firestorm Flingatron" L8 hp 3074/3074 -> 3074/3074 after 10 s, 12 casts; we 2690/2690; distance 3; ai :idle, faction 219, flags nil, shield nil
- [2212 s, level 7] 10072 "Support Training: Healing" is turned in in world 51
- [2212 s, level 7] back to world 51 to hand in quests
- [2844 s, level 7] fight futile: creature 30600 "Bonerazer Ambusher" L8 hp 1242/1242 -> 699/1242 after 15 s, 13 casts; we 1079/2690; distance 3; ai :combat, faction 1249, flags nil, shield nil
- [2854 s, level 7] fight futile: creature 30600 "Bonerazer Ambusher" L8 hp 699/1242 -> 699/1242 after 10 s, 7 casts; we 810/2690; distance 3; ai :combat, faction 1249, flags nil, shield nil
- [2874 s, level 7] repair at "Quartermaster Zoya Kevich": :server_repair_completed 
- [2976 s, level 7] fight futile: creature 30332 "Bonerazer Bloodspiller" L8 hp 1505/1505 -> 286/1505 after 28 s, 27 casts; we 1446/2690; distance 2; ai :combat, faction 1249, flags nil, shield nil
- [3422 s, level 8] fight timeout: creature 37213 "Grevitch the Gruesome" L9 hp 10989/10989 -> 8225/10989 after 60 s, 52 casts; we 1244/2890; distance 3; ai :combat, faction 195, flags nil, shield nil
- [3482 s, level 8] fight timeout: creature 37213 "Grevitch the Gruesome" L9 hp 8225/10989 -> 5581/10989 after 60 s, 47 casts; we 1434/2890; distance 3; ai :combat, faction 195, flags nil, shield nil
- [3542 s, level 8] fight timeout: creature 37213 "Grevitch the Gruesome" L9 hp 5581/10989 -> 2283/10989 after 60 s, 49 casts; we 1192/2890; distance 3; ai :combat, faction 195, flags nil, shield nil
- [3572 s, level 8] fight futile: creature 37213 "Grevitch the Gruesome" L9 hp 2283/10989 -> 2283/10989 after 10 s, 7 casts; we 776/2890; distance 3; ai :combat, faction 195, flags nil, shield nil
- [4086 s, level 9] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033], tiers %{}, AMPs []
- [4310 s, level 9] fight futile: creature 13081 "Inventor Hoom" L8 hp 1466/1466 -> 1466/1466 after 10 s, 11 casts; we 2321/3090; distance 3; ai :combat, faction 170, flags nil, shield nil
- [4430 s, level 9] fight timeout: creature 13639 "Demonclaw" L9 hp 10667/10667 -> 5198/10667 after 60 s, 51 casts; we 1387/3090; distance 2; ai :combat, faction 189, flags nil, shield nil
- [4491 s, level 9] fight timeout: creature 13639 "Demonclaw" L9 hp 5198/10667 -> 1490/10667 after 60 s, 49 casts; we 1445/3090; distance 2; ai :combat, faction 189, flags nil, shield nil
- [4993 s, level 10] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234]
- [5113 s, level 10] repair at "Merchant Clara Clearfield": :server_repair_completed 
- [5225 s, level 10] fight timeout: creature 32894 "Gormash the Lopp-Crusher" L10 hp 13099/13099 -> 7688/13099 after 60 s, 55 casts; we 1533/3290; distance 1; ai :combat, faction 242, flags nil, shield nil
- [5285 s, level 10] fight timeout: creature 32894 "Gormash the Lopp-Crusher" L10 hp 7688/13099 -> 3848/13099 after 60 s, 52 casts; we 1569/3290; distance 2; ai :combat, faction 242, flags nil, shield nil
- [5345 s, level 10] fight timeout: creature 32894 "Gormash the Lopp-Crusher" L10 hp 3848/13099 -> 35/13099 after 60 s, 51 casts; we 1622/3290; distance 2; ai :combat, faction 242, flags nil, shield nil
- [5374 s, level 10] fight futile: creature 32894 "Gormash the Lopp-Crusher" L10 hp 35/13099 -> 35/13099 after 10 s, 7 casts; we 1053/3290; distance 2; ai :combat, faction 242, flags nil, shield nil
- [5976 s, level 11] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235]
- [6385 s, level 11] fight futile: creature 17692 "Slateface Slammer" L10 hp 3166/3166 -> 294/3166 after 28 s, 25 casts; we 1568/3490; distance 2; ai :combat, faction 310, flags nil, shield nil
- [6508 s, level 11] fight died: creature 67944 "Wrathbone" L10 hp 130690/130690 -> 128736/130690 after 14 s, 14 casts; we 0/3490; distance 2; ai :combat, faction 1322, flags %{stationary: false}, shield nil
- [6541 s, level 11] fight futile: creature 67944 "Wrathbone" L10 hp 130690/130690 -> 130690/130690 after 10 s, 10 casts; we 3490/3490; distance 64; ai :evade, faction 1322, flags %{passive: false, invulnerable: false, stationary: false}, shield nil
- [6748 s, level 11] fight futile: creature 20953 "Crowe Swordsman{p:Crowe Swordsmen}" L10 hp 2881/2881 -> 1009/2881 after 27 s, 22 casts; we 1740/3490; distance 2; ai :combat, faction 1228, flags nil, shield nil
- [6760 s, level 11] fight futile: creature 20952 "Crowe Marksman" L11 hp 2151/2151 -> 2151/2151 after 10 s, 7 casts; we 1376/3490; distance 2; ai :combat, faction 1228, flags nil, shield nil
- [6771 s, level 11] fight futile: creature 20955 "Crowe Blademaster" L10 hp 1904/1904 -> 1904/1904 after 10 s, 7 casts; we 850/3490; distance 3; ai :combat, faction 1228, flags nil, shield nil
- [6782 s, level 11] fight futile: creature 20953 "Crowe Swordsman{p:Crowe Swordsmen}" L10 hp 2881/2881 -> 2881/2881 after 10 s, 7 casts; we 396/3490; distance 3; ai :combat, faction 1228, flags nil, shield nil
- [6931 s, level 11] fight timeout: creature 11255 "Discovery" L26 hp 16131/17515 -> 8636/17515 after 60 s, 62 casts; we 2307/3490; distance 2; ai :combat, faction 219, flags nil, shield nil
- [6992 s, level 11] fight timeout: creature 11255 "Discovery" L26 hp 8477/17515 -> 1812/17515 after 60 s, 61 casts; we 1871/3490; distance 2; ai :combat, faction 219, flags nil, shield nil
- [7068 s, level 11] fight timeout: creature 11254 "Discovery" L49 hp 26251/45269 -> 18585/45269 after 60 s, 57 casts; we 1908/3490; distance 2; ai :combat, faction 219, flags nil, shield nil
- [7129 s, level 11] fight timeout: creature 11254 "Discovery" L49 hp 18585/45269 -> 10474/45269 after 60 s, 57 casts; we 1786/3490; distance 2; ai :combat, faction 219, flags nil, shield nil
- [7190 s, level 11] fight timeout: creature 11255 "Discovery" L26 hp 7807/17515 -> 525/17515 after 60 s, 58 casts; we 1919/3490; distance 2; ai :combat, faction 219, flags nil, shield nil
- [7342 s, level 12] fight timeout: creature 33850 "Darkbite" L12 hp 16506/16506 -> 9723/16506 after 60 s, 55 casts; we 1936/3690; distance 2; ai :combat, faction 1179, flags nil, shield nil
- [7403 s, level 12] fight timeout: creature 33850 "Darkbite" L12 hp 9723/16506 -> 2222/16506 after 60 s, 49 casts; we 1902/3690; distance 2; ai :combat, faction 1179, flags nil, shield nil
- [7414 s, level 12] fight futile: creature 33850 "Darkbite" L12 hp 2222/16506 -> 2222/16506 after 10 s, 7 casts; we 1828/3690; distance 2; ai :combat, faction 1179, flags nil, shield nil
- [7454 s, level 12] repair at "Far-Trader Merrithistle": :server_repair_completed 
- [7497 s, level 12] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236]
- [8013 s, level 12] fight futile: creature 32587 "Zeta Equalizer" L12 hp 2960/2960 -> 2960/2960 after 10 s, 7 casts; we 1508/3690; distance 3; ai :combat, faction 170, flags nil, shield nil
- [8058 s, level 12] fight futile: creature 32589 "Zeta Cycler" L11 hp 1743/1743 -> 1743/1743 after 10 s, 10 casts; we 1771/3690; distance 3; ai :combat, faction 170, flags nil, shield nil
- [8426 s, level 12] repair at "Merchant Clara Clearfield": :server_repair_completed 
- [8706 s, level 13] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237]
- [8913 s, level 13] fight timeout: creature 13803 "Blackpaw" L11 hp 14833/14833 -> 6148/14833 after 60 s, 55 casts; we 2036/3890; distance 3; ai :combat, faction 327, flags nil, shield nil
- [9842 s, level 13] fight futile: creature 21955 "Augmented Slateform Charger" L13 hp 3870/3870 -> 1201/3870 after 28 s, 24 casts; we 1427/3890; distance 3; ai :combat, faction 763, flags nil, shield nil
- [9852 s, level 13] fight futile: creature 21955 "Augmented Slateform Charger" L13 hp 1201/3870 -> 1201/3870 after 10 s, 7 casts; we 1566/3890; distance 3; ai :combat, faction 763, flags nil, shield nil
- [9862 s, level 13] fight futile: creature 21955 "Augmented Slateform Charger" L13 hp 1201/3870 -> 1201/3870 after 10 s, 6 casts; we 1737/3890; distance 3; ai :combat, faction 763, flags nil, shield nil
- [9872 s, level 13] fight futile: creature 21955 "Augmented Slateform Charger" L13 hp 1201/3870 -> 1201/3870 after 10 s, 7 casts; we 1652/3890; distance 3; ai :combat, faction 763, flags nil, shield nil
- [9978 s, level 13] fight futile: creature 21534 "Site 14 Augmentor" L12 hp 3840/3840 -> 1141/3840 after 47 s, 41 casts; we 1789/3890; distance 82; ai :combat, faction 234, flags nil, shield nil
- [10254 s, level 14] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237, 238]
- [11632 s, level 15] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 3}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237, 238, 240]
- [11632 s, level 15] reached level 15

## Content readiness (static: tables and spawn lists)

336 of 342 quests have no static issue. With issues:

| Quest | Level | Title | Issues |
|---|---|---|---|
| 10510 | 3 | Learning to Shop | objective 21267: location objective without a map marker |
| 6675 | 6 | From the Ashes of Greenbough | objective 13432 (type 10): no creatures named |
| 6620 | 7 | Predators and Prey | objective 10516 (type 10): no creatures named |
| 3766 | 8 | They're Back! | objective 4855: location objective without a map marker |
| 4947 | 14 | Crash Site Chaos | objective 7259 (type 10): no creatures named |
| 4753 | 15 | Defense Breach | objective 17804 (type 14): no creatures named |
