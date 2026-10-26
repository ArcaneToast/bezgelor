# Day one: spellslinger (Exile), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `8c8d6927` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 28836.7 s (budget 28800 s) |
| Quests | 108 completed of 132 attempted |
| Deaths | 111 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 10.3 |
| 4 | 912.5 |
| 5 | 5804.5 |
| 6 | 7457.3 |
| 7 | 11538.2 |
| 8 | 16425.7 |
| 9 | 19474.9 |
| 10 | 22077.9 |
| 11 | 26332.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 23.3 | 208.6 | 185.3 |
| 3667 | The Tower | 3 | completed | 209.2 | 216.4 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 217.0 | 345.4 | 128.4 |
| 8961 | Wreckage Refuge | 3 | completed | 361.9 | 362.5 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 379.2 | 379.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 414.2 | 414.8 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 435.2 | 435.7 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | achieved | 436.3 |  |  |
| 3712 | Final Farewell | 4 | completed | 781.4 | 782.0 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 783.4 | 783.9 | 0.6 |
| 4526 | Spatial Anomaly | 4 | completed | 803.7 | 912.5 | 108.7 |
| 3741 | Scattered Supplies | 4 | completed | 917.5 | 1027.9 | 110.4 |
| 3886 | Fiery Distraction | 4 | achieved | 1028.6 |  |  |
| 3797 | Securing the Area | 4 | completed | 1216.5 | 1419.1 | 202.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1455.7 | 1456.2 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1457.4 |  |  |
| 8962 | A Banner Day | 5 | completed | 2808.2 | 2808.7 | 0.6 |
| 3781 | Captives of the Dominion | 5 | accepted | 2828.7 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 4011.1 | 4113.8 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 4158.5 | 4194.7 | 36.2 |
| 8860 | The Protectors of Celestion | 6 | completed | 4212.6 | 14479.1 | 10266.5 |
| 6679 | Flower Brigade | 6 | completed | 4308.1 | 5591.0 | 1282.9 |
| 6674 | Catch and Release | 6 | completed | 5637.6 | 5803.6 | 165.9 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 5805.3 | 5947.0 | 141.7 |
| 6671 | A Fiery Escape | 6 | achieved | 5951.7 |  |  |
| 6670 | Reclaiming Greenbough | 6 | completed | 6149.7 | 6531.9 | 382.2 |
| 6677 | Restoring the Balance | 6 | accepted | 6538.1 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 6867.2 | 6875.8 | 8.6 |
| 4949 | Tree Hugger | 6 | completed | 6877.0 | 6906.4 | 29.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 6912.3 | 6926.5 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 6927.1 | 6983.6 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 6984.2 | 7010.9 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 7016.0 | 7054.5 | 38.5 |
| 8953 | The Algoroc Accord | 6 | completed | 7070.9 | 7080.2 | 9.3 |
| 3780 | Deadstar Annihilation | 6 | completed | 7085.8 | 7477.7 | 391.9 |
| 4520 | Tremor Ridge Kidnappings | 6 | accepted | 7481.8 |  |  |
| 10043 | Support Training: Healing | 6 | completed | 8825.8 | 8888.9 | 63.1 |
| 4523 | Local Loftite Discoveries | 6 | completed | 8893.7 | 8920.0 | 26.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 8929.4 | 8935.6 | 6.2 |
| 10073 | Support Training: Healing | 6 | accepted | 8939.2 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 9509.4 | 9630.4 | 121.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 9634.4 | 9692.5 | 58.0 |
| 5317 | An Eye for the Color | 6 | completed | 9719.4 | 9734.2 | 14.8 |
| 4948 | Release the Hounds  | 6 | accepted | 9776.4 |  |  |
| 4519 | Protostar SOS | 7 | completed | 10214.1 | 10271.9 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 10272.6 | 10326.1 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 10326.8 | 10408.6 | 81.8 |
| 4527 | Irradiated Creatures | 7 | completed | 10409.2 | 10560.7 | 151.4 |
| 4530 | Protostar Pure Loftite Survey | 7 | accepted | 10564.4 |  |  |
| 4536 | Yeti Extermination | 7 | completed | 10925.9 | 11104.1 | 178.3 |
| 4946 | Dragged Off.... | 7 | completed | 11112.9 | 11195.4 | 82.5 |
| 3792 | Trapped | 7 | completed | 11196.6 | 11533.6 | 337.0 |
| 4951 | Weapons of War | 7 | completed | 11539.6 | 12098.3 | 558.8 |
| 6619 | The Watcher's Way | 7 | completed | 12099.6 | 12188.7 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 12189.3 | 12278.7 | 89.4 |
| 6620 | Predators and Prey | 7 | accepted | 12279.3 |  |  |
| 6621 | Tools of the Trade | 7 | completed | 13464.7 | 13551.5 | 86.7 |
| 6625 | Flush the Ambush | 7 | completed | 13573.7 | 14450.8 | 877.1 |
| 6624 | Composing a Toxoid | 7 | completed | 13574.4 | 14802.3 | 1227.9 |
| 6623 | Stitched Together | 7 | completed | 14805.3 | 14874.7 | 69.4 |
| 6628 | A Heralded Horn | 7 | completed | 14936.1 | 15095.8 | 159.7 |
| 6629 | Watcher's Warning | 7 | completed | 15096.6 | 15368.4 | 271.8 |
| 9025 | An Explorer's Delicacy | 7 | completed | 15397.0 | 15397.6 | 0.6 |
| 6667 | Moodoo Voodoo | 8 | accepted | 15399.6 |  |  |
| 6666 | Bad Vibes | 8 | completed | 16233.0 | 16391.2 | 158.3 |
| 6668 | Science Lesson | 8 | completed | 16394.3 | 16404.8 | 10.6 |
| 6660 | Information Extraction | 8 | completed | 16411.7 | 16425.7 | 14.0 |
| 6661 | Moodie Necropsy | 8 | completed | 16426.3 | 16587.3 | 160.9 |
| 6662 | Grave Robbery | 8 | completed | 16587.9 | 16800.6 | 212.6 |
| 6663 | Relic Calling | 8 | completed | 16801.5 | 16931.3 | 129.8 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 16953.7 | 16995.2 | 41.5 |
| 6665 | Vegging Out | 8 | completed | 17006.6 | 17156.8 | 150.2 |
| 4971 | Marooned | 8 | completed | 17158.2 | 17171.3 | 13.1 |
| 3786 | Technical Difficulties | 8 | completed | 17290.0 | 17993.6 | 703.6 |
| 4952 | DRED Reckoning | 8 | completed | 17995.1 | 18115.1 | 120.0 |
| 3785 | Unwelcome Guests | 8 | completed | 18115.7 | 18251.7 | 135.9 |
| 3765 | He's the Brains | 8 | accepted | 18252.3 |  |  |
| 3771 | Disturbing Data | 8 | accepted | 18465.2 |  |  |
| 4538 | Expensive Diet | 8 | completed | 18763.4 | 18937.0 | 173.7 |
| 3782 | Dead Silence | 8 | completed | 18976.7 | 19045.6 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 19066.4 | 19339.3 | 272.9 |
| 4714 | Miner Savior | 9 | completed | 19368.8 | 19474.7 | 105.9 |
| 5024 | Rotten Roan | 9 | completed | 19491.5 | 19550.2 | 58.7 |
| 3912 | Roan Killers | 9 | accepted | 19550.9 |  |  |
| 4764 | A Noble Deed | 9 | completed | 19923.6 | 19929.7 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 19930.3 | 19936.6 | 6.2 |
| 5234 | Alerting the Judge | 9 | completed | 19937.2 | 19941.5 | 4.3 |
| 4784 | The Justice Assembly | 9 | accepted | 19942.2 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 19988.2 | 20388.4 | 400.3 |
| 7022 | Herbal Remedy | 9 | completed | 20615.3 | 20763.5 | 148.3 |
| 7357 | Trials of a Matria | 9 | completed | 20777.7 | 20789.7 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 20790.4 | 20885.8 | 95.4 |
| 7024 | Sylvan Test of Courage | 9 | completed | 20886.4 | 20945.8 | 59.3 |
| 7025 | Sylvan Test of Heart | 9 | accepted | 20946.4 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 21315.5 | 21360.4 | 44.9 |
| 6999 | Hijunga Defenses | 9 | completed | 21361.0 | 21659.7 | 298.7 |
| 7000 | Rowsdower at Stake | 9 | completed | 21660.3 | 21777.7 | 117.4 |
| 7002 | Breaking Free | 9 | completed | 21790.6 | 21945.1 | 154.5 |
| 7003 | Swapping Troubles | 9 | completed | 22001.2 | 22077.0 | 75.8 |
| 7004 | Biting Back | 9 | completed | 22078.7 | 22503.0 | 424.3 |
| 7005 | Risky Riches | 9 | completed | 22528.5 | 22630.6 | 102.1 |
| 7006 | On to Sylvan Glade | 9 | completed | 22631.9 | 22639.8 | 7.9 |
| 6968 | Gather the Crew | 10 | completed | 22653.1 | 22707.4 | 54.3 |
| 6969 | Making Contact | 10 | accepted | 22708.1 |  |  |
| 8813 | In Memory | 10 | completed | 22756.5 | 22769.3 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 22811.0 | 22811.6 | 0.6 |
| 5034 | The Lurking Terror | 10 | accepted | 22830.3 |  |  |
| 4723 | Thieving Skeech | 10 | completed | 23051.5 | 23194.9 | 143.4 |
| 3927 | The War On Slush | 10 | completed | 23244.7 | 23564.6 | 319.9 |
| 3925 | Slushed Away | 10 | completed | 23584.3 | 24076.5 | 492.2 |
| 8857 | Crushing the Crowes | 10 | completed | 24096.3 | 24096.9 | 0.6 |
| 4711 | Prohibition | 10 | accepted | 24108.7 |  |  |
| 4718 | Rummage for Clues | 10 | completed | 24449.4 | 24533.4 | 84.0 |
| 5408 | A Grim Inquisition | 11 | accepted | 24547.5 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 25511.5 | 25697.9 | 186.4 |
| 4737 | Freedom at Any Cost | 11 | completed | 25698.5 | 25942.9 | 244.3 |
| 4741 | Breakout | 11 | completed | 25943.5 | 26142.2 | 198.7 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 26178.0 | 26333.5 | 155.5 |
| 7617 | Rockridge Rascals | 11 | completed | 26334.8 | 26419.5 | 84.8 |
| 7618 | Small But Effective | 11 | completed | 26420.2 | 26424.9 | 4.7 |
| 7627 | Cat Burglary | 11 | completed | 26425.5 | 26484.3 | 58.8 |
| 8842 | Invading Arachnids | 11 | completed | 26485.6 | 27003.0 | 517.4 |
| 8853 | Silk Prison | 11 | completed | 27003.6 | 27094.6 | 91.0 |
| 8816 | Unwinding Webs | 11 | completed | 27118.8 | 27220.6 | 101.7 |
| 8825 | Popping Spiders | 11 | completed | 27221.8 | 27238.0 | 16.2 |
| 6995 | Primal Extraction | 12 | accepted | 27264.6 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 27267.0 | 27386.9 | 119.9 |
| 6962 | A Caring Nurturer | 12 | completed | 27396.3 | 27433.8 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 27434.5 | 27458.4 | 23.9 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 27662.6 |  |  |
| 4978 | Coming in Hot! | 12 | completed | 27966.6 | 28012.8 | 46.3 |
| 4856 | The Best Offense | 12 | achieved | 28014.3 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 4743 | Fiery Vengeance | 11 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3668 Indigenous Intelligence | the server didn't complete the quest | no ServerQuestStateChange Completed | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | kill [17075, 12516, 11950, 11951, 11953, 12525, 14119, 36507]; objective text: "Kill Dominion forces"; progress 111/1000 after 3 attempts (203 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 0/4 after 3 attempts (122 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3781 Captives of the Dominion | the objective didn't advance in three tries | activate [12537, 21015, 21016]; objective text: "Rescue $m(creature=12537)"; progress 0/3 after 3 attempts (182 s last) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 154 (Dominion Ultrabot (Northern Wilds, Camp Icefury)) joined but not finished in 4 minutes (units [12526]) |  |
| no_spawn | 1 |  | a creature the quest needs has no spawn in the world data | holdout 33: no beacon [11139] near {4643, -728, -5725} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| turn_in_refused | 1 | 6671 A Fiery Escape | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 6677 Restoring the Balance | the objective didn't advance in three tries | activate [30830]; objective text: "Commune with the Shrine of Protection"; progress 0/1 after 3 attempts (180 s last) |  |
| objective_stuck | 1 | 4520 Tremor Ridge Kidnappings | the objective didn't advance in three tries | activate [20263]; objective text: "Rescue $(creature=20264)"; progress 0/1 after 3 attempts (184 s last) | [#96](https://github.com/jrimmer/bezgelor/issues/96) |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (187 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 4948 Release the Hounds  | the objective didn't advance in three tries | activate [18899]; objective text: "Release Captured Dagun"; progress 2/3 after 3 attempts (184 s last) |  |
| objective_stuck | 1 | 4530 Protostar Pure Loftite Survey | the objective didn't advance in three tries | activate [16655]; objective text: "Mark $m(creature=16655)"; progress 0/4 after 3 attempts (184 s last) |  |
| objective_stuck | 1 | 6620 Predators and Prey | the objective didn't advance in three tries | activate [30762]; objective text: "Open $m(creature=30762)"; progress 0/4 after 3 attempts (184 s last) |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:mixed, [], [30300]}; objective text: "Collect $(vitem=145)"; progress 1/3 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 3765 He's the Brains | the objective didn't advance in three tries | kill [21278]; objective text: "Kill Dominion $m(creature=21278)"; progress 1/4 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3771 Disturbing Data | the objective didn't advance in three tries | activate [13096]; objective text: "Recover designs from $m(creature=13096)"; progress 0/4 after 3 attempts (184 s last) |  |
| objective_stuck | 1 | 3912 Roan Killers | the objective didn't advance in three tries | kill [20992]; objective text: "Kill $m(creature=20992)"; progress 1/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7025 Sylvan Test of Heart | the objective didn't advance in three tries | activate [32581]; objective text: ""; progress 4/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 5034 The Lurking Terror | the objective didn't advance in three tries | kill [14136]; objective text: "Kill the Lurking Terror"; progress 0/1 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| objective_stuck | 1 | 4711 Prohibition | the objective didn't advance in three tries | activate [17232]; objective text: "Sabotage $m(creature=17232)"; progress 3/4 after 3 attempts (188 s last) |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 4743 Fiery Vengeance | the server didn't accept the quest | no ServerQuestStateChange Accepted from Arms Cache (17402) |  |
| objective_stuck | 1 | 4983 Stone Compatriot Rescue | the objective didn't advance in three tries | activate [19324]; objective text: "Rescue Granok Mercenaries"; progress 2/3 after 3 attempts (121 s last) |  |

