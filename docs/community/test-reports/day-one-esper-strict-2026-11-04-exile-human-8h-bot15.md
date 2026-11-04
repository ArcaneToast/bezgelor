# Day one: esper (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 25073.9 s (budget 28800 s) |
| Quests | 199 completed of 201 attempted |
| Deaths | 20 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.1 |
| 4 | 480.0 |
| 5 | 1394.1 |
| 6 | 3022.0 |
| 7 | 5046.7 |
| 8 | 7141.1 |
| 9 | 9601.2 |
| 10 | 11889.9 |
| 11 | 13503.1 |
| 12 | 16050.5 |
| 13 | 18656.0 |
| 14 | 21397.8 |
| 15 | 25073.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 21.2 | 213.8 | 192.6 |
| 3667 | The Tower | 3 | completed | 214.5 | 221.8 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 222.4 | 361.6 | 139.2 |
| 8961 | Wreckage Refuge | 3 | completed | 378.1 | 378.7 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 395.4 | 396.0 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 430.4 | 430.9 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 476.8 | 477.4 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 478.2 | 478.7 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 479.4 | 480.0 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 481.0 | 481.6 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 529.0 | 529.5 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 530.1 | 800.3 | 270.2 |
| 3741 | Scattered Supplies | 4 | completed | 802.6 | 911.2 | 108.6 |
| 3886 | Fiery Distraction | 4 | completed | 912.0 | 1025.7 | 113.7 |
| 3797 | Securing the Area | 4 | completed | 1026.2 | 1208.8 | 182.6 |
| 4526 | Spatial Anomaly | 4 | completed | 1213.6 | 1322.6 | 109.0 |
| 3673 | Contact with Thayd | 4 | completed | 1341.8 | 1394.0 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1420.7 | 1421.3 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1470.6 | 1471.1 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1471.8 | 1472.4 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1508.0 | 2097.2 | 589.3 |
| 3963 | More Important Than Revenge | 5 | completed | 2116.8 | 3368.4 | 1251.6 |
| 8962 | A Banner Day | 5 | completed | 2173.6 | 2174.2 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 2193.7 | 2334.1 | 140.4 |
| 3670 | Calm Before the Storm | 5 | completed | 2379.5 | 2424.5 | 45.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 3374.6 | 3893.0 | 518.5 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 3896.9 | 4239.6 | 342.7 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 4249.2 | 4263.7 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 4264.3 | 4320.8 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 4321.4 | 4348.1 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 4353.3 | 4391.7 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4399.4 | 4404.2 | 4.9 |
| 6680 | Nature's Nightlight | 6 | completed | 4407.4 | 4510.1 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 4554.8 | 4587.8 | 33.0 |
| 8860 | The Protectors of Celestion | 6 | completed | 4605.8 | 5899.8 | 1294.1 |
| 6679 | Flower Brigade | 6 | completed | 4701.4 | 5046.6 | 345.2 |
| 6674 | Catch and Release | 6 | completed | 5093.7 | 5177.2 | 83.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 5191.2 | 5263.1 | 71.9 |
| 6671 | A Fiery Escape | 6 | completed | 5267.7 | 5366.3 | 98.6 |
| 6670 | Reclaiming Greenbough | 6 | completed | 5377.6 | 5527.1 | 149.5 |
| 6672 | Greenbough Guardian | 6 | completed | 5527.7 | 5732.7 | 205.0 |
| 6673 | Firefighting | 6 | completed | 5733.4 | 5887.9 | 154.5 |
| 6805 | Journey to Woodhaven | 6 | completed | 5901.1 | 6052.2 | 151.1 |
| 10072 | Support Training: Healing | 6 | completed | 6053.4 | 6108.7 | 55.3 |
| 6677 | Restoring the Balance | 6 | completed | 6113.7 | 6297.9 | 184.2 |
| 6678 | Dear to My Heart | 6 | completed | 6338.6 | 6357.6 | 19.0 |
| 4949 | Tree Hugger | 6 | completed | 6358.8 | 6379.6 | 20.8 |
| 8953 | The Algoroc Accord | 6 | completed | 6385.5 | 6394.6 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 6402.4 | 6460.2 | 57.7 |
| 4523 | Local Loftite Discoveries | 6 | completed | 6476.0 | 6503.6 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 6518.5 | 6533.1 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 6575.3 | 6716.6 | 141.3 |
| 9452 | Venture into Algoroc! | 6 | completed | 6889.8 | 7010.4 | 120.5 |
| 4519 | Protostar SOS | 7 | completed | 7028.2 | 7086.5 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 7087.2 | 7140.8 | 53.6 |
| 4528 | Bots Can't Swim | 7 | completed | 7141.7 | 7223.6 | 81.9 |
| 4527 | Irradiated Creatures | 7 | completed | 7224.3 | 7343.9 | 119.6 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 7347.6 | 7493.0 | 145.3 |
| 4536 | Yeti Extermination | 7 | completed | 7493.9 | 7609.1 | 115.2 |
| 4946 | Dragged Off.... | 7 | completed | 7618.1 | 7700.8 | 82.7 |
| 3792 | Trapped | 7 | completed | 7702.1 | 7778.7 | 76.6 |
| 4951 | Weapons of War | 7 | completed | 7803.8 | 8018.7 | 214.9 |
| 6619 | The Watcher's Way | 7 | completed | 8020.0 | 8109.3 | 89.4 |
| 6618 | Sanctuary Enshrined | 7 | completed | 8110.0 | 8199.7 | 89.7 |
| 6620 | Predators and Prey | 7 | completed | 8200.4 | 8799.1 | 598.6 |
| 6621 | Tools of the Trade | 7 | completed | 8803.9 | 8938.1 | 134.3 |
| 6625 | Flush the Ambush | 7 | accepted | 8979.4 |  |  |
| 6624 | Composing a Toxoid | 7 | completed | 8980.1 | 9180.1 | 200.0 |
| 6623 | Stitched Together | 7 | completed | 9183.2 | 9244.5 | 61.3 |
| 6628 | A Heralded Horn | 7 | completed | 9301.0 | 9455.8 | 154.8 |
| 6629 | Watcher's Warning | 7 | completed | 9456.4 | 9636.6 | 180.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 9665.1 | 9665.7 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 9667.7 | 9763.1 | 95.4 |
| 6797 | Tampered Signals | 8 | completed | 9786.3 | 9821.7 | 35.3 |
| 6622 | Preyfinder's Demise | 8 | completed | 9822.3 | 9840.5 | 18.2 |
| 6659 | A Visit to the Doctor | 8 | completed | 9866.8 | 9868.0 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 9868.7 | 9883.0 | 14.4 |
| 6661 | Moodie Necropsy | 8 | completed | 9883.7 | 10028.4 | 144.7 |
| 6662 | Grave Robbery | 8 | completed | 10029.0 | 10229.1 | 200.1 |
| 6663 | Relic Calling | 8 | completed | 10229.9 | 10352.2 | 122.4 |
| 6668 | Science Lesson | 8 | completed | 10359.1 | 10369.9 | 10.7 |
| 6666 | Bad Vibes | 8 | completed | 10372.6 | 10501.5 | 128.9 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 10515.8 | 10567.5 | 51.7 |
| 6667 | Moodoo Voodoo | 8 | completed | 10568.1 | 10978.4 | 410.2 |
| 6627 | Back to Woodhaven | 8 | completed | 11034.8 | 11035.4 | 0.6 |
| 4971 | Marooned | 8 | completed | 11036.7 | 11049.8 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 11098.2 | 11098.8 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 11154.1 | 11292.0 | 137.9 |
| 4952 | DRED Reckoning | 8 | completed | 11292.7 | 11382.0 | 89.3 |
| 3785 | Unwelcome Guests | 8 | completed | 11382.6 | 11468.8 | 86.2 |
| 3765 | He's the Brains | 8 | completed | 11469.4 | 11676.7 | 207.2 |
| 3766 | They're Back! | 8 | completed | 11677.5 | 11741.0 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 11741.7 | 11810.6 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 11831.4 | 11912.9 | 81.5 |
| 4538 | Expensive Diet | 8 | completed | 11942.0 | 12100.9 | 158.9 |
| 3770 | Finish Him! | 8 | completed | 12140.5 | 12232.3 | 91.7 |
| 3771 | Disturbing Data | 8 | completed | 12239.1 | 12366.2 | 127.1 |
| 4714 | Miner Savior | 9 | completed | 12395.8 | 12491.8 | 96.1 |
| 5024 | Rotten Roan | 9 | completed | 12508.4 | 12567.4 | 59.0 |
| 3912 | Roan Killers | 9 | completed | 12568.1 | 12814.4 | 246.3 |
| 4764 | A Noble Deed | 9 | completed | 12821.5 | 12827.8 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 12828.5 | 12834.8 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 12835.5 | 12839.9 | 4.4 |
| 4784 | The Justice Assembly | 9 | completed | 12840.6 | 12960.4 | 119.8 |
| 4789 | The Next Steps | 9 | completed | 12961.3 | 12990.0 | 28.7 |
| 4786 | An Explosive Disruption | 9 | completed | 12990.8 | 13030.3 | 39.5 |
| 4705 | Vigilante Justice | 9 | completed | 13031.0 | 13076.3 | 45.3 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 13079.4 | 13080.0 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 13080.7 | 13350.3 | 269.6 |
| 5021 | Fire and Forget | 9 | completed | 13364.8 | 13413.6 | 48.8 |
| 4109 | Stop the Drilling | 9 | completed | 13420.4 | 13521.0 | 100.6 |
| 7022 | Herbal Remedy | 9 | completed | 13747.9 | 13896.3 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 13910.4 | 13922.6 | 12.2 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 13923.3 | 14018.9 | 95.6 |
| 7024 | Sylvan Test of Courage | 9 | completed | 14019.6 | 14079.5 | 59.9 |
| 7025 | Sylvan Test of Heart | 9 | completed | 14080.2 | 14209.8 | 129.6 |
| 8759 | Crowning Ceremony | 9 | completed | 14224.6 | 14239.4 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 14240.7 | 14285.9 | 45.2 |
| 6999 | Hijunga Defenses | 9 | completed | 14286.7 | 14557.3 | 270.6 |
| 7000 | Rowsdower at Stake | 9 | completed | 14558.0 | 14675.7 | 117.7 |
| 7002 | Breaking Free | 9 | completed | 14688.7 | 14821.1 | 132.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 14864.8 | 14907.2 | 42.4 |
| 7003 | Swapping Troubles | 9 | completed | 14963.5 | 15039.1 | 75.6 |
| 7004 | Biting Back | 9 | completed | 15040.6 | 15213.5 | 172.8 |
| 7005 | Risky Riches | 9 | completed | 15238.6 | 15353.9 | 115.3 |
| 7006 | On to Sylvan Glade | 9 | completed | 15355.2 | 15363.1 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 15363.7 | 15377.2 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 15377.8 | 15432.1 | 54.2 |
| 6969 | Making Contact | 10 | completed | 15432.7 | 15487.5 | 54.7 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 15488.2 | 15637.1 | 149.0 |
| 6970 | Follow the Data | 10 | completed | 15637.8 | 15746.7 | 108.9 |
| 6971 | A Taste of Augmentation | 10 | completed | 15747.4 | 15895.5 | 148.2 |
| 6972 | Caretaker Showdown | 10 | completed | 15896.3 | 16050.3 | 154.1 |
| 6973 | Careful Pickings | 10 | completed | 16053.3 | 16127.4 | 74.1 |
| 6975 | GOOPed! | 10 | completed | 16142.9 | 16394.7 | 251.8 |
| 8813 | In Memory | 10 | completed | 16451.2 | 16463.8 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 16505.6 | 16506.1 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 16524.9 | 16584.5 | 59.6 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 16587.2 | 16652.0 | 64.8 |
| 4785 | Emergency Extraction | 10 | completed | 16652.7 | 16842.0 | 189.3 |
| 4023 | Gallow's Departed | 9 | completed | 16845.0 | 16860.6 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 16871.4 | 16990.6 | 119.2 |
| 3927 | The War On Slush | 10 | completed | 17040.5 | 17166.1 | 125.7 |
| 3925 | Slushed Away | 10 | completed | 17166.8 | 17437.5 | 270.7 |
| 8857 | Crushing the Crowes | 10 | completed | 17438.4 | 17439.0 | 0.6 |
| 4711 | Prohibition | 10 | completed | 17450.9 | 17537.5 | 86.7 |
| 4718 | Rummage for Clues | 10 | completed | 17550.1 | 17660.1 | 109.9 |
| 4294 | A Call to Arm | 11 | completed | 17704.5 | 17803.3 | 98.9 |
| 3939 | Alpha Strike | 11 | completed | 17804.0 | 17963.7 | 159.7 |
| 3930 | The Final Showdown | 11 | completed | 17970.1 | 18129.0 | 158.9 |
| 5425 | Gallow's Savior | 11 | completed | 18129.7 | 18165.3 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 18175.1 | 18233.8 | 58.7 |
| 5407 | Tracking the Trapper | 11 | completed | 18234.5 | 18331.8 | 97.3 |
| 3918 | Too Many Girrok! | 11 | completed | 18337.0 | 18487.2 | 150.2 |
| 4771 | Automated Demolition | 11 | completed | 18515.6 | 18656.0 | 140.3 |
| 5408 | A Grim Inquisition | 11 | completed | 18706.0 | 18894.7 | 188.8 |
| 4737 | Freedom at Any Cost | 11 | completed | 18895.6 | 18949.1 | 53.5 |
| 4741 | Breakout | 11 | completed | 18949.8 | 19068.7 | 118.9 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 19088.6 | 19245.2 | 156.6 |
| 4743 | Fiery Vengeance | 11 | completed | 19266.2 | 19373.3 | 107.0 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 19409.4 | 19510.9 | 101.5 |
| 7617 | Rockridge Rascals | 11 | completed | 19512.2 | 19624.0 | 111.8 |
| 7618 | Small But Effective | 11 | completed | 19624.7 | 19629.5 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 19630.2 | 19689.1 | 58.9 |
| 8842 | Invading Arachnids | 11 | completed | 19690.4 | 19816.7 | 126.4 |
| 8853 | Silk Prison | 11 | completed | 19817.5 | 19908.6 | 91.1 |
| 8816 | Unwinding Webs | 11 | completed | 19933.0 | 20019.1 | 86.1 |
| 7051 | Covert Communications | 11 | completed | 20049.8 | 20050.4 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 20051.1 | 20102.5 | 51.4 |
| 6982 | Reprogramming Interrogation | 11 | completed | 20103.3 | 20108.6 | 5.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 20109.3 | 20332.4 | 223.1 |
| 6984 | Divert Attention | 11 | completed | 20333.1 | 20483.1 | 149.9 |
| 6985 | Going Out with a Blast | 11 | completed | 20483.8 | 20652.3 | 168.5 |
| 6986 | Shoot for the Stars | 11 | completed | 20653.0 | 20720.8 | 67.8 |
| 6987 | Invasive Intelligence | 11 | completed | 20721.9 | 20911.9 | 190.0 |
| 6990 | Research and Development | 11 | completed | 20915.1 | 21157.2 | 242.2 |
| 6989 | Listen Like Shadows | 11 | completed | 21173.4 | 21304.6 | 131.2 |
| 8825 | Popping Spiders | 11 | completed | 21305.7 | 21322.1 | 16.4 |
| 6961 | A Meeting of Minds | 12 | completed | 21333.9 | 21371.8 | 37.9 |
| 6995 | Primal Extraction | 12 | accepted | 21372.5 |  |  |
| 6953 | Trespasser | 12 | completed | 21373.2 | 21397.8 | 24.6 |
| 6957 | Further Analysis | 12 | completed | 21398.7 | 21633.0 | 234.3 |
| 6955 | Seeking the Source | 12 | completed | 21686.7 | 21821.5 | 134.9 |
| 6956 | The Lifeblood Pool | 12 | completed | 21822.2 | 21882.5 | 60.2 |
| 6964 | Spilling Lifeblood | 12 | completed | 21883.2 | 22018.5 | 135.3 |
| 6959 | Horizon | 12 | completed | 22063.3 | 22123.8 | 60.5 |
| 6960 | Revealing the Source | 12 | completed | 22124.8 | 22128.9 | 4.1 |
| 6952 | Primal Blades | 12 | completed | 22129.6 | 22900.4 | 770.8 |
| 6978 | Auger Enhancements | 12 | completed | 22910.3 | 23046.7 | 136.4 |
| 6909 | Botched Negotiations | 12 | completed | 23047.5 | 23191.2 | 143.7 |
| 6979 | Godwood Ascension | 12 | completed | 23192.0 | 23323.0 | 131.0 |
| 6966 | Sapwork | 12 | completed | 23324.3 | 23515.6 | 191.3 |
| 6954 | Alchemy Hunt | 12 | completed | 23516.3 | 23964.9 | 448.6 |
| 7028 | Surf's Way Up | 12 | completed | 23968.0 | 24088.0 | 120.0 |
| 7027 | Data Mining | 12 | completed | 24088.9 | 24095.5 | 6.6 |
| 6962 | A Caring Nurturer | 12 | completed | 24114.9 | 24152.6 | 37.7 |
| 6963 | Indigenous Mapping | 12 | completed | 24153.4 | 24177.3 | 23.9 |
| 9073 | Protective Weaves | 12 | completed | 24220.9 | 24533.1 | 312.2 |
| 4830 | Dangerous Science | 12 | completed | 24710.1 | 24742.7 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 24743.5 | 24790.0 | 46.5 |
| 4856 | The Best Offense | 12 | completed | 24790.7 | 25073.6 | 282.9 |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 6665 | Vegging Out | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 0/5 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 6665 Vegging Out | the server didn't accept the quest | no ServerQuestStateChange Accepted from Ashrynn Strongstem (30524) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 1
- action_set_updates: 11
- activations: 432
- amps_taken: 12
- attackers_cleared: 167
- bags_equipped: 1
- bags_full: 77
- cast_refused_0x33: 275
- cast_refused_0xA6: 5
- cast_refused_0xB6: 553
- cast_refused_0xD: 3
- cast_refused_0xF: 15
- casts: 5811
- client_packets_received: 311748
- combat_log_entries: 10664
- creatures_avoided: 1
- csi_answered: 33
- deaths: 20
- equipped_upgrades: 30
- events_finished: 1
- events_joined: 1
- fight_notes: 22
- fight_seconds: 6379
- fight_secs_died: 22
- fight_secs_futile: 179
- fight_secs_killed: 5998
- fight_secs_timeout: 180
- fights_died: 5
- fights_futile: 14
- fights_killed: 500
- fights_timeout: 3
- fights_unfinished: 22
- group_quests_skipped: 10
- heals_cast: 317
- holdouts_ended: 9
- holocrypt_wakes: 12
- item_uses: 11
- items_discarded: 343
- items_sold: 60
- junk_deleted: 274
- kills: 500
- loot_granted: 1056
- loot_offered: 1070
- metres_straight: 130679.8751733819
- metres_walked: 130549.18381297152
- move_corrections: 1
- objective_attempts: 357
- path_missions_completed: 0
- path_missions_offered: 3
- path_missions_stuck: 3
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 14
- quest_abilities_granted: 19
- quest_abilities_removed: 15
- quest_ability_casts: 55
- quests_completed: 199
- repairs: 2
- rest_heals: 66
- retreats: 5
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 42, 'Instance': 1, 'MoveCheck': 5, 'Quest': 2, 'Terrain': 1, 'ZoneChange': 26, 'ZoneMap': 1, 'untagged': 3}
- shields_cast: 40
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 28
- spells_started: 15670
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 14
- taxi_no_no_node_near_target: 298
- taxi_no_no_unlocked_nodes: 89
- taxi_no_no_vendor_in_reach: 358
- taxi_notes: 80
- taxi_s: 580
- teleports: 87
- time_combat_s: 6691
- time_dialog_s: 320
- time_housekeeping_s: 82
- time_loot_s: 410
- time_overhead_s: 941
- time_pump_s: 24701
- time_recover_s: 1165
- time_side_s: 82
- time_stuck_s: 184
- time_travel_s: 13977
- time_using_s: 1406
- training_room_entries: 1
- travel_calls: 769
- turn_in_room_made: 0
- units_credited: 400
- units_missed: 6
- vacuums: 495
- xp_kill: 33588
- xp_kill_events: 542
- xp_other: 2885
- xp_quest: 64627
- xp_rest_bonus: 0
- zone_changes: 410
