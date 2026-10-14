# Day one: warrior (Exile), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `bf570185` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 7200.4 s (budget 7200 s) |
| Quests | 107 completed of 134 attempted |
| Deaths | 48 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.5 |
| 4 | 456.2 |
| 5 | 931.9 |
| 6 | 1285.8 |
| 7 | 1720.0 |
| 8 | 2312.3 |
| 9 | 3593.6 |
| 10 | 4580.6 |
| 11 | 6555.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 6.1 | 185.2 | 179.0 |
| 3667 | The Tower | 3 | completed | 185.7 | 187.7 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 188.2 | 279.6 | 91.3 |
| 8961 | Wreckage Refuge | 3 | completed | 280.5 | 281.1 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 281.9 | 282.5 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 283.4 | 283.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 284.8 | 285.3 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 285.9 | 456.2 | 170.4 |
| 3741 | Scattered Supplies | 4 | completed | 457.0 | 477.5 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 478.1 | 492.4 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 493.1 | 634.0 | 140.9 |
| 4526 | Spatial Anomaly | 4 | completed | 634.7 | 637.5 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 638.3 | 647.8 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 648.8 | 649.4 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 650.4 | 650.9 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 651.6 |  |  |
| 8962 | A Banner Day | 5 | completed | 960.2 | 960.7 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 961.4 | 967.6 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 968.6 | 969.6 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 970.1 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 1167.1 | 1167.7 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1169.0 | 1183.8 | 14.8 |
| 4948 | Release the Hounds  | 6 | completed | 1184.8 | 1195.5 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 1196.0 | 1206.3 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1206.9 | 1207.5 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1208.1 | 1219.1 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1219.7 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 1234.4 | 1235.0 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1235.6 | 1281.0 | 45.4 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1281.6 | 1285.8 | 4.2 |
| 10070 | Support Training: Tanking | 6 | accepted | 1286.3 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1349.5 | 1353.8 | 4.2 |
| 6680 | Nature's Nightlight | 6 | completed | 1356.4 | 1360.8 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1361.7 | 1367.4 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1368.3 | 2126.5 | 758.2 |
| 6679 | Flower Brigade | 6 | completed | 1371.8 | 1540.7 | 168.9 |
| 6674 | Catch and Release | 6 | completed | 1541.7 | 1564.2 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1564.7 | 1581.5 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 1582.0 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1586.6 | 1589.4 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1590.4 | 1696.8 | 106.5 |
| 6677 | Restoring the Balance | 6 | completed | 1697.4 | 1720.0 | 22.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 1721.5 | 1722.9 | 1.4 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1723.4 | 1728.2 | 4.7 |
| 5317 | An Eye for the Color | 6 | completed | 1729.1 | 1729.9 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 1730.5 | 1731.5 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 1732.1 | 1743.2 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1743.7 | 1751.2 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1751.8 | 1805.9 | 54.1 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1806.7 | 1821.3 | 14.6 |
| 4536 | Yeti Extermination | 7 | accepted | 1821.8 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 1907.2 | 1921.1 | 13.8 |
| 4951 | Weapons of War | 7 | completed | 1922.4 | 1930.5 | 8.1 |
| 6619 | The Watcher's Way | 7 | completed | 1931.9 | 1935.4 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1936.0 | 1948.4 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 1949.0 | 2125.9 | 176.9 |
| 6621 | Tools of the Trade | 7 | completed | 2127.1 | 2142.3 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 2143.2 | 2155.6 | 12.4 |
| 6628 | A Heralded Horn | 7 | completed | 2156.5 | 2193.8 | 37.4 |
| 6629 | Watcher's Warning | 7 | completed | 2194.4 | 2313.2 | 118.7 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2314.1 | 2314.6 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2316.0 | 2342.2 | 26.2 |
| 6797 | Tampered Signals | 8 | completed | 2342.8 | 2355.5 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 2356.1 | 2375.4 | 19.3 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 2376.3 |  |  |
| 6660 | Information Extraction | 8 | completed | 2507.8 | 2519.2 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 2519.8 | 2529.8 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 2530.4 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 2583.9 |  |  |
| 6666 | Bad Vibes | 8 | completed | 2904.1 | 2911.1 | 7.0 |
| 6668 | Science Lesson | 8 | completed | 2911.7 | 2917.1 | 5.4 |
| 6659 | A Visit to the Doctor | 8 | completed | 2918.2 | 2919.5 | 1.3 |
| 4971 | Marooned | 8 | completed | 2920.8 | 2925.6 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 2942.5 | 2957.5 | 14.9 |
| 4952 | DRED Reckoning | 8 | accepted | 2958.1 |  |  |
| 3771 | Disturbing Data | 8 | completed | 2991.0 | 3005.2 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 3005.8 | 3103.1 | 97.3 |
| 3765 | He's the Brains | 8 | accepted | 3103.6 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted | 3249.4 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3406.6 | 3533.1 | 126.6 |
| 4714 | Miner Savior | 9 | completed | 3534.1 | 3594.4 | 60.2 |
| 5024 | Rotten Roan | 9 | completed | 3595.0 | 3605.9 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 3606.5 | 3816.5 | 210.0 |
| 4764 | A Noble Deed | 9 | completed | 3817.1 | 3820.9 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3821.4 | 3822.0 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3822.6 | 3823.2 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 3824.2 | 3857.0 | 32.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 3877.4 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 4041.9 | 4045.0 | 3.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 4045.7 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 4256.1 | 4266.1 | 10.0 |
| 7022 | Herbal Remedy | 9 | accepted | 4267.5 |  |  |
| 6968 | Gather the Crew | 10 | accepted | 4361.9 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 4384.1 | 4419.1 | 35.0 |
| 4723 | Thieving Skeech | 10 | completed | 4419.8 | 4433.2 | 13.5 |
| 3915 | A Freebot Puzzle | 10 | completed | 4434.1 | 4528.2 | 94.1 |
| 4711 | Prohibition | 10 | completed | 4547.9 | 4580.6 | 32.7 |
| 3927 | The War On Slush | 10 | completed | 4600.3 | 4714.8 | 114.5 |
| 3925 | Slushed Away | 10 | completed | 4715.4 | 4903.7 | 188.3 |
| 8857 | Crushing the Crowes | 10 | completed | 4921.3 | 4921.9 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 4922.7 | 4934.4 | 11.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4935.3 | 4935.9 | 0.6 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | accepted | 4936.5 |  |  |
| 5408 | A Grim Inquisition | 11 | accepted | 5075.9 |  |  |
| 4743 | Fiery Vengeance | 11 | accepted | 5523.9 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 5667.4 | 6051.4 | 384.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 6052.0 | 6082.5 | 30.5 |
| 4741 | Breakout | 11 | completed | 6102.1 | 6107.8 | 5.7 |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 6108.8 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 6175.0 | 6235.0 | 60.0 |
| 7618 | Small But Effective | 11 | completed | 6235.6 | 6238.8 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 6239.4 | 6256.4 | 17.0 |
| 8842 | Invading Arachnids | 11 | completed | 6257.7 | 6546.8 | 289.1 |
| 8853 | Silk Prison | 11 | completed | 6547.4 | 6555.6 | 8.2 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | accepted | 6556.4 |  |  |
| 8825 | Popping Spiders | 11 | completed | 6650.7 | 6696.0 | 45.3 |
| 8816 | Unwinding Webs | 11 | completed | 6696.6 | 6701.8 | 5.2 |
| 7028 | Surf's Way Up | 12 | completed | 6703.1 | 6709.8 | 6.6 |
| 6995 | Primal Extraction | 12 | accepted | 6710.4 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 6711.3 | 6733.0 | 21.7 |
| 6963 | Indigenous Mapping | 12 | completed | 6733.6 | 6739.2 | 5.6 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 6740.6 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 6792.1 |  |  |
| 4982 | Following Orders | 12 | completed | 6796.6 | 6801.5 | 4.9 |
| 4826 | Power Struggle  | 12 | completed | 6802.4 | 6803.3 | 0.9 |
| 4984 | Death from Above | 12 | completed | 6804.0 | 6809.5 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | accepted | 6810.5 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 6941.2 | 7139.4 | 198.2 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 7140.1 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 7152.6 | 7154.5 | 1.9 |
| 7064 | Desperate Times | 13 | completed | 7155.4 | 7174.2 | 18.8 |
| 6897 | Decontamination | 13 | completed | 7174.9 | 7181.6 | 6.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 7182.2 | 7186.7 | 4.5 |
| 6899 | Ring of Fire | 13 | accepted | 7187.3 |  |  |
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
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (0 s last) |  |
| teleport_failed | 3 | 10070  | a GM teleport was refused | interacting with teleporter 71124 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | {:training_room, 4819}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10070  | a creature the quest needs has no spawn in the world data | no spawn of [70975] ("Holo-Assailant") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | activate [70975]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 940/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4536 Yeti Extermination | the objective didn't advance in three tries | kill [16040, 16041, 16042]; objective text: "Kill Yeti in Icemaw Cavern"; progress 0/1000 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4536 Yeti Extermination | only blocked or optional objectives were left | objectives left: #0 6176 (type 8) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | the objective didn't advance in three tries | kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 13866 (type 2) |  |
| objective_stuck | 1 | 6662 Grave Robbery | the objective didn't advance in three tries | activate [30871]; objective text: "Dig up Darkloam Graves to steal Moodie Ritual Relics"; progress 0/5 after 3 attempts (16 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 34608, []}; objective text: "Construct the Moodie Fear Fetish"; progress 0/1 after 3 attempts (2 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18957] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18957]; objective text: "Kill $(creature=18957)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18958] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18958]; objective text: "Kill $(creature=18958)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4952 DRED Reckoning | only blocked or optional objectives were left | objectives left: #0 7010 (type 2), #1 7011 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 3765  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13081] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3765 He's the Brains | the objective didn't advance in three tries | kill [13081]; objective text: "Kill $(creature=13081)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 3765 He's the Brains | only blocked or optional objectives were left | objectives left: #0 4848 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3889 WANTED: Demonclaw [GROUP 2+] | the objective didn't advance in three tries | kill [13639]; objective text: "Find and kill $(creature=13639)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 3889 WANTED: Demonclaw [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 5057 (type 2) |  |
| objective_stuck | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | the objective didn't advance in three tries | kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 12705 (type 2) |  |
| objective_stuck | 1 | 6999 Hijunga Defenses | the objective didn't advance in three tries | activate [33024]; objective text: "Arm $m(creature=33024)"; progress 0/5 after 3 attempts (16 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 6999 Hijunga Defenses | only blocked or optional objectives were left | objectives left: #0 12750 (type 14) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 7022 Herbal Remedy | the objective didn't advance in three tries | activate [33207]; objective text: "Collect $m(vitem=232)"; progress 0/5 after 3 attempts (31 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 7022 Herbal Remedy | only blocked or optional objectives were left | objectives left: #0 12823 (type 32) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6968 Gather the Crew | the objective didn't advance in three tries | activate [32907]; objective text: "Set travel coordinates on $m(creature=32907) to 7319"; progress 0/3 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3913 WANTED: Blackpaw [GROUP 2+] | the objective didn't advance in three tries | kill [13803]; objective text: "Kill $(creature=13803)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 3913 WANTED: Blackpaw [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 5097 (type 2) |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 5408 A Grim Inquisition | only blocked or optional objectives were left | objectives left: #1 7910 (type 2) |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 4743 Fiery Vengeance | only blocked or optional objectives were left | objectives left: #0 6553 (type 14), #1 7616 (type 12), #2 7617 (type 12), #3 7618 (type 12) |  |
| unsupported_objective | 1 | 7616 Corrupted Reconnaissance | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Find $(creature=37320)"; progress 0/1 after 1 attempts (0 s last) |  |
| no_live_target | 3 | 7616  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [37320] near their spawns in world 51 |  |
| objective_stuck | 1 | 7616 Corrupted Reconnaissance | the objective didn't advance in three tries | kill [37320]; objective text: "Kill $(creature=37320)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 7108 WANTED: Darkbite [GROUP 2+] | the objective didn't advance in three tries | kill [33850]; objective text: "Kill $(creature=33850)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7108 WANTED: Darkbite [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 13078 (type 2) |  |
| objective_stuck | 1 | 6995 Primal Extraction | the objective didn't advance in three tries | {:follows_previous, 336}; objective text: "Defend the $(creature=47879)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6995 Primal Extraction | the objective didn't advance in three tries | {:follows_previous, 337}; objective text: "Defend the $(creature=47879)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6995 Primal Extraction | the objective didn't advance in three tries | {:follows_previous, 338}; objective text: "Defend the $(creature=47879)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 6995 Primal Extraction | only blocked or optional objectives were left | objectives left: #0 12699 (type 12), #1 12780 (type 25), #2 12701 (type 12), #3 12961 (type 25), #4 12700 (type 12), #5 12965 (type 25) |  |
| objective_stuck | 1 | 4983 Stone Compatriot Rescue | the objective didn't advance in three tries | activate [19324]; objective text: "Rescue Granok Mercenaries"; progress 0/3 after 3 attempts (16 s last) |  |
| quest_not_achieved | 1 | 4983 Stone Compatriot Rescue | only blocked or optional objectives were left | objectives left: #0 7090 (type 12) |  |
| objective_stuck | 1 | 4978 Coming in Hot! | the objective didn't advance in three tries | location [{51, {4354.560059, -1076.595337, -3725.235596}}]; objective text: "Activate the beacon and defend the Landing Zone"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4973 WANTED: The Dredger [GROUP 2+] | the objective didn't advance in three tries | kill [18630]; objective text: "Kill the Dredger"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 4973 WANTED: The Dredger [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 7051 (type 2) |  |
| objective_stuck | 1 | 10125 Expedition: Outpost M-13 | the objective didn't advance in three tries | location [{22, {-4882.003906, -930.379883, -98.11557}}, {22, {-2574.377686, -779.75415, -3472.964844}}]; objective text: "Save Outpost M-13"; progress 0/1 after 3 attempts (3 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 6
- activations: 451
- amps_taken: 8
- bags_full: 154
- cast_refused_0x33: 158
- cast_refused_0xF: 171
- casts: 6122
- client_packets_received: 195419
- combat_log_entries: 7270
- creatures_avoided: 8
- deaths: 48
- equipped_upgrades: 5
- events_not_started: 1
- fight_notes: 31
- fight_seconds: 3285
- fight_secs_died: 573
- fight_secs_futile: 209
- fight_secs_killed: 2503
- fights_died: 19
- fights_futile: 12
- fights_killed: 187
- fights_unfinished: 31
- holdouts_ended: 3
- junk_deleted: 17
- kills: 187
- loot_granted: 423
- loot_offered: 436
- objective_attempts: 300
- path_missions_completed: 3
- path_missions_tried: 3
- quest_abilities_granted: 69
- quest_abilities_removed: 8
- quest_ability_casts: 17
- quests_completed: 107
- repairs: 9
- retreats: 24
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 11, 'Instance': 3}
- spells_started: 13425
- teleports: 93
- time_combat_s: 3387
- time_dialog_s: 89
- time_housekeeping_s: 9
- time_loot_s: 157
- time_overhead_s: 237
- time_pump_s: 7127
- time_recover_s: 2098
- time_side_s: 70
- time_stuck_s: 1296
- time_travel_s: 286
- time_using_s: 868
- vacuums: 187
- xp_kill: 8430
- xp_kill_events: 212
- xp_other: 846
- xp_quest: 28892
- xp_rest_bonus: 0
- zone_changes: 278
