# Day one: medic (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `cfbf50ec` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 5108.2 s (budget 14400 s) |
| Quests | 197 completed of 207 attempted |
| Deaths | 6 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.3 |
| 4 | 385.9 |
| 5 | 572.1 |
| 6 | 674.4 |
| 7 | 1347.8 |
| 8 | 1590.1 |
| 9 | 1963.9 |
| 10 | 2581.1 |
| 11 | 2853.1 |
| 12 | 3318.5 |
| 13 | 3917.2 |
| 14 | 4524.2 |
| 15 | 5107.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.1 | 128.1 | 121.0 |
| 3667 | The Tower | 3 | completed | 128.8 | 130.8 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 131.4 | 201.3 | 69.9 |
| 8961 | Wreckage Refuge | 3 | completed | 202.2 | 202.7 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 203.6 | 204.1 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 205.0 | 205.6 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 206.4 | 207.0 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 207.6 | 385.9 | 178.4 |
| 3741 | Scattered Supplies | 4 | completed | 386.7 | 395.3 | 8.6 |
| 3886 | Fiery Distraction | 4 | completed | 395.8 | 402.1 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 402.7 | 453.5 | 50.8 |
| 4526 | Spatial Anomaly | 4 | completed | 454.2 | 456.2 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 457.0 | 462.0 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 462.9 | 463.4 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 464.5 | 465.0 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 465.7 | 593.8 | 128.1 |
| 3963 | More Important Than Revenge | 5 | completed | 594.4 | 597.0 | 2.6 |
| 3781 | Captives of the Dominion | 5 | completed | 597.8 | 602.2 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 603.0 | 603.6 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 604.6 | 605.6 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 606.2 | 654.9 | 48.7 |
| 9153 | A Widow's Closure | 4 | completed | 656.2 | 656.7 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 657.9 | 667.6 | 9.7 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 668.1 | 668.8 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 669.4 | 674.4 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 675.0 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 1179.8 | 1187.7 | 7.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1188.4 | 1193.4 | 5.0 |
| 6680 | Nature's Nightlight | 6 | completed | 1196.1 | 1200.5 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1201.5 | 1207.2 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1208.0 | 1389.5 | 181.4 |
| 6679 | Flower Brigade | 6 | completed | 1211.6 | 1312.4 | 100.8 |
| 6674 | Catch and Release | 6 | completed | 1313.4 | 1333.5 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1334.1 | 1340.8 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 1341.4 | 1347.8 | 6.4 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1348.5 | 1375.8 | 27.3 |
| 6672 | Greenbough Guardian | 6 | completed | 1376.4 | 1381.9 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1382.5 | 1388.3 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 1390.7 | 1398.1 | 7.5 |
| 10072 | Support Training: Healing | 6 | accepted | 1399.3 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 1408.2 | 1436.8 | 28.6 |
| 6678 | Dear to My Heart | 6 | completed | 1437.8 | 1439.6 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1440.8 | 1445.5 | 4.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1446.1 | 1446.7 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1447.3 | 1464.5 | 17.2 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1465.1 | 1478.3 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1479.2 | 1480.1 | 0.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1480.8 | 1485.6 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1486.8 | 1487.9 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1488.6 | 1489.6 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1490.2 | 1495.3 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1495.9 | 1518.5 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1519.1 | 1550.1 | 31.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1550.9 | 1557.9 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 1558.5 | 1590.1 | 31.7 |
| 4946 | Dragged Off.... | 7 | completed | 1590.8 | 1596.9 | 6.1 |
| 3792 | Trapped | 7 | completed | 1598.1 | 1618.9 | 20.8 |
| 4951 | Weapons of War | 7 | completed | 1620.1 | 2351.2 | 731.0 |
| 6619 | The Watcher's Way | 7 | completed | 1624.0 | 1627.6 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1628.2 | 1640.7 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 1641.3 | 1714.1 | 72.8 |
| 6621 | Tools of the Trade | 7 | completed | 1714.7 | 1721.6 | 6.9 |
| 6625 | Flush the Ambush | 7 | completed | 1722.5 | 1761.9 | 39.4 |
| 6624 | Composing a Toxoid | 7 | completed | 1762.6 | 1843.3 | 80.8 |
| 6623 | Stitched Together | 7 | completed | 1844.7 | 1856.0 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 1857.7 | 1872.6 | 14.9 |
| 6629 | Watcher's Warning | 7 | completed | 1873.2 | 1932.9 | 59.7 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1933.8 | 1934.4 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 1935.6 | 1950.4 | 14.8 |
| 6797 | Tampered Signals | 8 | completed | 1951.0 | 1955.5 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 1956.1 | 1963.9 | 7.7 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 1964.9 | 2042.0 | 77.1 |
| 6659 | A Visit to the Doctor | 8 | completed | 2042.8 | 2044.0 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2044.6 | 2056.0 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 2056.6 | 2066.6 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2067.2 | 2076.7 | 9.5 |
| 6663 | Relic Calling | 8 | completed | 2077.3 | 2084.9 | 7.7 |
| 6668 | Science Lesson | 8 | completed | 2085.5 | 2091.2 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 2091.8 | 2114.8 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2115.7 | 2118.6 | 2.9 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2119.2 |  |  |
| 6665 | Vegging Out | 8 | completed | 2177.4 | 2198.9 | 21.5 |
| 4971 | Marooned | 8 | completed | 2200.1 | 2201.9 | 1.8 |
| 3786 | Technical Difficulties | 8 | accepted | 2219.0 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 2239.4 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 2243.6 | 2285.6 | 41.9 |
| 3782 | Dead Silence | 8 | completed | 2286.2 | 2288.2 | 2.0 |
| 4952 | DRED Reckoning | 8 | completed | 2288.8 | 2315.0 | 26.1 |
| 3785 | Unwelcome Guests | 8 | completed | 2315.6 | 2350.6 | 35.0 |
| 3765 | He's the Brains | 8 | completed | 2351.8 | 2404.9 | 53.2 |
| 3766 | They're Back! | 8 | accepted | 2405.5 |  |  |
| 4538 | Expensive Diet | 8 | completed | 2406.5 | 2476.6 | 70.1 |
| 3771 | Disturbing Data | 8 | completed | 2477.8 | 2503.0 | 25.2 |
| 4714 | Miner Savior | 9 | completed | 2523.0 | 2581.1 | 58.1 |
| 5024 | Rotten Roan | 9 | completed | 2581.9 | 2586.9 | 5.0 |
| 3912 | Roan Killers | 9 | completed | 2587.5 | 2666.6 | 79.0 |
| 4764 | A Noble Deed | 9 | completed | 2667.2 | 2669.0 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 2669.6 | 2670.2 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 2670.8 | 2671.6 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 2672.2 | 2675.9 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 2676.5 | 2677.4 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 2678.0 | 2683.1 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 2683.7 | 2690.6 | 6.9 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 2691.4 | 2692.0 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 2692.6 | 2736.1 | 43.5 |
| 5021 | Fire and Forget | 9 | completed | 2736.7 | 2741.3 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 2742.5 | 2747.3 | 4.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 2748.5 | 2800.7 | 52.2 |
| 6998 | Gargantuan Tale | 9 | completed | 2801.3 | 2804.5 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 2805.1 | 2853.1 | 48.0 |
| 7000 | Rowsdower at Stake | 9 | completed | 2853.9 | 2859.9 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 2860.5 | 2870.9 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 2871.9 | 2874.1 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 2875.2 | 2884.0 | 8.8 |
| 7004 | Biting Back | 9 | completed | 2884.6 | 2927.0 | 42.4 |
| 7005 | Risky Riches | 9 | completed | 2927.9 | 2939.6 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 2940.8 | 2942.9 | 2.0 |
| 7022 | Herbal Remedy | 9 | completed | 2943.5 | 3000.4 | 56.9 |
| 7357 | Trials of a Matria | 9 | completed | 3001.0 | 3002.4 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3003.0 | 3016.2 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3016.8 | 3025.8 | 8.9 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3026.4 | 3096.3 | 69.9 |
| 8759 | Crowning Ceremony | 9 | completed | 3097.0 | 3098.7 | 1.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 3099.3 | 3099.9 | 0.6 |
| 7590 | Meet the Explorers Union | 10 | completed | 3100.8 | 3101.6 | 0.8 |
| 6968 | Gather the Crew | 10 | completed | 3102.2 | 3115.2 | 13.0 |
| 6969 | Making Contact | 10 | completed | 3115.9 | 3125.8 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 3126.5 | 3178.2 | 51.7 |
| 6970 | Follow the Data | 10 | completed | 3178.8 | 3191.4 | 12.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 3192.0 | 3200.5 | 8.5 |
| 6972 | Caretaker Showdown | 10 | completed | 3201.1 | 3208.8 | 7.7 |
| 8813 | In Memory | 10 | completed | 3210.1 | 3215.7 | 5.6 |
| 6975 | GOOPed! | 10 | completed | 3216.9 | 3299.7 | 82.8 |
| 6973 | Careful Pickings | 10 | completed | 3301.0 | 3308.2 | 7.2 |
| 5034 | The Lurking Terror | 10 | completed | 3309.4 | 3318.5 | 9.1 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 3319.3 | 3322.3 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 3322.9 | 3385.5 | 62.5 |
| 4023 | Gallow's Departed | 9 | completed | 3386.1 | 3387.6 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 3388.3 | 3395.9 | 7.6 |
| 9798 | [Dungeon] Academic Excellence | 10 | accepted | 3396.5 |  |  |
| 3915 | A Freebot Puzzle | 10 | completed | 3522.7 | 3530.6 | 7.9 |
| 4711 | Prohibition | 10 | completed | 3531.3 | 3537.1 | 5.8 |
| 3927 | The War On Slush | 10 | completed | 3537.8 | 3546.7 | 8.9 |
| 3925 | Slushed Away | 10 | completed | 3547.3 | 3630.7 | 83.4 |
| 8857 | Crushing the Crowes | 10 | completed | 3631.4 | 3631.9 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 3632.8 | 3642.3 | 9.5 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 3643.3 | 3686.2 | 42.9 |
| 4294 | A Call to Arm | 11 | completed | 3686.9 | 3689.8 | 2.9 |
| 3939 | Alpha Strike | 11 | completed | 3690.4 | 3713.6 | 23.2 |
| 3930 | The Final Showdown | 11 | completed | 3714.2 | 3731.8 | 17.5 |
| 5425 | Gallow's Savior | 11 | completed | 3732.4 | 3733.3 | 0.9 |
| 4727 | Seeking Forster | 11 | completed | 3734.0 | 3737.2 | 3.2 |
| 5407 | Tracking the Trapper | 11 | completed | 3737.9 | 3741.2 | 3.3 |
| 3918 | Too Many Girrok! | 11 | completed | 3742.0 | 3792.5 | 50.4 |
| 4771 | Automated Demolition | 11 | completed | 3793.2 | 3795.2 | 1.9 |
| 5408 | A Grim Inquisition | 11 | completed | 3796.3 | 3853.4 | 57.1 |
| 4737 | Freedom at Any Cost | 11 | completed | 3854.1 | 3859.6 | 5.5 |
| 4741 | Breakout | 11 | completed | 3860.2 | 3872.0 | 11.8 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 3872.8 | 3918.1 | 45.3 |
| 4743 | Fiery Vengeance | 11 | accepted | 3918.9 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 3920.4 | 3991.1 | 70.7 |
| 7617 | Rockridge Rascals | 11 | completed | 3992.3 | 4002.7 | 10.4 |
| 7618 | Small But Effective | 11 | completed | 4003.4 | 4006.6 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 4007.2 | 4014.3 | 7.1 |
| 8842 | Invading Arachnids | 11 | completed | 4015.6 | 4061.9 | 46.3 |
| 8853 | Silk Prison | 11 | completed | 4062.5 | 4070.6 | 8.1 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | completed | 4071.4 | 4110.6 | 39.2 |
| 8816 | Unwinding Webs | 11 | completed | 4111.5 | 4116.6 | 5.1 |
| 7051 | Covert Communications | 11 | completed | 4117.4 | 4118.0 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 4118.6 | 4123.9 | 5.3 |
| 6982 | Reprogramming Interrogation | 11 | completed | 4124.5 | 4126.5 | 2.0 |
| 6983 | Sum Zero Aggressor | 11 | completed | 4128.0 | 4210.5 | 82.6 |
| 6984 | Divert Attention | 11 | completed | 4211.2 | 4217.5 | 6.3 |
| 6985 | Going Out with a Blast | 11 | completed | 4218.2 | 4225.0 | 6.8 |
| 6986 | Shoot for the Stars | 11 | completed | 4225.7 | 4228.5 | 2.8 |
| 6987 | Invasive Intelligence | 11 | completed | 4229.2 | 4285.8 | 56.7 |
| 6990 | Research and Development | 11 | completed | 4286.5 | 4338.5 | 52.0 |
| 6989 | Listen Like Shadows | 11 | completed | 4339.4 | 4347.0 | 7.6 |
| 8825 | Popping Spiders | 11 | completed | 4348.1 | 4355.3 | 7.2 |
| 6961 | A Meeting of Minds | 12 | completed | 4356.0 | 4357.7 | 1.7 |
| 6995 | Primal Extraction | 12 | accepted | 4358.3 |  |  |
| 6953 | Trespasser | 12 | completed | 4359.0 | 4360.8 | 1.7 |
| 6957 | Further Analysis | 12 | completed | 4361.4 | 4460.9 | 99.5 |
| 6955 | Seeking the Source | 12 | completed | 4461.9 | 4466.5 | 4.7 |
| 6956 | The Lifeblood Pool | 12 | completed | 4467.2 | 4469.3 | 2.1 |
| 6964 | Spilling Lifeblood | 12 | completed | 4470.0 | 4516.9 | 46.9 |
| 6959 | Horizon | 12 | completed | 4518.0 | 4524.2 | 6.1 |
| 6960 | Revealing the Source | 12 | completed | 4525.0 | 4527.2 | 2.3 |
| 6952 | Primal Blades | 12 | completed | 4527.9 | 4656.1 | 128.2 |
| 6978 | Auger Enhancements | 12 | accepted | 4656.8 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 4680.8 | 4687.5 | 6.7 |
| 6963 | Indigenous Mapping | 12 | completed | 4688.2 | 4692.6 | 4.4 |
| 7028 | Surf's Way Up | 12 | completed | 4693.6 | 4699.0 | 5.5 |
| 7027 | Data Mining | 12 | completed | 4699.7 | 4715.4 | 15.7 |
| 6909 | Botched Negotiations | 12 | completed | 4707.1 | 4714.8 | 7.7 |
| 6966 | Sapwork | 12 | completed | 4716.1 | 4723.3 | 7.2 |
| 6954 | Alchemy Hunt | 12 | completed | 4723.9 | 4818.5 | 94.5 |
| 4830 | Dangerous Science | 12 | completed | 4819.8 | 4820.7 | 1.0 |
| 4978 | Coming in Hot! | 12 | completed | 4821.4 | 4823.5 | 2.0 |
| 4856 | The Best Offense | 12 | completed | 4824.2 | 4923.9 | 99.7 |
| 4842 | Power Surge | 12 | completed | 4924.5 | 4928.5 | 4.0 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 4929.2 | 4933.8 | 4.6 |
| 5465 | Shields Up | 12 | completed | 4934.5 | 4945.1 | 10.6 |
| 4989 | Clear a Path to Belle | 12 | completed | 4945.8 | 4987.3 | 41.5 |
| 5469 | Scientific Sampling | 12 | completed | 4987.9 | 5090.9 | 103.0 |
| 4826 | Power Struggle  | 12 | completed | 5091.6 | 5092.5 | 0.9 |
| 4984 | Death from Above | 12 | completed | 5093.3 | 5107.8 | 14.6 |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (164 s last) |  |
| no_heal | 3 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692, 25530] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (1 s last) |  |
| quest_item_missing | 11 |  |  | the quest's item 12635 is not in the bags, so the unit 20795 cannot be used |  |
| quest_item_missing | 22 |  |  | the quest's item 12635 is not in the bags, so the unit 20794 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12635 is not in the bags, so the unit 13636 cannot be used |  |
| quest_item_missing | 27 |  |  | the quest's item 12635 is not in the bags, so the unit 20797 cannot be used |  |
| quest_item_missing | 1 |  |  | the quest's item 12635 is not in the bags, so the unit 61548 cannot be used |  |
| quest_item_missing | 4 |  |  | the quest's item 12635 is not in the bags, so the unit 20798 cannot be used |  |
| quest_item_missing | 7 |  |  | the quest's item 12635 is not in the bags, so the unit 20796 cannot be used |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 3786 Technical Difficulties | the objective didn't advance in three tries | activate [16680]; objective text: "Destroy $(creature=16680)"; progress 3/4 after 3 attempts (4 s last) |  |
| quest_item_missing | 29 |  |  | the quest's item 6938 is not in the bags, so the unit 20795 cannot be used |  |
| quest_item_missing | 41 |  |  | the quest's item 6938 is not in the bags, so the unit 20794 cannot be used |  |
| quest_item_missing | 5 |  |  | the quest's item 6938 is not in the bags, so the unit 20798 cannot be used |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (1 s last) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 9798 [Dungeon] Academic Excellence | the objective didn't advance in three tries | kill [67944]; objective text: "Complete the Protogames Academy"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 4 |  |  | the quest's item 12452 is not in the bags, so the unit 17581 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17397 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17399 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17398 cannot be used |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6978 Auger Enhancements | the objective didn't advance in three tries | activate [52860]; objective text: "Upgrade the $m(creature=52860)"; progress 3/4 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 3
- action_set_updates: 10
- activations: 471
- amps_taken: 12
- bags_full: 277
- cast_refused_0x33: 445
- cast_refused_0xD: 501
- cast_refused_0xF: 10
- casts: 3068
- client_packets_received: 255646
- combat_log_entries: 10742
- creatures_avoided: 1
- csi_answered: 37
- deaths: 6
- equipped_upgrades: 5
- fight_notes: 2
- fight_seconds: 2328
- fight_secs_died: 33
- fight_secs_killed: 2295
- fights_died: 2
- fights_killed: 369
- fights_unfinished: 2
- heals_cast: 98
- holocrypt_wakes: 4
- junk_deleted: 9
- kills: 369
- loot_granted: 658
- loot_offered: 668
- objective_attempts: 394
- quest_abilities_granted: 19
- quest_abilities_removed: 15
- quest_ability_casts: 37
- quests_completed: 197
- repairs: 2
- rest_heals: 105
- retreats: 6
- server_warnings_by_tag: {'Ability': 3, 'Challenge': 17, 'Terrain': 1}
- spells_started: 15054
- teleports: 96
- time_combat_s: 2524
- time_dialog_s: 142
- time_housekeeping_s: 6
- time_loot_s: 364
- time_overhead_s: 238
- time_pump_s: 4939
- time_recover_s: 689
- time_stuck_s: 648
- time_travel_s: 394
- time_using_s: 752
- training_room_entries: 1
- vacuums: 299
- xp_kill: 27119
- xp_kill_events: 404
- xp_other: 2130
- xp_quest: 71056
- xp_rest_bonus: 0
- zone_changes: 373
