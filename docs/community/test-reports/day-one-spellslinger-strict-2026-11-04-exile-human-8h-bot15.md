# Day one: spellslinger (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 27836.0 s (budget 28800 s) |
| Quests | 199 completed of 201 attempted |
| Deaths | 48 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.2 |
| 4 | 468.3 |
| 5 | 1539.2 |
| 6 | 5610.6 |
| 7 | 7140.5 |
| 8 | 9698.8 |
| 9 | 11811.9 |
| 10 | 14218.8 |
| 11 | 16530.1 |
| 12 | 18307.6 |
| 13 | 21110.1 |
| 14 | 24204.8 |
| 15 | 27835.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 16.1 | 176.6 | 160.5 |
| 8961 | Wreckage Refuge | 3 | completed | 213.0 | 213.5 | 0.6 |
| 3667 | The Tower | 3 | completed | 225.6 | 233.0 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 233.6 | 367.2 | 133.6 |
| 10138 | Stormy Weather | 3 | completed | 383.8 | 384.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 418.6 | 419.2 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 465.1 | 465.6 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 466.4 | 467.0 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 467.7 | 468.3 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 469.3 | 469.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 517.3 | 517.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 518.4 | 862.9 | 344.5 |
| 3741 | Scattered Supplies | 4 | completed | 865.3 | 975.3 | 110.1 |
| 3886 | Fiery Distraction | 4 | completed | 976.0 | 1147.0 | 171.0 |
| 3797 | Securing the Area | 4 | completed | 1147.6 | 1353.5 | 205.9 |
| 4526 | Spatial Anomaly | 4 | completed | 1358.5 | 1467.7 | 109.2 |
| 3673 | Contact with Thayd | 4 | completed | 1486.9 | 1539.1 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1565.9 | 1566.4 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1615.7 | 1616.2 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1616.9 | 1617.5 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1653.1 |  |  |
| 8962 | A Banner Day | 5 | completed | 3125.7 | 3126.3 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 3146.1 | 3282.6 | 136.4 |
| 3670 | Calm Before the Storm | 5 | completed | 3328.0 | 3373.0 | 45.0 |
| 6680 | Nature's Nightlight | 6 | completed | 4388.4 | 4491.1 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 4535.8 | 4564.2 | 28.4 |
| 8860 | The Protectors of Celestion | 6 | completed | 4582.1 | 6611.3 | 2029.2 |
| 6679 | Flower Brigade | 6 | completed | 4677.7 | 5346.4 | 668.7 |
| 6674 | Catch and Release | 6 | completed | 5393.2 | 5520.4 | 127.2 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 5534.6 | 5610.6 | 76.1 |
| 6671 | A Fiery Escape | 6 | completed | 5615.5 | 5740.7 | 125.3 |
| 6670 | Reclaiming Greenbough | 6 | completed | 5753.0 | 5965.7 | 212.7 |
| 6672 | Greenbough Guardian | 6 | completed | 5966.3 | 6177.1 | 210.8 |
| 6673 | Firefighting | 6 | completed | 6177.7 | 6411.1 | 233.4 |
| 6805 | Journey to Woodhaven | 6 | completed | 6422.6 | 6573.6 | 150.9 |
| 9873 | Expedition: Lost in the Ring | 6 | completed | 6581.2 | 6602.4 | 21.2 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6603.0 | 6608.1 | 5.0 |
| 9452 | Venture into Algoroc! | 6 | completed | 6701.0 | 6821.6 | 120.6 |
| 5410 | Serve and Protect | 6 | completed | 6822.3 | 6837.4 | 15.1 |
| 3780 | Deadstar Annihilation | 6 | completed | 6838.1 | 7140.5 | 302.3 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 7144.6 | 7524.6 | 380.1 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 7533.9 | 7548.5 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 7549.2 | 7607.9 | 58.7 |
| 3777 | By Leaps and Bounds | 6 | completed | 7608.7 | 7635.7 | 27.0 |
| 4544 | Sweep and Clear | 6 | completed | 7643.0 | 7681.7 | 38.7 |
| 10043 | Support Training: Healing | 6 | completed | 7693.9 | 7749.6 | 55.7 |
| 8953 | The Algoroc Accord | 6 | completed | 7754.5 | 7764.0 | 9.5 |
| 9164 | Touring Tremor Ridge | 6 | completed | 7771.9 | 7830.1 | 58.3 |
| 4523 | Local Loftite Discoveries | 6 | completed | 7845.9 | 7873.6 | 27.7 |
| 5317 | An Eye for the Color | 6 | completed | 7888.5 | 7903.2 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 7945.4 | 8043.4 | 97.9 |
| 4949 | Tree Hugger | 6 | completed | 8055.1 | 8078.9 | 23.9 |
| 6678 | Dear to My Heart | 6 | completed | 8080.2 | 8089.2 | 9.0 |
| 6677 | Restoring the Balance | 6 | completed | 8130.0 | 8298.7 | 168.7 |
| 6619 | The Watcher's Way | 7 | completed | 8300.0 | 8389.0 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 8389.7 | 8479.3 | 89.6 |
| 6620 | Predators and Prey | 7 | completed | 8480.1 | 9033.0 | 552.9 |
| 6621 | Tools of the Trade | 7 | completed | 9037.5 | 9213.2 | 175.7 |
| 6625 | Flush the Ambush | 7 | completed | 9235.5 | 9507.6 | 272.1 |
| 6624 | Composing a Toxoid | 7 | completed | 9508.2 | 9830.5 | 322.3 |
| 6623 | Stitched Together | 7 | completed | 9833.6 | 9896.8 | 63.2 |
| 6628 | A Heralded Horn | 7 | completed | 9958.2 | 10115.7 | 157.5 |
| 6629 | Watcher's Warning | 7 | completed | 10116.4 | 10373.8 | 257.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 10402.3 | 10403.1 | 0.8 |
| 3792 | Trapped | 7 | completed | 10405.2 | 10481.1 | 75.9 |
| 4519 | Protostar SOS | 7 | completed | 10489.1 | 10547.5 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 10548.2 | 10601.8 | 53.7 |
| 4528 | Bots Can't Swim | 7 | completed | 10602.8 | 10684.8 | 82.0 |
| 4527 | Irradiated Creatures | 7 | completed | 10685.4 | 10815.3 | 129.9 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 10819.0 | 10989.6 | 170.7 |
| 4536 | Yeti Extermination | 7 | completed | 10990.4 | 11097.7 | 107.2 |
| 4946 | Dragged Off.... | 7 | completed | 11106.5 | 11189.2 | 82.6 |
| 4951 | Weapons of War | 7 | completed | 11190.4 | 11293.7 | 103.3 |
| 4952 | DRED Reckoning | 8 | completed | 11294.3 | 11444.1 | 149.8 |
| 3785 | Unwelcome Guests | 8 | completed | 11444.8 | 11630.9 | 186.1 |
| 3765 | He's the Brains | 8 | completed | 11631.5 | 11940.1 | 308.6 |
| 3766 | They're Back! | 8 | completed | 11940.9 | 12004.7 | 63.7 |
| 3782 | Dead Silence | 8 | completed | 12005.3 | 12074.4 | 69.1 |
| 3786 | Technical Difficulties | 8 | completed | 12090.0 | 12177.4 | 87.4 |
| 3769 | Up, Up, and Away | 8 | completed | 12197.8 | 12296.3 | 98.5 |
| 4538 | Expensive Diet | 8 | completed | 12325.3 | 12503.3 | 178.0 |
| 3770 | Finish Him! | 8 | completed | 12543.4 | 12687.9 | 144.6 |
| 3771 | Disturbing Data | 8 | completed | 12694.6 | 12840.7 | 146.2 |
| 5284 | Mining Opportunity | 8 | completed | 12842.2 | 12842.8 | 0.6 |
| 4971 | Marooned | 8 | completed | 12892.0 | 12905.2 | 13.2 |
| 6626 | End of the Elders | 8 | completed | 12906.5 | 12969.5 | 63.0 |
| 6797 | Tampered Signals | 8 | completed | 12973.8 | 13016.1 | 42.2 |
| 6622 | Preyfinder's Demise | 8 | completed | 13016.7 | 13045.2 | 28.5 |
| 6659 | A Visit to the Doctor | 8 | completed | 13071.7 | 13072.9 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 13073.5 | 13087.9 | 14.4 |
| 6661 | Moodie Necropsy | 8 | completed | 13088.6 | 13263.6 | 175.0 |
| 6662 | Grave Robbery | 8 | completed | 13264.3 | 13488.3 | 224.1 |
| 6663 | Relic Calling | 8 | completed | 13489.4 | 13620.9 | 131.6 |
| 6668 | Science Lesson | 8 | completed | 13627.8 | 13638.5 | 10.7 |
| 6666 | Bad Vibes | 8 | completed | 13641.2 | 13790.5 | 149.3 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 13804.7 | 13872.9 | 68.2 |
| 6667 | Moodoo Voodoo | 8 | completed | 13873.6 | 14291.1 | 417.5 |
| 6665 | Vegging Out | 8 | completed | 14302.7 | 14422.6 | 120.0 |
| 6627 | Back to Woodhaven | 8 | completed | 14486.1 | 14486.9 | 0.8 |
| 6997 | Wayfarer's Passage | 9 | completed | 14487.6 | 14598.5 | 110.9 |
| 6998 | Gargantuan Tale | 9 | completed | 14599.1 | 14644.6 | 45.4 |
| 6999 | Hijunga Defenses | 9 | completed | 14645.5 | 14909.5 | 264.1 |
| 7000 | Rowsdower at Stake | 9 | completed | 14910.2 | 15027.9 | 117.7 |
| 7002 | Breaking Free | 9 | completed | 15040.9 | 15187.3 | 146.4 |
| 7003 | Swapping Troubles | 9 | completed | 15243.5 | 15320.3 | 76.8 |
| 7004 | Biting Back | 9 | completed | 15321.8 | 15560.4 | 238.6 |
| 7005 | Risky Riches | 9 | completed | 15585.7 | 15724.6 | 138.9 |
| 7006 | On to Sylvan Glade | 9 | completed | 15725.8 | 15733.7 | 7.9 |
| 7022 | Herbal Remedy | 9 | completed | 15734.8 | 15882.6 | 147.8 |
| 7357 | Trials of a Matria | 9 | completed | 15896.8 | 15908.8 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 15909.5 | 16005.1 | 95.6 |
| 7024 | Sylvan Test of Courage | 9 | completed | 16005.7 | 16071.5 | 65.7 |
| 7025 | Sylvan Test of Heart | 9 | completed | 16072.1 | 16225.9 | 153.8 |
| 8759 | Crowning Ceremony | 9 | completed | 16241.0 | 16255.8 | 14.8 |
| 4714 | Miner Savior | 9 | completed | 16451.8 | 16530.0 | 78.2 |
| 5024 | Rotten Roan | 9 | completed | 16546.8 | 16605.6 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 16606.2 | 16880.2 | 274.0 |
| 4764 | A Noble Deed | 9 | completed | 16887.2 | 16893.3 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 16894.0 | 16900.3 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 16900.9 | 16905.3 | 4.4 |
| 4784 | The Justice Assembly | 9 | completed | 16906.0 | 17000.8 | 94.8 |
| 4789 | The Next Steps | 9 | completed | 17001.7 | 17030.3 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 17031.0 | 17070.1 | 39.1 |
| 4705 | Vigilante Justice | 9 | completed | 17070.8 | 17103.7 | 32.9 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 17106.8 | 17107.4 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 17108.1 | 17277.7 | 169.6 |
| 5021 | Fire and Forget | 9 | completed | 17292.1 | 17346.0 | 53.9 |
| 4109 | Stop the Drilling | 9 | completed | 17352.3 | 17452.9 | 100.5 |
| 4711 | Prohibition | 10 | completed | 17467.2 | 17631.2 | 164.0 |
| 3927 | The War On Slush | 10 | completed | 17650.9 | 17817.6 | 166.7 |
| 3925 | Slushed Away | 10 | completed | 17818.3 | 18161.6 | 343.3 |
| 8857 | Crushing the Crowes | 10 | completed | 18162.4 | 18163.0 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 18175.6 | 18307.6 | 132.0 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 18353.4 | 18354.0 | 0.6 |
| 4723 | Thieving Skeech | 10 | completed | 18369.2 | 18492.0 | 122.7 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 18507.5 | 18572.2 | 64.7 |
| 4785 | Emergency Extraction | 10 | completed | 18572.9 | 18805.8 | 233.0 |
| 4023 | Gallow's Departed | 9 | completed | 18808.9 | 18824.5 | 15.6 |
| 5034 | The Lurking Terror | 10 | completed | 18883.5 | 18958.3 | 74.8 |
| 7590 | Meet the Explorers Union | 10 | completed | 19150.1 | 19164.3 | 14.3 |
| 6968 | Gather the Crew | 10 | completed | 19165.0 | 19219.3 | 54.2 |
| 6969 | Making Contact | 10 | completed | 19220.0 | 19274.8 | 54.8 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 19275.4 | 19374.5 | 99.1 |
| 6970 | Follow the Data | 10 | completed | 19375.2 | 19483.7 | 108.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 19484.4 | 19614.7 | 130.3 |
| 6972 | Caretaker Showdown | 10 | completed | 19615.6 | 19769.4 | 153.8 |
| 6973 | Careful Pickings | 10 | completed | 19772.3 | 19847.2 | 74.9 |
| 6975 | GOOPed! | 10 | completed | 19862.7 | 20129.2 | 266.5 |
| 8813 | In Memory | 10 | completed | 20185.8 | 20198.5 | 12.7 |
| 7051 | Covert Communications | 11 | completed | 20224.0 | 20224.6 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 20225.3 | 20276.1 | 50.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 20276.8 | 20282.1 | 5.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 20282.8 | 20545.7 | 262.9 |
| 6984 | Divert Attention | 11 | completed | 20546.4 | 20747.3 | 200.9 |
| 6985 | Going Out with a Blast | 11 | completed | 20748.0 | 20920.4 | 172.4 |
| 6986 | Shoot for the Stars | 11 | completed | 20921.1 | 20988.8 | 67.7 |
| 6987 | Invasive Intelligence | 11 | completed | 20989.9 | 21177.7 | 187.8 |
| 6990 | Research and Development | 11 | completed | 21180.8 | 21428.7 | 247.8 |
| 6989 | Listen Like Shadows | 11 | completed | 21445.0 | 21594.1 | 149.1 |
| 8816 | Unwinding Webs | 11 | completed | 21595.4 | 21682.1 | 86.8 |
| 8842 | Invading Arachnids | 11 | completed | 21706.6 | 21916.6 | 210.0 |
| 8853 | Silk Prison | 11 | completed | 21917.3 | 22008.5 | 91.2 |
| 7617 | Rockridge Rascals | 11 | completed | 22009.8 | 22100.2 | 90.4 |
| 7618 | Small But Effective | 11 | completed | 22101.0 | 22105.8 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 22106.6 | 22165.5 | 59.0 |
| 5408 | A Grim Inquisition | 11 | completed | 22216.6 | 22538.3 | 321.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 22539.1 | 22595.9 | 56.7 |
| 4741 | Breakout | 11 | completed | 22596.6 | 22731.0 | 134.3 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 22750.7 | 22910.1 | 159.3 |
| 4743 | Fiery Vengeance | 11 | completed | 22931.1 | 23036.9 | 105.9 |
| 4771 | Automated Demolition | 11 | completed | 23069.7 | 23178.4 | 108.8 |
| 4294 | A Call to Arm | 11 | completed | 23184.7 | 23290.5 | 105.8 |
| 3939 | Alpha Strike | 11 | completed | 23292.0 | 23445.4 | 153.4 |
| 3930 | The Final Showdown | 11 | completed | 23451.8 | 23608.8 | 156.9 |
| 5425 | Gallow's Savior | 11 | completed | 23609.5 | 23645.1 | 35.6 |
| 3918 | Too Many Girrok! | 11 | completed | 23657.4 | 23811.2 | 153.8 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 23812.6 | 23946.2 | 133.6 |
| 8825 | Popping Spiders | 11 | completed | 23947.6 | 23964.3 | 16.7 |
| 6961 | A Meeting of Minds | 12 | completed | 23976.1 | 24014.1 | 37.9 |
| 6995 | Primal Extraction | 12 | accepted | 24014.8 |  |  |
| 6953 | Trespasser | 12 | completed | 24015.6 | 24040.3 | 24.7 |
| 6957 | Further Analysis | 12 | completed | 24041.1 | 24291.2 | 250.1 |
| 6955 | Seeking the Source | 12 | completed | 24344.9 | 24481.0 | 136.1 |
| 6956 | The Lifeblood Pool | 12 | completed | 24481.9 | 24542.1 | 60.2 |
| 6964 | Spilling Lifeblood | 12 | completed | 24542.9 | 24679.8 | 136.9 |
| 6959 | Horizon | 12 | completed | 24724.6 | 24785.2 | 60.6 |
| 6960 | Revealing the Source | 12 | completed | 24786.1 | 24790.2 | 4.1 |
| 6952 | Primal Blades | 12 | completed | 24791.0 | 25512.9 | 722.0 |
| 6978 | Auger Enhancements | 12 | completed | 25513.7 | 25650.2 | 136.5 |
| 6909 | Botched Negotiations | 12 | completed | 25651.0 | 25800.6 | 149.6 |
| 6979 | Godwood Ascension | 12 | completed | 25801.4 | 25925.5 | 124.1 |
| 6966 | Sapwork | 12 | completed | 25926.8 | 26118.5 | 191.6 |
| 6954 | Alchemy Hunt | 12 | completed | 26119.3 | 26699.6 | 580.3 |
| 7028 | Surf's Way Up | 12 | completed | 26702.7 | 26822.9 | 120.2 |
| 7027 | Data Mining | 12 | completed | 26823.8 | 26830.5 | 6.7 |
| 6962 | A Caring Nurturer | 12 | completed | 26850.0 | 26887.7 | 37.8 |
| 6963 | Indigenous Mapping | 12 | completed | 26888.6 | 26912.6 | 24.0 |
| 9073 | Protective Weaves | 12 | completed | 26956.3 | 27269.5 | 313.2 |
| 4830 | Dangerous Science | 12 | completed | 27446.5 | 27479.1 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 27479.9 | 27526.4 | 46.5 |
| 4856 | The Best Offense | 12 | completed | 27527.3 | 27835.6 | 308.3 |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | kill [12526]; objective text: "Destroy the $(creature=12526)"; progress 0/1 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 154 (Dominion Ultrabot (Northern Wilds, Camp Icefury)) joined but not finished in 4 minutes (units [12526]) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| no_spawn | 1 | 9873  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |

