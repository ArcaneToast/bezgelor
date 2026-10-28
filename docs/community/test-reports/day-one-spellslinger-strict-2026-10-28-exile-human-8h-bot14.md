# Day one: spellslinger (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 25878.9 s (budget 28800 s) |
| Quests | 198 completed of 201 attempted |
| Deaths | 31 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.3 |
| 4 | 423.0 |
| 5 | 1333.4 |
| 6 | 3406.2 |
| 7 | 5125.6 |
| 8 | 7311.3 |
| 9 | 9806.5 |
| 10 | 12154.9 |
| 11 | 13721.2 |
| 12 | 16294.5 |
| 13 | 19129.5 |
| 14 | 21993.8 |
| 15 | 25878.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 16.3 | 163.4 | 147.1 |
| 3667 | The Tower | 3 | completed | 164.1 | 171.4 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 171.9 | 304.5 | 132.5 |
| 8961 | Wreckage Refuge | 3 | completed | 321.0 | 321.6 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 338.3 | 338.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 373.3 | 373.9 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 419.8 | 420.4 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 421.2 | 421.7 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 422.4 | 423.0 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 424.0 | 424.6 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 472.0 | 472.6 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 473.1 | 773.6 | 300.5 |
| 3741 | Scattered Supplies | 4 | completed | 776.0 | 886.0 | 110.0 |
| 3886 | Fiery Distraction | 4 | completed | 886.7 | 1004.9 | 118.1 |
| 3797 | Securing the Area | 4 | completed | 1005.4 | 1147.7 | 142.3 |
| 4526 | Spatial Anomaly | 4 | completed | 1152.5 | 1261.8 | 109.3 |
| 3673 | Contact with Thayd | 4 | completed | 1281.1 | 1333.3 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1360.1 | 1360.6 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1409.9 | 1410.4 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1411.1 | 1411.7 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1447.3 | 2084.1 | 636.8 |
| 3963 | More Important Than Revenge | 5 | completed | 2103.7 | 3400.8 | 1297.1 |
| 8962 | A Banner Day | 5 | completed | 2141.4 | 2141.9 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 2161.4 | 2287.9 | 126.5 |
| 3670 | Calm Before the Storm | 5 | completed | 2352.4 | 2397.4 | 45.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 3407.0 | 3820.1 | 413.1 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 3824.0 | 4272.5 | 448.5 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 4282.0 | 4296.6 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 4297.3 | 4353.8 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 4354.4 | 4381.1 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 4386.2 | 4424.7 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4432.3 | 4437.2 | 4.9 |
| 6680 | Nature's Nightlight | 6 | completed | 4440.4 | 4543.2 | 102.9 |
| 9087 | Touring Woodhaven | 6 | completed | 4587.9 | 4613.5 | 25.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 4631.5 | 6116.4 | 1484.9 |
| 6679 | Flower Brigade | 6 | completed | 4727.2 | 5125.4 | 398.2 |
| 6674 | Catch and Release | 6 | completed | 5172.4 | 5276.3 | 103.9 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 5290.3 | 5366.3 | 76.0 |
| 6671 | A Fiery Escape | 6 | completed | 5371.0 | 5470.0 | 99.0 |
| 6670 | Reclaiming Greenbough | 6 | completed | 5481.3 | 5669.5 | 188.2 |
| 6672 | Greenbough Guardian | 6 | completed | 5670.1 | 5876.1 | 206.0 |
| 6673 | Firefighting | 6 | completed | 5876.8 | 6093.3 | 216.5 |
| 6805 | Journey to Woodhaven | 6 | completed | 6117.6 | 6268.7 | 151.1 |
| 10072 | Support Training: Healing | 6 | completed | 6269.9 | 6325.2 | 55.3 |
| 6677 | Restoring the Balance | 6 | completed | 6330.3 | 6505.5 | 175.2 |
| 6678 | Dear to My Heart | 6 | completed | 6546.2 | 6574.1 | 27.9 |
| 4949 | Tree Hugger | 6 | completed | 6575.4 | 6598.3 | 23.0 |
| 8953 | The Algoroc Accord | 6 | completed | 6604.3 | 6613.3 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 6621.1 | 6678.8 | 57.7 |
| 4523 | Local Loftite Discoveries | 6 | completed | 6694.5 | 6722.1 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 6736.9 | 6751.6 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 6793.8 | 6886.6 | 92.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 7060.6 | 7181.1 | 120.4 |
| 4519 | Protostar SOS | 7 | completed | 7198.7 | 7257.0 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 7257.6 | 7311.1 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 7311.9 | 7393.7 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 7394.3 | 7521.8 | 127.5 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 7525.5 | 7698.0 | 172.4 |
| 4536 | Yeti Extermination | 7 | completed | 7698.9 | 7824.1 | 125.2 |
| 4946 | Dragged Off.... | 7 | completed | 7833.0 | 7916.0 | 82.9 |
| 3792 | Trapped | 7 | completed | 7917.2 | 8016.8 | 99.6 |
| 4951 | Weapons of War | 7 | completed | 8041.7 | 8255.7 | 214.0 |
| 6619 | The Watcher's Way | 7 | completed | 8257.0 | 8346.2 | 89.2 |
| 6618 | Sanctuary Enshrined | 7 | completed | 8346.8 | 8436.2 | 89.4 |
| 6620 | Predators and Prey | 7 | completed | 8436.9 | 8890.1 | 453.3 |
| 6621 | Tools of the Trade | 7 | completed | 8894.8 | 9108.1 | 213.4 |
| 6625 | Flush the Ambush | 7 | completed | 9130.4 | 9347.7 | 217.4 |
| 6624 | Composing a Toxoid | 7 | completed | 9348.4 | 9523.8 | 175.4 |
| 6623 | Stitched Together | 7 | completed | 9526.8 | 9589.0 | 62.2 |
| 6628 | A Heralded Horn | 7 | completed | 9650.6 | 9806.5 | 155.9 |
| 6629 | Watcher's Warning | 7 | completed | 9807.3 | 10004.1 | 196.9 |
| 9025 | An Explorer's Delicacy | 7 | completed | 10032.6 | 10033.2 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 10034.4 | 10098.7 | 64.3 |
| 6797 | Tampered Signals | 8 | completed | 10102.9 | 10152.6 | 49.7 |
| 6622 | Preyfinder's Demise | 8 | completed | 10153.2 | 10180.6 | 27.4 |
| 6659 | A Visit to the Doctor | 8 | completed | 10207.0 | 10208.2 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 10208.8 | 10223.1 | 14.3 |
| 6661 | Moodie Necropsy | 8 | completed | 10223.7 | 10332.4 | 108.7 |
| 6662 | Grave Robbery | 8 | completed | 10333.1 | 10535.5 | 202.4 |
| 6663 | Relic Calling | 8 | completed | 10536.4 | 10664.5 | 128.0 |
| 6668 | Science Lesson | 8 | completed | 10671.3 | 10681.9 | 10.6 |
| 6666 | Bad Vibes | 8 | completed | 10684.6 | 10833.4 | 148.8 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 10847.6 | 10913.8 | 66.2 |
| 6667 | Moodoo Voodoo | 8 | completed | 10914.4 | 11251.0 | 336.6 |
| 6627 | Back to Woodhaven | 8 | completed | 11307.7 | 11308.3 | 0.6 |
| 4971 | Marooned | 8 | completed | 11309.6 | 11322.7 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 11371.1 | 11371.7 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 11427.0 | 11583.3 | 156.3 |
| 4952 | DRED Reckoning | 8 | completed | 11584.0 | 11682.5 | 98.6 |
| 3785 | Unwelcome Guests | 8 | completed | 11683.2 | 11821.0 | 137.9 |
| 3765 | He's the Brains | 8 | completed | 11821.7 | 12021.0 | 199.4 |
| 3766 | They're Back! | 8 | completed | 12021.8 | 12085.4 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 12086.0 | 12154.9 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 12175.8 | 12228.5 | 52.7 |
| 4538 | Expensive Diet | 8 | completed | 12257.4 | 12412.0 | 154.6 |
| 3770 | Finish Him! | 8 | completed | 12451.9 | 12547.9 | 95.9 |
| 3771 | Disturbing Data | 8 | completed | 12554.9 | 12687.1 | 132.3 |
| 4714 | Miner Savior | 9 | completed | 12716.8 | 12813.0 | 96.3 |
| 5024 | Rotten Roan | 9 | completed | 12829.5 | 12888.2 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 12888.8 | 13199.6 | 310.8 |
| 4764 | A Noble Deed | 9 | completed | 13206.7 | 13212.8 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 13213.5 | 13219.7 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 13220.4 | 13224.7 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 13225.3 | 13320.9 | 95.6 |
| 4789 | The Next Steps | 9 | completed | 13321.7 | 13350.3 | 28.7 |
| 4786 | An Explosive Disruption | 9 | completed | 13351.0 | 13390.1 | 39.1 |
| 4705 | Vigilante Justice | 9 | completed | 13390.9 | 13423.9 | 33.0 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 13427.0 | 13427.6 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 13428.2 | 13629.0 | 200.7 |
| 5021 | Fire and Forget | 9 | completed | 13647.2 | 13716.0 | 68.8 |
| 4109 | Stop the Drilling | 9 | completed | 13722.7 | 13824.1 | 101.4 |
| 7022 | Herbal Remedy | 9 | completed | 14050.7 | 14198.9 | 148.2 |
| 7357 | Trials of a Matria | 9 | completed | 14212.9 | 14224.9 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 14225.6 | 14321.1 | 95.5 |
| 7024 | Sylvan Test of Courage | 9 | completed | 14321.7 | 14384.2 | 62.5 |
| 7025 | Sylvan Test of Heart | 9 | completed | 14384.9 | 14531.3 | 146.4 |
| 8759 | Crowning Ceremony | 9 | completed | 14546.2 | 14561.2 | 15.0 |
| 6998 | Gargantuan Tale | 9 | completed | 14562.8 | 14608.4 | 45.6 |
| 6999 | Hijunga Defenses | 9 | completed | 14609.2 | 14886.4 | 277.1 |
| 7000 | Rowsdower at Stake | 9 | completed | 14887.1 | 15004.8 | 117.7 |
| 7002 | Breaking Free | 9 | completed | 15017.8 | 15156.9 | 139.0 |
| 7055 | Wayfarer's Passage | 9 | completed | 15200.7 | 15242.1 | 41.4 |
| 7003 | Swapping Troubles | 9 | completed | 15298.4 | 15374.5 | 76.1 |
| 7004 | Biting Back | 9 | completed | 15376.2 | 15558.2 | 182.0 |
| 7005 | Risky Riches | 9 | completed | 15583.4 | 15701.9 | 118.5 |
| 7006 | On to Sylvan Glade | 9 | completed | 15703.2 | 15711.1 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 15711.8 | 15725.4 | 13.6 |
| 6968 | Gather the Crew | 10 | completed | 15726.0 | 15781.1 | 55.0 |
| 6969 | Making Contact | 10 | completed | 15781.7 | 15836.5 | 54.7 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 15837.2 | 16029.9 | 192.7 |
| 6970 | Follow the Data | 10 | completed | 16030.5 | 16139.1 | 108.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 16139.7 | 16294.5 | 154.7 |
| 6972 | Caretaker Showdown | 10 | completed | 16295.3 | 16448.8 | 153.5 |
| 6973 | Careful Pickings | 10 | completed | 16451.7 | 16527.4 | 75.7 |
| 6975 | GOOPed! | 10 | completed | 16542.9 | 16809.2 | 266.3 |
| 8813 | In Memory | 10 | completed | 16865.9 | 16879.0 | 13.0 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 16921.0 | 16921.6 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 16940.6 | 16987.4 | 46.8 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 16990.2 | 17055.3 | 65.1 |
| 4785 | Emergency Extraction | 10 | completed | 17056.2 | 17279.3 | 223.2 |
| 4023 | Gallow's Departed | 9 | completed | 17282.4 | 17298.0 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 17308.8 | 17424.1 | 115.3 |
| 3927 | The War On Slush | 10 | completed | 17474.0 | 17622.6 | 148.6 |
| 3925 | Slushed Away | 10 | completed | 17623.4 | 17962.4 | 339.0 |
| 8857 | Crushing the Crowes | 10 | completed | 17963.3 | 17963.9 | 0.6 |
| 4711 | Prohibition | 10 | completed | 17975.9 | 18116.8 | 140.9 |
| 4718 | Rummage for Clues | 10 | completed | 18129.5 | 18262.1 | 132.6 |
| 4294 | A Call to Arm | 11 | completed | 18325.7 | 18426.4 | 100.7 |
| 3939 | Alpha Strike | 11 | completed | 18427.9 | 18588.5 | 160.6 |
| 3930 | The Final Showdown | 11 | completed | 18594.9 | 18754.1 | 159.2 |
| 5425 | Gallow's Savior | 11 | completed | 18754.9 | 18790.6 | 35.7 |
| 4727 | Seeking Forster | 11 | completed | 18800.4 | 18863.8 | 63.4 |
| 5407 | Tracking the Trapper | 11 | completed | 18864.6 | 18962.0 | 97.4 |
| 3918 | Too Many Girrok! | 11 | completed | 18967.2 | 19138.6 | 171.4 |
| 4771 | Automated Demolition | 11 | completed | 19167.1 | 19284.8 | 117.8 |
| 5408 | A Grim Inquisition | 11 | completed | 19334.7 | 19561.5 | 226.7 |
| 4737 | Freedom at Any Cost | 11 | completed | 19562.3 | 19617.1 | 54.8 |
| 4741 | Breakout | 11 | completed | 19617.9 | 19754.0 | 136.2 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 19773.8 | 19929.9 | 156.0 |
| 4743 | Fiery Vengeance | 11 | completed | 19951.0 | 20055.3 | 104.3 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 20091.7 | 20206.2 | 114.4 |
| 7617 | Rockridge Rascals | 11 | completed | 20207.6 | 20290.8 | 83.3 |
| 7618 | Small But Effective | 11 | completed | 20291.6 | 20296.4 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 20297.1 | 20356.1 | 59.0 |
| 8842 | Invading Arachnids | 11 | completed | 20357.5 | 20484.4 | 126.9 |
| 8853 | Silk Prison | 11 | completed | 20485.1 | 20576.3 | 91.1 |
| 8816 | Unwinding Webs | 11 | completed | 20600.7 | 20677.5 | 76.8 |
| 7051 | Covert Communications | 11 | completed | 20708.3 | 20708.9 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 20709.7 | 20761.2 | 51.5 |
| 6982 | Reprogramming Interrogation | 11 | completed | 20761.9 | 20767.2 | 5.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 20768.0 | 21026.0 | 258.0 |
| 6984 | Divert Attention | 11 | completed | 21026.7 | 21221.7 | 195.0 |
| 6985 | Going Out with a Blast | 11 | completed | 21222.5 | 21387.2 | 164.7 |
| 6986 | Shoot for the Stars | 11 | completed | 21388.7 | 21456.5 | 67.8 |
| 6987 | Invasive Intelligence | 11 | completed | 21457.7 | 21638.8 | 181.2 |
| 6990 | Research and Development | 11 | completed | 21642.6 | 21869.3 | 226.6 |
| 6989 | Listen Like Shadows | 11 | completed | 21885.5 | 22030.3 | 144.7 |
| 8825 | Popping Spiders | 11 | completed | 22031.4 | 22047.8 | 16.4 |
| 6961 | A Meeting of Minds | 12 | completed | 22059.7 | 22097.7 | 38.0 |
| 6995 | Primal Extraction | 12 | accepted | 22098.4 |  |  |
| 6953 | Trespasser | 12 | completed | 22099.1 | 22123.8 | 24.7 |
| 6957 | Further Analysis | 12 | completed | 22124.6 | 22390.7 | 266.2 |
| 6955 | Seeking the Source | 12 | completed | 22444.6 | 22592.3 | 147.7 |
| 6956 | The Lifeblood Pool | 12 | completed | 22593.2 | 22653.3 | 60.2 |
| 6964 | Spilling Lifeblood | 12 | completed | 22654.1 | 22788.0 | 133.8 |
| 6959 | Horizon | 12 | completed | 22832.8 | 22893.4 | 60.6 |
| 6960 | Revealing the Source | 12 | completed | 22894.3 | 22898.4 | 4.1 |
| 6952 | Primal Blades | 12 | completed | 22899.2 | 23715.4 | 816.2 |
| 6978 | Auger Enhancements | 12 | completed | 23716.2 | 23852.6 | 136.4 |
| 6909 | Botched Negotiations | 12 | completed | 23853.3 | 24007.5 | 154.2 |
| 6979 | Godwood Ascension | 12 | completed | 24008.2 | 24154.7 | 146.5 |
| 6966 | Sapwork | 12 | completed | 24156.0 | 24356.2 | 200.2 |
| 6954 | Alchemy Hunt | 12 | completed | 24357.0 | 24866.5 | 509.6 |
| 7028 | Surf's Way Up | 12 | completed | 24869.6 | 24989.6 | 120.0 |
| 7027 | Data Mining | 12 | achieved | 24990.4 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 25007.0 | 25044.7 | 37.7 |
| 6963 | Indigenous Mapping | 12 | completed | 25045.5 | 25069.5 | 24.0 |
| 9073 | Protective Weaves | 12 | completed | 25113.1 | 25425.5 | 312.4 |
| 4830 | Dangerous Science | 12 | completed | 25602.4 | 25635.0 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 25635.8 | 25682.2 | 46.4 |
| 4856 | The Best Offense | 12 | achieved | 25683.0 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 6665 | Vegging Out | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| accept_refused | 1 | 6665 Vegging Out | the server didn't accept the quest | no ServerQuestStateChange Accepted from Ashrynn Strongstem (30524) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 7027 Data Mining | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 27898x1/f15/q3/- 28056x1/f15/q3/- 40203x1/f15/q3/- 89426x1/f1/q3/- 16319x1/f15/q3/- 28058x1/f15/q3/- 19035x1/f15/q3/- 76408x1/f15/q3/- 19064x1/f15/q3/- 76504x1/f1/q3/- 28053x1/f15/q3/- 28041x1/f15/q |  |

