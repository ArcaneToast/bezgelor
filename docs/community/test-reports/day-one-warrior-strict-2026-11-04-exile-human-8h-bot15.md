# Day one: warrior (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 24038.0 s (budget 28800 s) |
| Quests | 200 completed of 203 attempted |
| Deaths | 11 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.2 |
| 4 | 481.9 |
| 5 | 1534.7 |
| 6 | 2452.2 |
| 7 | 3848.5 |
| 8 | 5372.8 |
| 9 | 7754.6 |
| 10 | 9874.9 |
| 11 | 12764.3 |
| 12 | 15354.2 |
| 13 | 18059.5 |
| 14 | 20757.5 |
| 15 | 24037.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 21.3 | 209.7 | 188.4 |
| 3667 | The Tower | 3 | completed | 210.3 | 217.4 | 7.1 |
| 3486 | Empowered Tower | 3 | completed | 218.0 | 363.4 | 145.4 |
| 8961 | Wreckage Refuge | 3 | completed | 380.0 | 380.5 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 397.3 | 397.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 432.2 | 432.8 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 478.7 | 479.2 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 480.1 | 480.6 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 481.3 | 481.9 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 482.9 | 483.4 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 530.8 | 531.4 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | achieved | 532.0 |  |  |
| 3712 | Final Farewell | 4 | completed | 843.1 | 862.7 | 19.6 |
| 9153 | A Widow's Closure | 4 | completed | 863.2 | 863.8 | 0.6 |
| 4526 | Spatial Anomaly | 4 | completed | 883.6 | 992.3 | 108.8 |
| 3741 | Scattered Supplies | 4 | completed | 997.2 | 1108.5 | 111.4 |
| 3886 | Fiery Distraction | 4 | completed | 1109.3 | 1283.4 | 174.1 |
| 3797 | Securing the Area | 4 | completed | 1284.1 | 1464.7 | 180.6 |
| 3673 | Contact with Thayd | 4 | completed | 1482.2 | 1534.4 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1561.3 | 1561.8 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1587.7 | 1633.4 | 45.7 |
| 3487 | Shellshock! | 5 | completed | 1633.9 | 1991.3 | 357.4 |
| 3963 | More Important Than Revenge | 5 | completed | 1991.8 | 2674.9 | 683.0 |
| 8962 | A Banner Day | 5 | completed | 2029.5 | 2030.1 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 2049.5 | 2104.5 | 55.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 2681.6 | 2903.5 | 221.8 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2926.4 | 3206.8 | 280.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3216.8 | 3231.3 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 3232.0 | 3288.5 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 3289.1 | 3315.8 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3320.9 | 3359.4 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3367.0 | 3371.9 | 4.9 |
| 6680 | Nature's Nightlight | 6 | completed | 3374.9 | 3477.7 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 3522.3 | 3554.5 | 32.2 |
| 8860 | The Protectors of Celestion | 6 | completed | 3572.5 | 4661.3 | 1088.9 |
| 6679 | Flower Brigade | 6 | completed | 3668.1 | 3860.6 | 192.5 |
| 6674 | Catch and Release | 6 | completed | 3907.8 | 3981.5 | 73.7 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 3995.9 | 4063.4 | 67.5 |
| 6671 | A Fiery Escape | 6 | completed | 4068.0 | 4177.6 | 109.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 4178.2 | 4301.2 | 123.0 |
| 6672 | Greenbough Guardian | 6 | completed | 4301.8 | 4459.7 | 157.9 |
| 6673 | Firefighting | 6 | completed | 4460.3 | 4649.2 | 188.9 |
| 6805 | Journey to Woodhaven | 6 | completed | 4662.6 | 4813.5 | 150.9 |
| 10071 | Support Training: Tanking | 6 | completed | 4814.7 | 4961.1 | 146.4 |
| 6677 | Restoring the Balance | 6 | completed | 4966.2 | 5124.4 | 158.2 |
| 6678 | Dear to My Heart | 6 | completed | 5165.2 | 5184.0 | 18.8 |
| 4949 | Tree Hugger | 6 | completed | 5185.2 | 5219.6 | 34.4 |
| 8953 | The Algoroc Accord | 6 | completed | 5225.5 | 5234.5 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5242.3 | 5300.0 | 57.7 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5315.8 | 5343.3 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 5358.1 | 5372.8 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 5415.0 | 5478.1 | 63.1 |
| 9452 | Venture into Algoroc! | 6 | completed | 5651.1 | 5771.4 | 120.4 |
| 4519 | Protostar SOS | 7 | completed | 5789.1 | 5847.4 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 5848.1 | 5901.8 | 53.7 |
| 4528 | Bots Can't Swim | 7 | completed | 5902.5 | 5984.5 | 82.0 |
| 4527 | Irradiated Creatures | 7 | completed | 5985.1 | 6077.9 | 92.8 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6081.6 | 6215.0 | 133.3 |
| 4536 | Yeti Extermination | 7 | completed | 6215.8 | 6329.3 | 113.4 |
| 4946 | Dragged Off.... | 7 | completed | 6338.2 | 6420.8 | 82.6 |
| 3792 | Trapped | 7 | completed | 6422.2 | 6481.2 | 59.1 |
| 4951 | Weapons of War | 7 | completed | 6487.2 | 6564.1 | 76.9 |
| 6619 | The Watcher's Way | 7 | completed | 6565.4 | 6654.6 | 89.2 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6655.3 | 6745.0 | 89.7 |
| 6620 | Predators and Prey | 7 | completed | 6745.7 | 7065.5 | 319.8 |
| 6621 | Tools of the Trade | 7 | completed | 7070.2 | 7128.4 | 58.2 |
| 6625 | Flush the Ambush | 7 | completed | 7150.7 | 7322.3 | 171.6 |
| 6624 | Composing a Toxoid | 7 | completed | 7322.9 | 7450.4 | 127.5 |
| 6623 | Stitched Together | 7 | completed | 7453.5 | 7495.9 | 42.4 |
| 6628 | A Heralded Horn | 7 | completed | 7557.4 | 7754.6 | 197.2 |
| 6629 | Watcher's Warning | 7 | completed | 7755.5 | 8023.2 | 267.7 |
| 9025 | An Explorer's Delicacy | 7 | completed | 8052.6 | 8053.2 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 8055.3 | 8106.8 | 51.4 |
| 6797 | Tampered Signals | 8 | completed | 8111.1 | 8145.2 | 34.1 |
| 6622 | Preyfinder's Demise | 8 | completed | 8145.9 | 8165.0 | 19.1 |
| 6659 | A Visit to the Doctor | 8 | completed | 8191.4 | 8192.6 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 8193.3 | 8207.8 | 14.5 |
| 6661 | Moodie Necropsy | 8 | completed | 8208.5 | 8304.0 | 95.6 |
| 6662 | Grave Robbery | 8 | completed | 8304.7 | 8475.1 | 170.4 |
| 6663 | Relic Calling | 8 | completed | 8476.1 | 8603.7 | 127.6 |
| 6668 | Science Lesson | 8 | completed | 8610.6 | 8621.4 | 10.9 |
| 6666 | Bad Vibes | 8 | completed | 8624.1 | 8774.8 | 150.7 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8789.1 | 8864.5 | 75.4 |
| 6667 | Moodoo Voodoo | 8 | completed | 8865.2 | 9232.7 | 367.4 |
| 6665 | Vegging Out | 8 | completed | 9244.3 | 9369.3 | 125.0 |
| 6627 | Back to Woodhaven | 8 | completed | 9432.7 | 9433.6 | 0.9 |
| 4971 | Marooned | 8 | completed | 9434.9 | 9448.0 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 9496.5 | 9497.1 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 9552.5 | 9685.0 | 132.5 |
| 4952 | DRED Reckoning | 8 | completed | 9685.7 | 9775.7 | 90.0 |
| 3785 | Unwelcome Guests | 8 | completed | 9776.3 | 9874.9 | 98.6 |
| 3765 | He's the Brains | 8 | completed | 9875.7 | 10067.4 | 191.7 |
| 3766 | They're Back! | 8 | completed | 10068.3 | 10131.9 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 10132.6 | 10201.7 | 69.1 |
| 3769 | Up, Up, and Away | 8 | completed | 10222.4 | 10277.2 | 54.8 |
| 4538 | Expensive Diet | 8 | completed | 10306.2 | 10566.5 | 260.4 |
| 3770 | Finish Him! | 8 | completed | 10606.1 | 10744.3 | 138.1 |
| 3771 | Disturbing Data | 8 | completed | 10751.4 | 10872.2 | 120.9 |
| 4714 | Miner Savior | 9 | completed | 10901.7 | 10987.8 | 86.1 |
| 5024 | Rotten Roan | 9 | completed | 11004.4 | 11063.3 | 58.9 |
| 3912 | Roan Killers | 9 | completed | 11064.0 | 16601.7 | 5537.7 |
| 4109 | Stop the Drilling | 9 | completed | 12084.2 | 12224.0 | 139.9 |
| 4703 | Gallow's Strife | 9 | completed | 12263.6 | 12264.7 | 1.2 |
| 4764 | A Noble Deed | 9 | completed | 12265.4 | 12271.7 | 6.3 |
| 4780 | Sizing Up the Situation | 9 | completed | 12272.4 | 12278.6 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 12279.3 | 12283.6 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 12284.3 | 12401.2 | 116.9 |
| 4789 | The Next Steps | 9 | completed | 12402.0 | 12430.7 | 28.7 |
| 4786 | An Explosive Disruption | 9 | completed | 12431.4 | 12470.7 | 39.3 |
| 4705 | Vigilante Justice | 9 | completed | 12471.4 | 12562.8 | 91.4 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 12566.0 | 12566.6 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 12567.3 | 12764.3 | 197.0 |
| 5021 | Fire and Forget | 9 | completed | 12779.0 | 12831.7 | 52.7 |
| 7022 | Herbal Remedy | 9 | completed | 13030.4 | 13179.0 | 148.7 |
| 7357 | Trials of a Matria | 9 | completed | 13193.0 | 13205.1 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 13205.8 | 13301.8 | 96.0 |
| 7024 | Sylvan Test of Courage | 9 | completed | 13302.4 | 13370.7 | 68.2 |
| 7025 | Sylvan Test of Heart | 9 | completed | 13371.5 | 13634.0 | 262.5 |
| 8759 | Crowning Ceremony | 9 | completed | 13648.6 | 13663.4 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 13664.8 | 13710.0 | 45.3 |
| 6999 | Hijunga Defenses | 9 | completed | 13710.8 | 14005.0 | 294.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 14005.7 | 14123.4 | 117.6 |
| 7002 | Breaking Free | 9 | completed | 14136.6 | 14273.1 | 136.5 |
| 7055 | Wayfarer's Passage | 9 | completed | 14316.9 | 14358.4 | 41.5 |
| 7003 | Swapping Troubles | 9 | completed | 14414.7 | 14490.4 | 75.6 |
| 7004 | Biting Back | 9 | completed | 14491.9 | 14722.8 | 230.9 |
| 7005 | Risky Riches | 9 | completed | 14748.0 | 14863.3 | 115.3 |
| 7006 | On to Sylvan Glade | 9 | completed | 14864.6 | 14872.5 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 14873.2 | 14886.6 | 13.5 |
| 6968 | Gather the Crew | 10 | completed | 14887.4 | 14941.8 | 54.5 |
| 6969 | Making Contact | 10 | completed | 14942.5 | 14997.4 | 54.9 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 14998.2 | 15116.9 | 118.7 |
| 6970 | Follow the Data | 10 | completed | 15117.6 | 15226.3 | 108.7 |
| 6971 | A Taste of Augmentation | 10 | completed | 15226.9 | 15354.2 | 127.3 |
| 6972 | Caretaker Showdown | 10 | completed | 15355.0 | 15526.7 | 171.6 |
| 6973 | Careful Pickings | 10 | completed | 15529.5 | 15668.9 | 139.4 |
| 6975 | GOOPed! | 10 | completed | 15684.4 | 15951.5 | 267.1 |
| 8813 | In Memory | 10 | completed | 16008.0 | 16020.8 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 16062.6 | 16063.2 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 16082.1 | 16140.9 | 58.8 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 16143.6 | 16208.4 | 64.9 |
| 4785 | Emergency Extraction | 10 | completed | 16209.2 | 16466.1 | 257.0 |
| 4023 | Gallow's Departed | 9 | completed | 16469.2 | 16484.9 | 15.7 |
| 4723 | Thieving Skeech | 10 | completed | 16495.7 | 16604.3 | 108.7 |
| 3927 | The War On Slush | 10 | completed | 16654.6 | 16749.7 | 95.1 |
| 3925 | Slushed Away | 10 | completed | 16750.4 | 17014.0 | 263.7 |
| 8857 | Crushing the Crowes | 10 | completed | 17014.9 | 17015.4 | 0.6 |
| 4711 | Prohibition | 10 | completed | 17027.3 | 17104.9 | 77.6 |
| 4718 | Rummage for Clues | 10 | completed | 17117.5 | 17187.5 | 70.1 |
| 4294 | A Call to Arm | 11 | completed | 17232.0 | 17337.8 | 105.8 |
| 3939 | Alpha Strike | 11 | completed | 17338.5 | 17496.9 | 158.4 |
| 3930 | The Final Showdown | 11 | completed | 17503.1 | 17655.5 | 152.4 |
| 5425 | Gallow's Savior | 11 | completed | 17656.3 | 17691.9 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 17701.7 | 17762.5 | 60.8 |
| 5407 | Tracking the Trapper | 11 | completed | 17763.2 | 17860.5 | 97.4 |
| 3918 | Too Many Girrok! | 11 | completed | 17865.7 | 18105.2 | 239.5 |
| 4771 | Automated Demolition | 11 | completed | 18133.8 | 18225.8 | 92.0 |
| 5408 | A Grim Inquisition | 11 | completed | 18275.6 | 18461.3 | 185.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 18462.3 | 18516.0 | 53.6 |
| 4741 | Breakout | 11 | completed | 18516.7 | 18627.3 | 110.6 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 18647.0 | 18779.1 | 132.0 |
| 4743 | Fiery Vengeance | 11 | completed | 18800.1 | 18904.0 | 103.9 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 18940.0 | 19027.1 | 87.1 |
| 7617 | Rockridge Rascals | 11 | completed | 19028.4 | 19110.8 | 82.4 |
| 7618 | Small But Effective | 11 | completed | 19111.5 | 19116.3 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 19117.0 | 19175.9 | 58.9 |
| 8842 | Invading Arachnids | 11 | completed | 19177.2 | 19285.9 | 108.7 |
| 8853 | Silk Prison | 11 | completed | 19286.6 | 19377.7 | 91.1 |
| 8816 | Unwinding Webs | 11 | completed | 19402.0 | 19489.0 | 87.0 |
| 7051 | Covert Communications | 11 | completed | 19520.5 | 19521.1 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 19521.8 | 19573.2 | 51.4 |
| 6982 | Reprogramming Interrogation | 11 | completed | 19573.9 | 19579.3 | 5.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 19580.0 | 19771.8 | 191.8 |
| 6984 | Divert Attention | 11 | completed | 19772.5 | 19952.1 | 179.6 |
| 6985 | Going Out with a Blast | 11 | completed | 19953.6 | 20110.8 | 157.2 |
| 6986 | Shoot for the Stars | 11 | completed | 20111.6 | 20201.2 | 89.6 |
| 6987 | Invasive Intelligence | 11 | completed | 20202.3 | 20382.4 | 180.0 |
| 6990 | Research and Development | 11 | completed | 20385.5 | 20600.8 | 215.3 |
| 6989 | Listen Like Shadows | 11 | completed | 20617.0 | 20757.5 | 140.5 |
| 8825 | Popping Spiders | 11 | completed | 20758.8 | 20775.2 | 16.4 |
| 6961 | A Meeting of Minds | 12 | completed | 20787.0 | 20825.0 | 37.9 |
| 6995 | Primal Extraction | 12 | accepted | 20825.7 |  |  |
| 6953 | Trespasser | 12 | completed | 20826.4 | 20851.0 | 24.6 |
| 6957 | Further Analysis | 12 | completed | 20851.8 | 21056.1 | 204.3 |
| 6955 | Seeking the Source | 12 | completed | 21109.8 | 21241.8 | 132.0 |
| 6956 | The Lifeblood Pool | 12 | completed | 21242.5 | 21302.7 | 60.1 |
| 6964 | Spilling Lifeblood | 12 | completed | 21303.4 | 21427.2 | 123.8 |
| 6959 | Horizon | 12 | completed | 21472.0 | 21532.5 | 60.5 |
| 6960 | Revealing the Source | 12 | completed | 21533.3 | 21537.4 | 4.0 |
| 6952 | Primal Blades | 12 | completed | 21538.1 | 21959.9 | 421.8 |
| 6978 | Auger Enhancements | 12 | completed | 21969.8 | 22106.2 | 136.4 |
| 6909 | Botched Negotiations | 12 | completed | 22107.0 | 22252.1 | 145.2 |
| 6979 | Godwood Ascension | 12 | completed | 22252.9 | 22356.0 | 103.2 |
| 6966 | Sapwork | 12 | completed | 22357.3 | 22535.0 | 177.7 |
| 6954 | Alchemy Hunt | 12 | completed | 22535.7 | 23044.8 | 509.1 |
| 7028 | Surf's Way Up | 12 | completed | 23047.8 | 23167.8 | 120.0 |
| 7027 | Data Mining | 12 | completed | 23168.5 | 23175.1 | 6.6 |
| 6962 | A Caring Nurturer | 12 | completed | 23194.4 | 23232.1 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 23232.9 | 23256.8 | 23.9 |
| 9073 | Protective Weaves | 12 | completed | 23300.4 | 23612.8 | 312.4 |
| 4830 | Dangerous Science | 12 | completed | 23789.7 | 23822.3 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 23823.0 | 23869.4 | 46.4 |
| 4856 | The Best Offense | 12 | achieved | 23870.2 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3668 Indigenous Intelligence | the server didn't complete the quest | no ServerQuestStateChange Completed | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3912 Roan Killers | the objective didn't advance in three tries | kill [20992]; objective text: "Kill $m(creature=20992)"; progress 3/4 after 3 attempts (189 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |

## Counters

- action_set_updates: 10
- activations: 435
- amps_taken: 12
- attackers_cleared: 152
- bags_equipped: 1
- bags_full: 75
- cast_refused_0x11: 1
- cast_refused_0x33: 275
- cast_refused_0xA6: 1
- cast_refused_0xD: 100
- cast_refused_0xF: 197
- casts: 9183
- client_packets_received: 575203
- combat_log_entries: 29648
- creatures_avoided: 1
- csi_answered: 33
- deaths: 11
- equipped_upgrades: 35
- events_finished: 1
- events_joined: 1
- fight_notes: 40
- fight_seconds: 5831
- fight_secs_died: 78
- fight_secs_futile: 751
- fight_secs_goal: 3
- fight_secs_killed: 4456
- fight_secs_timeout: 543
- fights_died: 4
- fights_futile: 48
- fights_goal: 2
- fights_killed: 441
- fights_timeout: 9
- fights_unfinished: 63
- group_quests_skipped: 10
- holdouts_ended: 3
- holocrypt_wakes: 3
- interrupts_cast: 2
- item_uses: 11
- items_discarded: 333
- items_sold: 70
- junk_deleted: 262
- kills: 441
- loot_granted: 1091
- loot_offered: 1105
- metres_straight: 133353.82023492517
- metres_walked: 133708.13641295562
- move_corrections: 1
- objective_attempts: 357
- path_missions_completed: 3
- path_missions_offered: 3
- path_missions_stuck: 0
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 373
- quest_abilities_granted: 16
- quest_abilities_removed: 16
- quest_ability_casts: 58
- quests_completed: 200
- repairs: 1
- server_warnings_by_tag: {'Challenge': 46, 'Instance': 1, 'MoveCheck': 4, 'Quest': 2, 'Terrain': 1, 'ZoneChange': 28, 'untagged': 3}
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 30
- spells_started: 37496
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 15
- taxi_no_no_node_near_target: 298
- taxi_no_no_unlocked_nodes: 72
- taxi_no_no_vendor_in_reach: 353
- taxi_notes: 80
- taxi_s: 550
- teleports: 84
- time_combat_s: 6109
- time_dialog_s: 313
- time_housekeeping_s: 82
- time_loot_s: 375
- time_overhead_s: 1066
- time_pump_s: 23631
- time_recover_s: 813
- time_side_s: 117
- time_stuck_s: 764
- time_travel_s: 13760
- time_using_s: 1403
- training_room_entries: 1
- travel_calls: 748
- turn_in_room_made: 0
- units_credited: 413
- units_missed: 5
- vacuums: 448
- xp_kill: 33289
- xp_kill_events: 566
- xp_other: 2961
- xp_quest: 63842
- xp_rest_bonus: 0
- zone_changes: 394
