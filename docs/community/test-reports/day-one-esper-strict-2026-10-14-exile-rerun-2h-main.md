# Day one: esper (Exile), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `ace437ff` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 7242.2 s (budget 7200 s) |
| Quests | 102 completed of 122 attempted |
| Deaths | 28 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=esper DAY_ONE_CSI=0 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.3 |
| 4 | 550.1 |
| 5 | 978.2 |
| 6 | 1906.1 |
| 7 | 2348.5 |
| 8 | 2931.7 |
| 9 | 4340.6 |
| 10 | 5170.8 |
| 11 | 6078.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 6.0 | 218.6 | 212.6 |
| 3667 | The Tower | 3 | completed | 238.2 | 240.2 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 240.7 | 343.0 | 102.3 |
| 8961 | Wreckage Refuge | 3 | completed | 343.8 | 344.4 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 345.2 | 345.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 346.7 | 347.2 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 348.1 | 348.6 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 349.2 | 550.1 | 200.9 |
| 3741 | Scattered Supplies | 4 | completed | 550.8 | 571.4 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 572.0 | 586.3 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 586.8 | 739.4 | 152.6 |
| 4526 | Spatial Anomaly | 4 | completed | 740.1 | 743.0 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 743.8 | 753.3 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 754.2 | 754.7 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 755.7 | 756.3 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 757.0 |  |  |
| 8962 | A Banner Day | 5 | completed | 1071.9 | 1072.4 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1073.1 | 1079.3 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 1080.3 | 1081.2 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 1081.8 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 1273.9 | 1274.4 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1275.8 | 1304.0 | 28.2 |
| 4948 | Release the Hounds  | 6 | completed | 1305.0 | 1315.6 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 1316.3 | 1326.6 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1327.2 | 1327.8 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1328.4 | 1339.4 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1340.0 |  |  |
| 5317 | An Eye for the Color | 6 | completed | 1905.2 | 1906.1 | 0.8 |
| 8953 | The Algoroc Accord | 6 | completed | 1906.6 | 1907.2 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1907.8 | 1956.3 | 48.5 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1956.9 | 1961.1 | 4.2 |
| 10043 | Support Training: Healing | 6 | accepted | 1961.7 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1970.5 | 1974.9 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1975.8 | 1981.5 | 5.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 1982.3 | 2401.6 | 419.3 |
| 6679 | Flower Brigade | 6 | completed | 1985.8 | 2188.6 | 202.8 |
| 6674 | Catch and Release | 6 | completed | 2189.6 | 2212.2 | 22.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2212.8 | 2229.5 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 2230.1 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 2234.7 | 2237.4 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2238.4 | 2322.7 | 84.3 |
| 6677 | Restoring the Balance | 6 | completed | 2323.3 | 2345.9 | 22.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 2347.2 | 2348.5 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2349.2 | 2354.0 | 4.7 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2354.7 | 2359.4 | 4.7 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2362.1 | 2362.6 | 0.6 |
| 6628 | A Heralded Horn | 7 | completed | 2363.5 | 2400.7 | 37.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2402.2 | 2414.6 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 2415.2 | 2671.7 | 256.5 |
| 6621 | Tools of the Trade | 7 | completed | 2672.2 | 2687.5 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 2688.4 | 2700.8 | 12.4 |
| 6629 | Watcher's Warning | 7 | completed | 2701.7 | 2834.5 | 132.8 |
| 4951 | Weapons of War | 7 | completed | 2835.9 | 2844.0 | 8.2 |
| 4519 | Protostar SOS | 7 | completed | 2845.4 | 2846.4 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 2847.0 | 2858.1 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2858.6 | 2866.1 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2866.7 | 2931.7 | 65.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2932.5 | 2947.1 | 14.6 |
| 4536 | Yeti Extermination | 7 | completed | 2947.7 | 3014.5 | 66.9 |
| 4946 | Dragged Off.... | 7 | completed | 3015.1 | 3029.2 | 14.1 |
| 4538 | Expensive Diet | 8 | completed | 3030.6 | 3151.4 | 120.9 |
| 3786 | Technical Difficulties | 8 | completed | 3152.2 | 3166.0 | 13.7 |
| 4952 | DRED Reckoning | 8 | accepted | 3166.5 |  |  |
| 3771 | Disturbing Data | 8 | completed | 3199.5 | 3213.7 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 3214.3 | 3299.5 | 85.2 |
| 3765 | He's the Brains | 8 | accepted | 3300.1 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 3413.4 | 3582.4 | 169.0 |
| 4971 | Marooned | 8 | completed | 3599.5 | 3604.4 | 4.8 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 3605.7 |  |  |
| 6660 | Information Extraction | 8 | completed | 3874.4 | 3904.9 | 30.5 |
| 6661 | Moodie Necropsy | 8 | completed | 3905.5 | 3915.5 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 3916.0 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 3969.7 |  |  |
| 6666 | Bad Vibes | 8 | completed | 4286.9 | 4294.0 | 7.1 |
| 6668 | Science Lesson | 8 | completed | 4294.6 | 4300.0 | 5.5 |
| 6626 | End of the Elders | 8 | completed | 4301.5 | 4327.1 | 25.7 |
| 6797 | Tampered Signals | 8 | completed | 4327.7 | 4340.6 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 4341.3 | 4360.9 | 19.6 |
| 6659 | A Visit to the Doctor | 8 | completed | 4361.8 | 4363.2 | 1.4 |
| 6998 | Gargantuan Tale | 9 | completed | 4364.2 | 4367.6 | 3.4 |
| 6999 | Hijunga Defenses | 9 | accepted | 4368.2 |  |  |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 4548.1 | 4745.3 | 197.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 4745.9 | 4755.9 | 9.9 |
| 7022 | Herbal Remedy | 9 | accepted | 4757.3 |  |  |
| 4714 | Miner Savior | 9 | completed | 4852.2 | 4899.4 | 47.2 |
| 5024 | Rotten Roan | 9 | completed | 4900.0 | 4910.9 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 4911.5 | 5114.2 | 202.7 |
| 4764 | A Noble Deed | 9 | completed | 5114.8 | 5118.6 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 5119.2 | 5119.7 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 5120.3 | 5120.9 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 5122.0 | 5135.7 | 13.8 |
| 4711 | Prohibition | 10 | completed | 5136.6 | 5170.8 | 34.3 |
| 3927 | The War On Slush | 10 | completed | 5171.6 | 5344.2 | 172.6 |
| 3925 | Slushed Away | 10 | completed | 5364.0 | 5508.0 | 144.0 |
| 8857 | Crushing the Crowes | 10 | completed | 5508.6 | 5509.2 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 5510.0 | 5521.8 | 11.7 |
| 3915 | A Freebot Puzzle | 10 | completed | 5522.6 | 5593.5 | 70.9 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5613.5 | 5633.2 | 19.6 |
| 4723 | Thieving Skeech | 10 | completed | 5652.8 | 5686.8 | 34.1 |
| 5034 | The Lurking Terror | 10 | completed | 5707.3 | 5743.5 | 36.3 |
| 6968 | Gather the Crew | 10 | accepted | 5744.9 |  |  |
| 8816 | Unwinding Webs | 11 | completed | 5766.5 | 5771.8 | 5.3 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | accepted | 5772.7 |  |  |
| 8825 | Popping Spiders | 11 | completed | 5890.7 | 5898.2 | 7.5 |
| 8842 | Invading Arachnids | 11 | completed | 5899.0 | 6023.1 | 124.2 |
| 8853 | Silk Prison | 11 | completed | 6023.7 | 6031.9 | 8.2 |
| 7617 | Rockridge Rascals | 11 | completed | 6033.4 | 6056.5 | 23.1 |
| 7618 | Small But Effective | 11 | completed | 6057.1 | 6060.3 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 6060.9 | 6078.0 | 17.0 |
| 5408 | A Grim Inquisition | 11 | accepted | 6079.2 |  |  |
| 4743 | Fiery Vengeance | 11 | accepted | 6342.7 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6528.4 | 6661.5 | 133.2 |
| 4737 | Freedom at Any Cost | 11 | completed | 6662.1 | 6692.6 | 30.5 |
| 4741 | Breakout | 11 | completed | 6712.2 | 6717.9 | 5.7 |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 6719.0 |  |  |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 6774.9 | 6913.5 | 138.6 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 6914.4 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 7043.4 |  |  |
| 4982 | Following Orders | 12 | completed | 7066.8 | 7071.4 | 4.6 |
| 4826 | Power Struggle  | 12 | completed | 7072.3 | 7073.2 | 0.9 |
| 4984 | Death from Above | 12 | completed | 7073.9 | 7079.4 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | accepted | 7080.3 |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 0/4 after 3 attempts (6 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 3487  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [12526] near their spawns in world 426 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | kill [12526]; objective text: "Destroy the $(creature=12526)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_spawn | 3 | 3780  | a creature the quest needs has no spawn in the world data | no spawn of [20811, 20792, 20793, 20806, 61523, 61551, 13669] ("Deadstar Trained Dagun{p:Deadstar Trained Dagun}", "Deadstar Brawler", "Deadstar Rifleman{p:Deadstar Riflemen}") in world 426 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3780 Deadstar Annihilation | the objective didn't advance in three tries | kill [20811, 20792, 20793, 20806, 61523, 61551, 13669]; objective text: "INVISIBLE"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 3780  | a creature the quest needs has no spawn in the world data | no spawn of [13669] ("Lieutenant Pragg") in world 426 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3780 Deadstar Annihilation | the objective didn't advance in three tries | kill [13669]; objective text: "Kill $(creature=13669)"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (191 s last) |  |
| no_heal | 3 |  |  | no healing ability in the action set [19102, 19019, 19022, 28756, 19136] |  |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 188/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld for world 51 {1270.753, -948.8073, -2350.213}; server said [""] |  |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18957] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18957]; objective text: "Kill $(creature=18957)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18958] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18958]; objective text: "Kill $(creature=18958)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4952 DRED Reckoning | only blocked or optional objectives were left | objectives left: #0 7010 (type 2), #1 7011 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 3765  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13081] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3765 He's the Brains | the objective didn't advance in three tries | kill [13081]; objective text: "Kill $(creature=13081)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 3765 He's the Brains | only blocked or optional objectives were left | objectives left: #0 4848 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | the objective didn't advance in three tries | kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 13866 (type 2) |  |
| objective_stuck | 1 | 6662 Grave Robbery | the objective didn't advance in three tries | activate [30871]; objective text: "Dig up Darkloam Graves to steal Moodie Ritual Relics"; progress 0/5 after 3 attempts (17 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 34608, []}; objective text: "Construct the Moodie Fear Fetish"; progress 0/1 after 3 attempts (2 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6999 Hijunga Defenses | the objective didn't advance in three tries | activate [33024]; objective text: "Arm $m(creature=33024)"; progress 0/5 after 3 attempts (16 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 6999 Hijunga Defenses | only blocked or optional objectives were left | objectives left: #0 12750 (type 14) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 7022 Herbal Remedy | the objective didn't advance in three tries | activate [33207]; objective text: "Collect $m(vitem=232)"; progress 0/5 after 3 attempts (31 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 7022 Herbal Remedy | only blocked or optional objectives were left | objectives left: #0 12823 (type 32) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6968 Gather the Crew | the objective didn't advance in three tries | activate [32907]; objective text: "Set travel coordinates on $m(creature=32907) to 7319"; progress 0/3 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 7108 WANTED: Darkbite [GROUP 2+] | the objective didn't advance in three tries | kill [33850]; objective text: "Kill $(creature=33850)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7108 WANTED: Darkbite [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 13078 (type 2) |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 5408 A Grim Inquisition | only blocked or optional objectives were left | objectives left: #1 7910 (type 2) |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (25 s last) |  |
| quest_not_achieved | 1 | 4743 Fiery Vengeance | only blocked or optional objectives were left | objectives left: #0 6553 (type 14), #1 7616 (type 12), #2 7617 (type 12), #3 7618 (type 12) |  |
| unsupported_objective | 1 | 7616 Corrupted Reconnaissance | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Find $(creature=37320)"; progress 0/1 after 1 attempts (0 s last) |  |
| no_live_target | 3 | 7616  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [37320] near their spawns in world 51 |  |
| objective_stuck | 1 | 7616 Corrupted Reconnaissance | the objective didn't advance in three tries | kill [37320]; objective text: "Kill $(creature=37320)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 4983 Stone Compatriot Rescue | the objective didn't advance in three tries | activate [19324]; objective text: "Rescue Granok Mercenaries"; progress 0/3 after 3 attempts (16 s last) |  |
| quest_not_achieved | 1 | 4983 Stone Compatriot Rescue | only blocked or optional objectives were left | objectives left: #0 7090 (type 12) |  |
| objective_stuck | 1 | 4978 Coming in Hot! | the objective didn't advance in three tries | location [{51, {4354.560059, -1076.595337, -3725.235596}}]; objective text: "Activate the beacon and defend the Landing Zone"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 4
- action_set_updates: 6
- activations: 467
- amps_taken: 8
- bags_full: 147
- cast_refused_0x33: 220
- cast_refused_0xB6: 293
- casts: 4012
- client_packets_received: 163008
- combat_log_entries: 6382
- deaths: 28
- equipped_upgrades: 5
- events_not_started: 1
- fight_notes: 36
- fight_seconds: 4213
- fight_secs_died: 37
- fight_secs_futile: 385
- fight_secs_killed: 3131
- fight_secs_timeout: 660
- fights_died: 4
- fights_futile: 21
- fights_killed: 208
- fights_timeout: 11
- fights_unfinished: 36
- heals_cast: 532
- holdouts_ended: 3
- junk_deleted: 15
- kills: 208
- loot_granted: 393
- loot_offered: 393
- objective_attempts: 245
- path_missions_tried: 3
- quest_abilities_granted: 34
- quest_abilities_removed: 8
- quest_ability_casts: 16
- quests_completed: 102
- repairs: 5
- repairs_refused: 1
- rest_heals: 107
- retreats: 13
- server_warnings_by_tag: {'Ability': 4, 'Challenge': 6, 'Repair': 1}
- shields_cast: 41
- spells_started: 9771
- teleports: 61
- time_combat_s: 4323
- time_dialog_s: 84
- time_housekeeping_s: 8
- time_loot_s: 205
- time_overhead_s: 164
- time_pump_s: 7169
- time_recover_s: 1301
- time_side_s: 26
- time_stuck_s: 1889
- time_travel_s: 272
- time_using_s: 859
- training_room_entries: 1
- vacuums: 170
- xp_kill: 9695
- xp_kill_events: 248
- xp_other: 578
- xp_quest: 27155
- xp_rest_bonus: 0
- zone_changes: 213
