# Day one: spellslinger (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `11dce192` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 28806.3 s (budget 28800 s) |
| Quests | 190 completed of 197 attempted |
| Deaths | 59 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.5 |
| 4 | 460.0 |
| 5 | 3508.5 |
| 6 | 5852.7 |
| 7 | 8150.8 |
| 8 | 10426.0 |
| 9 | 12592.0 |
| 10 | 15274.4 |
| 11 | 16979.9 |
| 12 | 20028.2 |
| 13 | 22508.7 |
| 14 | 25652.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 19.6 | 205.1 | 185.5 |
| 3667 | The Tower | 3 | completed | 205.6 | 212.9 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 213.4 | 341.6 | 128.2 |
| 8961 | Wreckage Refuge | 3 | completed | 358.1 | 358.7 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 375.5 | 376.0 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 410.4 | 411.0 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 456.8 | 457.4 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 458.2 | 458.8 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 459.4 | 460.0 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 461.1 | 461.6 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 509.0 | 509.5 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 510.1 | 864.9 | 354.8 |
| 3741 | Scattered Supplies | 4 | completed | 867.2 | 977.0 | 109.8 |
| 3886 | Fiery Distraction | 4 | achieved | 977.7 |  |  |
| 3797 | Securing the Area | 4 | completed | 1192.5 | 1394.3 | 201.8 |
| 4526 | Spatial Anomaly | 4 | completed | 1399.4 | 1508.4 | 109.1 |
| 3712 | Final Farewell | 4 | completed | 1527.7 | 1528.2 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1528.9 | 1529.5 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1579.1 | 1579.7 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1580.9 | 3788.1 | 2207.2 |
| 8962 | A Banner Day | 5 | completed | 3508.0 | 3508.5 | 0.6 |
| 3781 | Captives of the Dominion | 5 | achieved | 3528.5 |  |  |
| 3963 | More Important Than Revenge | 5 | completed | 3788.8 | 4537.6 | 748.8 |
| 3780 | Deadstar Annihilation | 6 | completed | 4544.0 | 5143.8 | 599.8 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 5147.7 | 5750.5 | 602.8 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 5753.7 | 5768.2 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 5768.8 | 5825.3 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 5825.9 | 5852.7 | 26.8 |
| 4544 | Sweep and Clear | 6 | completed | 5858.0 | 5896.4 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5904.1 | 5910.3 | 6.3 |
| 10073 | Support Training: Healing | 6 | accepted | 5913.7 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 6484.7 | 6587.4 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 6632.1 | 6665.1 | 33.0 |
| 8860 | The Protectors of Celestion | 6 | completed | 6683.1 | 10426.0 | 3742.9 |
| 6679 | Flower Brigade | 6 | completed | 6778.6 | 7277.6 | 499.0 |
| 6674 | Catch and Release | 6 | completed | 7324.4 | 7416.0 | 91.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 7430.6 | 7507.4 | 76.8 |
| 6671 | A Fiery Escape | 6 | achieved | 7512.1 |  |  |
| 6670 | Reclaiming Greenbough | 6 | completed | 7714.6 | 7921.6 | 207.0 |
| 10072 | Support Training: Healing | 6 | completed | 7926.5 | 7987.0 | 60.5 |
| 6677 | Restoring the Balance | 6 | completed | 7992.0 | 8150.7 | 158.8 |
| 6678 | Dear to My Heart | 6 | completed | 8191.6 | 8213.0 | 21.5 |
| 4949 | Tree Hugger | 6 | completed | 8214.3 | 8237.2 | 23.0 |
| 8953 | The Algoroc Accord | 6 | completed | 8243.1 | 8252.2 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 8260.0 | 8317.6 | 57.7 |
| 4523 | Local Loftite Discoveries | 6 | completed | 8333.4 | 8361.0 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 8375.8 | 8390.4 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 8432.6 | 8491.0 | 58.4 |
| 9452 | Venture into Algoroc! | 6 | completed | 8665.0 | 8785.4 | 120.4 |
| 4519 | Protostar SOS | 7 | completed | 8803.1 | 8861.3 | 58.2 |
| 4525 | Repairing the Core | 7 | completed | 8861.9 | 8915.4 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 8916.2 | 8997.8 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 8998.4 | 9131.7 | 133.2 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 9135.4 | 9309.4 | 174.1 |
| 4536 | Yeti Extermination | 7 | completed | 9310.3 | 9478.6 | 168.3 |
| 4946 | Dragged Off.... | 7 | completed | 9487.5 | 9569.9 | 82.4 |
| 3792 | Trapped | 7 | completed | 9571.1 | 9685.4 | 114.3 |
| 4951 | Weapons of War | 7 | completed | 9710.3 | 9920.8 | 210.5 |
| 6619 | The Watcher's Way | 7 | completed | 9922.0 | 10011.2 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 10011.8 | 10101.2 | 89.4 |
| 6620 | Predators and Prey | 7 | completed | 10101.8 | 10644.8 | 543.1 |
| 6621 | Tools of the Trade | 7 | completed | 10649.5 | 10775.5 | 126.0 |
| 6625 | Flush the Ambush | 7 | completed | 10797.8 | 11077.0 | 279.2 |
| 6624 | Composing a Toxoid | 7 | completed | 11077.6 | 11434.9 | 357.3 |
| 6623 | Stitched Together | 7 | completed | 11438.0 | 11501.8 | 63.9 |
| 6628 | A Heralded Horn | 7 | completed | 11563.2 | 11719.6 | 156.4 |
| 6629 | Watcher's Warning | 7 | completed | 11720.3 | 11947.6 | 227.3 |
| 9025 | An Explorer's Delicacy | 7 | completed | 11976.0 | 11976.6 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 11978.7 | 12046.6 | 68.0 |
| 6797 | Tampered Signals | 8 | completed | 12050.9 | 12099.7 | 48.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 12100.3 | 12130.3 | 30.0 |
| 6659 | A Visit to the Doctor | 8 | completed | 12156.7 | 12157.9 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 12158.6 | 12173.1 | 14.5 |
| 6661 | Moodie Necropsy | 8 | completed | 12173.7 | 12336.1 | 162.4 |
| 6662 | Grave Robbery | 8 | completed | 12336.7 | 12591.7 | 255.0 |
| 6663 | Relic Calling | 8 | completed | 12592.8 | 12736.3 | 143.4 |
| 6668 | Science Lesson | 8 | completed | 12743.1 | 12753.7 | 10.6 |
| 6666 | Bad Vibes | 8 | completed | 12756.4 | 12885.1 | 128.7 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 12899.3 | 12955.1 | 55.8 |
| 6667 | Moodoo Voodoo | 8 | completed | 12955.7 | 13430.5 | 474.8 |
| 6665 | Vegging Out | 8 | completed | 13461.1 | 13583.6 | 122.6 |
| 6627 | Back to Woodhaven | 8 | completed | 13647.0 | 13647.9 | 0.8 |
| 4971 | Marooned | 8 | completed | 13649.1 | 13662.1 | 13.0 |
| 5284 | Mining Opportunity | 8 | completed | 13710.5 | 13711.1 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 13766.4 | 13915.5 | 149.1 |
| 4952 | DRED Reckoning | 8 | completed | 13916.1 | 14013.8 | 97.7 |
| 3785 | Unwelcome Guests | 8 | completed | 14014.4 | 14134.1 | 119.7 |
| 3765 | He's the Brains | 8 | completed | 14134.7 | 14356.9 | 222.3 |
| 3766 | They're Back! | 8 | completed | 14357.7 | 14421.2 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 14421.9 | 14490.7 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 14511.5 | 14594.9 | 83.5 |
| 4538 | Expensive Diet | 8 | completed | 14623.9 | 14786.2 | 162.4 |
| 3770 | Finish Him! | 8 | completed | 14825.9 | 14962.5 | 136.7 |
| 3771 | Disturbing Data | 8 | completed | 14969.4 | 15111.0 | 141.6 |
| 4714 | Miner Savior | 9 | completed | 15140.5 | 15274.2 | 133.7 |
| 5024 | Rotten Roan | 9 | completed | 15290.8 | 15349.5 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 15350.2 | 15680.8 | 330.6 |
| 4764 | A Noble Deed | 9 | completed | 15687.8 | 15694.0 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 15694.6 | 15700.8 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 15701.5 | 15705.8 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 15706.4 | 15801.7 | 95.3 |
| 4789 | The Next Steps | 9 | completed | 15802.5 | 15831.2 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 15831.8 | 15870.9 | 39.0 |
| 4705 | Vigilante Justice | 9 | completed | 15871.7 | 15905.5 | 33.8 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 15908.6 | 15909.2 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 15909.8 | 16086.7 | 176.9 |
| 5021 | Fire and Forget | 9 | completed | 16104.9 | 16160.7 | 55.7 |
| 4109 | Stop the Drilling | 9 | completed | 16167.1 | 16270.6 | 103.5 |
| 7022 | Herbal Remedy | 9 | completed | 16497.2 | 16645.4 | 148.2 |
| 7357 | Trials of a Matria | 9 | completed | 16659.3 | 16671.4 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 16672.0 | 16767.4 | 95.4 |
| 7024 | Sylvan Test of Courage | 9 | completed | 16768.1 | 16833.5 | 65.5 |
| 7025 | Sylvan Test of Heart | 9 | completed | 16834.2 | 16981.7 | 147.6 |
| 8759 | Crowning Ceremony | 9 | completed | 16997.2 | 17012.0 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 17013.4 | 17058.3 | 45.0 |
| 6999 | Hijunga Defenses | 9 | completed | 17059.0 | 17260.8 | 201.9 |
| 7000 | Rowsdower at Stake | 9 | completed | 17261.5 | 17378.8 | 117.4 |
| 7002 | Breaking Free | 9 | completed | 17391.8 | 17531.0 | 139.2 |
| 7055 | Wayfarer's Passage | 9 | completed | 17574.8 | 17617.1 | 42.3 |
| 7003 | Swapping Troubles | 9 | completed | 17673.3 | 17748.8 | 75.5 |
| 7004 | Biting Back | 9 | completed | 17750.3 | 17930.7 | 180.5 |
| 7005 | Risky Riches | 9 | completed | 17955.9 | 18074.7 | 118.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 18075.9 | 18083.8 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 18084.5 | 18097.9 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 18098.6 | 18152.8 | 54.2 |
| 6969 | Making Contact | 10 | completed | 18153.4 | 18208.1 | 54.7 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 18208.8 | 18322.6 | 113.8 |
| 6970 | Follow the Data | 10 | completed | 18323.3 | 18431.7 | 108.4 |
| 6971 | A Taste of Augmentation | 10 | completed | 18432.4 | 18583.7 | 151.3 |
| 6972 | Caretaker Showdown | 10 | completed | 18584.4 | 18741.4 | 157.0 |
| 6973 | Careful Pickings | 10 | completed | 18744.3 | 18820.5 | 76.2 |
| 6975 | GOOPed! | 10 | accepted | 18835.9 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 19932.6 | 19933.2 | 0.6 |
| 8813 | In Memory | 10 | completed | 19952.3 | 19964.9 | 12.6 |
| 5034 | The Lurking Terror | 10 | completed | 19966.1 | 20029.5 | 63.4 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 20032.2 | 20097.0 | 64.7 |
| 4785 | Emergency Extraction | 10 | completed | 20097.6 | 20326.4 | 228.7 |
| 4023 | Gallow's Departed | 9 | completed | 20329.4 | 20345.0 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 20355.8 | 20475.5 | 119.7 |
| 3927 | The War On Slush | 10 | completed | 20525.3 | 20659.4 | 134.1 |
| 3925 | Slushed Away | 10 | completed | 20660.0 | 20999.3 | 339.2 |
| 8857 | Crushing the Crowes | 10 | completed | 21000.1 | 21000.7 | 0.6 |
| 4711 | Prohibition | 10 | completed | 21012.5 | 21121.8 | 109.3 |
| 4718 | Rummage for Clues | 10 | completed | 21134.4 | 21227.4 | 93.1 |
| 4294 | A Call to Arm | 11 | completed | 21271.8 | 21385.9 | 114.2 |
| 3939 | Alpha Strike | 11 | completed | 21386.6 | 21553.3 | 166.7 |
| 3930 | The Final Showdown | 11 | completed | 21559.7 | 21731.7 | 172.0 |
| 5425 | Gallow's Savior | 11 | completed | 21732.4 | 21768.0 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 21777.7 | 21840.8 | 63.1 |
| 5407 | Tracking the Trapper | 11 | completed | 21841.5 | 21938.8 | 97.3 |
| 3918 | Too Many Girrok! | 11 | completed | 21943.9 | 22105.5 | 161.6 |
| 4771 | Automated Demolition | 11 | completed | 22134.0 | 22278.4 | 144.4 |
| 5408 | A Grim Inquisition | 11 | completed | 22328.9 | 22562.9 | 234.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 22563.8 | 22620.7 | 56.9 |
| 4741 | Breakout | 11 | completed | 22621.4 | 22734.7 | 113.4 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 22754.4 | 22913.3 | 158.9 |
| 4743 | Fiery Vengeance | 11 | completed | 22934.3 | 23061.6 | 127.3 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 23097.5 | 23231.6 | 134.1 |
| 7617 | Rockridge Rascals | 11 | completed | 23232.9 | 23316.6 | 83.7 |
| 7618 | Small But Effective | 11 | completed | 23317.2 | 23322.0 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 23322.7 | 23381.5 | 58.9 |
| 8842 | Invading Arachnids | 11 | completed | 23382.8 | 23527.1 | 144.3 |
| 8853 | Silk Prison | 11 | completed | 23527.8 | 23619.2 | 91.4 |
| 8816 | Unwinding Webs | 11 | completed | 23643.7 | 23731.1 | 87.4 |
| 7051 | Covert Communications | 11 | completed | 23761.9 | 23762.6 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 23763.3 | 23814.8 | 51.4 |
| 6982 | Reprogramming Interrogation | 11 | completed | 23815.5 | 23820.8 | 5.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 23821.5 | 24085.8 | 264.3 |
| 6984 | Divert Attention | 11 | completed | 24086.6 | 24284.2 | 197.7 |
| 6985 | Going Out with a Blast | 11 | completed | 24285.1 | 24450.1 | 165.1 |
| 6986 | Shoot for the Stars | 11 | completed | 24450.9 | 24544.8 | 93.9 |
| 6987 | Invasive Intelligence | 11 | completed | 24545.9 | 24734.6 | 188.7 |
| 6990 | Research and Development | 11 | completed | 24737.8 | 25038.2 | 300.5 |
| 6989 | Listen Like Shadows | 11 | completed | 25055.2 | 25213.2 | 158.0 |
| 8825 | Popping Spiders | 11 | completed | 25214.4 | 25230.8 | 16.4 |
| 6961 | A Meeting of Minds | 12 | completed | 25242.6 | 25280.4 | 37.9 |
| 6995 | Primal Extraction | 12 | accepted | 25281.2 |  |  |
| 6953 | Trespasser | 12 | completed | 25281.9 | 25306.5 | 24.6 |
| 6957 | Further Analysis | 12 | completed | 25307.2 | 25652.2 | 345.0 |
| 6955 | Seeking the Source | 12 | completed | 25706.0 | 25855.0 | 149.0 |
| 6956 | The Lifeblood Pool | 12 | completed | 25855.7 | 25915.8 | 60.1 |
| 6964 | Spilling Lifeblood | 12 | completed | 25916.5 | 26055.3 | 138.8 |
| 6959 | Horizon | 12 | completed | 26100.2 | 26160.5 | 60.4 |
| 6960 | Revealing the Source | 12 | completed | 26161.4 | 26165.5 | 4.1 |
| 6952 | Primal Blades | 12 | completed | 26166.2 | 26920.8 | 754.6 |
| 6978 | Auger Enhancements | 12 | completed | 26921.6 | 27058.0 | 136.4 |
| 6909 | Botched Negotiations | 12 | completed | 27058.8 | 27204.6 | 145.9 |
| 6979 | Godwood Ascension | 12 | completed | 27205.5 | 27323.4 | 117.9 |
| 6966 | Sapwork | 12 | completed | 27324.7 | 27515.9 | 191.1 |
| 6954 | Alchemy Hunt | 12 | completed | 27516.6 | 28004.4 | 487.8 |
| 7028 | Surf's Way Up | 12 | completed | 28007.4 | 28127.4 | 120.0 |
| 7027 | Data Mining | 12 | completed | 28128.2 | 28134.9 | 6.7 |
| 6962 | A Caring Nurturer | 12 | completed | 28154.4 | 28192.0 | 37.7 |
| 6963 | Indigenous Mapping | 12 | completed | 28192.9 | 28216.8 | 23.9 |
| 9073 | Protective Weaves | 12 | completed | 28260.3 | 28572.2 | 311.9 |
| 4830 | Dangerous Science | 12 | completed | 28749.1 | 28781.7 | 32.6 |
| 4978 | Coming in Hot! | 12 | achieved | 28782.4 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | kill [12526]; objective text: "Destroy the $(creature=12526)"; progress 0/1 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| turn_in_refused | 1 | 3781 Captives of the Dominion | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (188 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| turn_in_refused | 1 | 6671 A Fiery Escape | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 3/10 after 3 attempts (190 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 10
- activations: 453
- amps_taken: 11
- attackers_cleared: 151
- bags_equipped: 1
- bags_full: 80
- cast_refused_0xA6: 3
- cast_refused_0xA7: 58
- cast_refused_0xD: 1
- cast_refused_0xF: 206
- casts: 5864
- client_packets_received: 382943
- combat_log_entries: 19917
- creatures_avoided: 11
- csi_answered: 33
- deaths: 59
- equipped_upgrades: 27
- events_finished: 1
- events_joined: 1
- fight_notes: 25
- fight_seconds: 6751
- fight_secs_died: 206
- fight_secs_killed: 6545
- fights_died: 25
- fights_killed: 458
- fights_unfinished: 25
- group_quests_skipped: 10
- heals_cast: 11
- holdouts_ended: 9
- holocrypt_wakes: 42
- item_uses: 11
- items_discarded: 305
- items_sold: 68
- junk_deleted: 248
- kills: 458
- loot_granted: 981
- loot_offered: 1015
- metres_straight: 140585.705909414
- metres_walked: 139060.0568323114
- objective_attempts: 373
- path_missions_tried: 3
- position_resyncs: 16
- quest_abilities_granted: 17
- quest_abilities_removed: 13
- quest_ability_casts: 131
- quests_completed: 190
- repairs: 4
- repairs_refused: 3
- rest_heals: 16
- retreats: 5
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 44, 'Instance': 1, 'MoveCheck': 6, 'Quest': 1, 'Repair': 3, 'Terrain': 1, 'ZoneChange': 26, 'ZoneMap': 2}
- spell_cast_notes: 73
- spells_started: 24489
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 16
- taxi_no_no_node_near_target: 298
- taxi_no_no_unlocked_nodes: 104
- taxi_no_no_vendor_in_reach: 351
- taxi_notes: 80
- taxi_s: 580
- teleports: 86
- time_combat_s: 7629
- time_dialog_s: 275
- time_housekeeping_s: 76
- time_loot_s: 384
- time_overhead_s: 1433
- time_pump_s: 28415
- time_recover_s: 2486
- time_side_s: 55
- time_stuck_s: 1626
- time_travel_s: 14971
- time_using_s: 1497
- training_room_entries: 2
- travel_calls: 779
- turn_in_room_made: 0
- units_credited: 396
- units_missed: 66
- vacuums: 455
- xp_kill: 32833
- xp_kill_events: 508
- xp_other: 2392
- xp_quest: 60595
- xp_rest_bonus: 0
- zone_changes: 380