## Counters

- action_set_in_combat: 5
- action_set_updates: 10
- activations: 435
- amps_taken: 11
- attackers_cleared: 153
- bags_equipped: 1
- bags_full: 397
- cast_refused_0x11: 1
- cast_refused_0xA6: 4
- cast_refused_0xD: 1
- cast_refused_0xF: 160
- casts: 5408
- client_packets_received: 590203
- combat_log_entries: 28972
- creatures_avoided: 3
- csi_answered: 33
- deaths: 31
- equipped_upgrades: 24
- events_finished: 1
- events_joined: 1
- fight_notes: 12
- fight_seconds: 6540
- fight_secs_died: 77
- fight_secs_killed: 6463
- fights_died: 12
- fights_killed: 468
- fights_unfinished: 12
- group_quests_skipped: 10
- heals_cast: 22
- holdouts_ended: 9
- holocrypt_wakes: 16
- item_uses: 11
- items_discarded: 298
- items_sold: 62
- junk_deleted: 233
- kills: 468
- loot_granted: 1049
- loot_offered: 1068
- metres_straight: 133475.05279583167
- metres_walked: 132906.6195137203
- move_corrections: 2
- objective_attempts: 356
- path_missions_tried: 3
- position_resyncs: 14
- quest_abilities_granted: 17
- quest_abilities_removed: 16
- quest_ability_casts: 58
- quests_completed: 198
- repair_not_reached: 1
- repairs: 4
- repairs_refused: 1
- rest_heals: 17
- retreats: 5
- server_warnings_by_tag: {'Ability': 5, 'Challenge': 47, 'Instance': 1, 'MoveCheck': 5, 'Quest': 6, 'Repair': 1, 'Terrain': 1, 'ZoneChange': 27, 'ZoneMap': 1, 'untagged': 3}
- spell_cast_notes: 30
- spells_started: 38173
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 15
- taxi_no_no_node_near_target: 302
- taxi_no_no_unlocked_nodes: 88
- taxi_no_no_vendor_in_reach: 367
- taxi_notes: 80
- taxi_s: 580
- teleports: 92
- time_combat_s: 6857
- time_dialog_s: 236
- time_housekeeping_s: 78
- time_loot_s: 393
- time_overhead_s: 836
- time_pump_s: 25452
- time_recover_s: 1621
- time_side_s: 71
- time_stuck_s: 227
- time_travel_s: 14355
- time_using_s: 1432
- training_room_entries: 1
- travel_calls: 782
- turn_in_room_made: 6
- units_credited: 404
- units_missed: 4
- vacuums: 464
- xp_kill: 34927
- xp_kill_events: 529
- xp_other: 3007
- xp_quest: 62813
- xp_rest_bonus: 0
- zone_changes: 390