## Counters

- action_set_dead_retry: 2
- action_set_in_combat: 11
- action_set_updates: 7
- activations: 587
- amps_taken: 8
- attackers_cleared: 114
- bags_equipped: 1
- bags_full: 24
- cast_refused_0x4: 16
- cast_refused_0xA7: 83
- cast_refused_0xD: 1
- cast_refused_0xF: 159
- casts: 5408
- client_packets_received: 366881
- combat_log_entries: 18692
- creatures_avoided: 30
- csi_answered: 28
- deaths: 111
- equipped_upgrades: 15
- events_joined: 1
- events_timeout: 1
- fight_notes: 40
- fight_seconds: 6886
- fight_secs_died: 809
- fight_secs_futile: 1828
- fight_secs_killed: 3802
- fight_secs_timeout: 240
- fight_secs_unproven: 207
- fights_died: 77
- fights_futile: 118
- fights_killed: 243
- fights_timeout: 4
- fights_unfinished: 204
- fights_unproven: 5
- group_quests_skipped: 8
- heals_cast: 690
- holdouts_ended: 8
- holocrypt_wakes: 90
- item_uses: 21
- items_discarded: 133
- items_sold: 56
- junk_deleted: 106
- kills: 243
- loot_granted: 547
- loot_offered: 567
- metres_straight: 107697.62941760561
- metres_walked: 106013.52271294143
- objective_attempts: 331
- path_missions_tried: 3
- position_resyncs: 13
- quest_abilities_granted: 17
- quest_abilities_removed: 10
- quest_ability_casts: 44
- quests_completed: 108
- repairs: 14
- repairs_refused: 3
- rest_heals: 131
- retreats: 61
- server_warnings_by_tag: {'Ability': 13, 'Challenge': 14, 'MoveCheck': 8, 'Quest': 3, 'Repair': 3, 'Terrain': 1, 'ZoneChange': 27, 'ZoneMap': 1}
- spell_cast_notes: 33
- spells_started: 22413
- taxi_flights: 3
- taxi_gate_other_world: 4
- taxi_no_margin: 12
- taxi_no_no_node_near_target: 210
- taxi_no_no_unlocked_nodes: 93
- taxi_no_no_vendor_in_reach: 265
- taxi_notes: 80
- taxi_s: 445
- teleports: 115
- time_combat_s: 7700
- time_dialog_s: 202
- time_housekeeping_s: 46
- time_loot_s: 214
- time_overhead_s: 839
- time_pump_s: 28363
- time_recover_s: 4570
- time_side_s: 125
- time_stuck_s: 6060
- time_travel_s: 11484
- time_using_s: 3655
- training_room_entries: 2
- travel_calls: 587
- turn_in_room_made: 0
- units_credited: 275
- units_missed: 47
- vacuums: 248
- xp_kill: 10725
- xp_kill_events: 276
- xp_other: 76
- xp_quest: 27977
- xp_rest_bonus: 0
- zone_changes: 330