## Counters

- action_set_in_combat: 5
- action_set_updates: 11
- activations: 448
- amps_taken: 12
- attackers_cleared: 156
- bags_equipped: 1
- bags_full: 236
- cast_refused_0x11: 1
- cast_refused_0xA6: 6
- cast_refused_0xD: 1
- cast_refused_0xF: 173
- casts: 5745
- client_packets_received: 654786
- combat_log_entries: 41024
- creatures_avoided: 11
- csi_answered: 34
- deaths: 48
- equipped_upgrades: 24
- events_joined: 1
- events_timeout: 1
- fight_notes: 27
- fight_seconds: 6975
- fight_secs_died: 330
- fight_secs_killed: 6585
- fight_secs_timeout: 60
- fights_died: 26
- fights_killed: 470
- fights_timeout: 1
- fights_unfinished: 27
- group_quests_skipped: 10
- heals_cast: 24
- holdouts_ended: 9
- holocrypt_wakes: 32
- item_uses: 11
- items_discarded: 343
- items_sold: 58
- junk_deleted: 283
- kills: 470
- loot_granted: 1034
- loot_offered: 1052
- metres_straight: 138465.15522521152
- metres_walked: 138192.35547013328
- move_corrections: 1
- objective_attempts: 369
- path_missions_completed: 0
- path_missions_offered: 3
- path_missions_stuck: 3
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 16
- quest_abilities_granted: 17
- quest_abilities_removed: 16
- quest_ability_casts: 57
- quests_completed: 199
- repair_not_reached: 1
- repairs: 4
- rest_heals: 11
- retreats: 7
- server_warnings_by_tag: {'Ability': 5, 'Challenge': 47, 'Instance': 1, 'MoveCheck': 5, 'Quest': 2, 'Terrain': 1, 'ZoneChange': 28, 'untagged': 2}
- side_content_checks: 8
- side_content_foreign_world: 3
- spell_cast_notes: 30
- spells_started: 49113
- taxi_flights: 5
- taxi_gate_other_world: 7
- taxi_no_margin: 14
- taxi_no_no_node_near_target: 316
- taxi_no_no_unlocked_nodes: 104
- taxi_no_no_vendor_in_reach: 374
- taxi_notes: 80
- taxi_s: 633
- teleports: 93
- time_combat_s: 7307
- time_dialog_s: 211
- time_housekeeping_s: 85
- time_loot_s: 392
- time_overhead_s: 962
- time_pump_s: 27348
- time_recover_s: 2276
- time_side_s: 150
- time_stuck_s: 588
- time_travel_s: 14974
- time_using_s: 1478
- training_room_entries: 1
- travel_calls: 820
- turn_in_room_made: 1
- units_credited: 409
- units_missed: 5
- vacuums: 469
- xp_kill: 34259
- xp_kill_events: 529
- xp_other: 2079
- xp_quest: 64276
- xp_rest_bonus: 0
- zone_changes: 458
