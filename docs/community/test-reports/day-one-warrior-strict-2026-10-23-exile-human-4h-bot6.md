# Day one: warrior (Exile), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14460.3 s (budget 14400 s) |
| Quests | 189 completed of 210 attempted |
| Deaths | 22 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.9 |
| 4 | 541.0 |
| 5 | 977.8 |
| 6 | 1492.3 |
| 7 | 1812.1 |
| 8 | 2191.9 |
| 9 | 2713.2 |
| 10 | 3495.1 |
| 11 | 3973.5 |
| 12 | 5047.5 |
| 13 | 8671.6 |
| 14 | 11620.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.9 | 189.9 | 181.0 |
| 3667 | The Tower | 3 | completed | 190.4 | 192.4 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 193.0 | 298.7 | 105.7 |
| 8961 | Wreckage Refuge | 3 | completed | 299.5 | 300.1 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 300.9 | 301.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 302.4 | 302.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 303.8 | 304.3 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 304.9 | 541.0 | 236.1 |
| 3741 | Scattered Supplies | 4 | completed | 541.7 | 562.3 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 563.0 | 577.3 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 578.0 | 700.1 | 122.1 |
| 4526 | Spatial Anomaly | 4 | completed | 701.0 | 767.4 | 66.4 |
| 3673 | Contact with Thayd | 4 | completed | 768.2 | 777.7 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 778.9 | 779.4 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 780.4 | 781.0 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 781.5 | 782.1 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 782.8 | 978.8 | 196.0 |
| 3963 | More Important Than Revenge | 5 | completed | 979.4 | 1282.4 | 303.1 |
| 8962 | A Banner Day | 5 | completed | 982.0 | 982.6 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 983.3 | 1011.2 | 27.9 |
| 3670 | Calm Before the Storm | 5 | completed | 1031.2 | 1051.2 | 20.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1284.9 | 1378.9 | 94.0 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1379.4 | 1491.0 | 111.6 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1492.9 | 1493.5 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1494.1 | 1505.1 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1505.7 | 1509.8 | 4.1 |
| 4544 | Sweep and Clear | 6 | completed | 1510.5 | 1530.4 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1531.1 | 1536.3 | 5.2 |
| 10037 | Support Training: Tanking | 6 | accepted | 1536.9 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1576.0 | 1580.4 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1581.4 | 1587.1 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1587.9 | 2205.8 | 617.8 |
| 6679 | Flower Brigade | 6 | completed | 1591.5 | 1713.1 | 121.6 |
| 6674 | Catch and Release | 6 | completed | 1714.3 | 1736.9 | 22.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1738.5 | 1755.2 | 16.7 |
| 6671 | A Fiery Escape | 6 | completed | 1755.8 | 1765.9 | 10.1 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1767.3 | 1813.2 | 45.9 |
| 6672 | Greenbough Guardian | 6 | accepted | 1813.8 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1826.7 | 1829.5 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 1830.5 | 1853.3 | 22.7 |
| 10071 | Support Training: Tanking | 6 | completed | 1853.9 | 1874.3 | 20.5 |
| 4949 | Tree Hugger | 6 | completed | 1875.5 | 1887.6 | 12.1 |
| 8953 | The Algoroc Accord | 6 | completed | 1888.2 | 1888.8 | 0.6 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1889.5 | 1894.2 | 4.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1894.9 | 1908.1 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1909.0 | 1909.8 | 0.8 |
| 4948 | Release the Hounds  | 6 | completed | 1910.8 | 1921.4 | 10.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 1923.4 | 1924.6 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1925.3 | 1926.3 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1926.9 | 1938.1 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1938.8 | 1961.4 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 1962.0 | 2015.0 | 53.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2015.8 | 2030.8 | 15.0 |
| 4536 | Yeti Extermination | 7 | completed | 2031.7 | 2052.1 | 20.3 |
| 4946 | Dragged Off.... | 7 | completed | 2052.8 | 2067.0 | 14.1 |
| 3792 | Trapped | 7 | completed | 2068.2 | 2116.8 | 48.6 |
| 4951 | Weapons of War | 7 | completed | 2118.8 | 2187.1 | 68.3 |
| 6619 | The Watcher's Way | 7 | completed | 2188.3 | 2191.9 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2192.5 | 2205.0 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2206.4 | 2296.2 | 89.8 |
| 6621 | Tools of the Trade | 7 | completed | 2297.9 | 2312.9 | 14.9 |
| 6625 | Flush the Ambush | 7 | completed | 2313.8 | 2361.0 | 47.2 |
| 6624 | Composing a Toxoid | 7 | completed | 2361.6 | 2482.1 | 120.5 |
| 6623 | Stitched Together | 7 | completed | 2483.5 | 2494.9 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2498.1 | 2533.2 | 35.1 |
| 6629 | Watcher's Warning | 7 | completed | 2533.8 | 2617.8 | 84.1 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2618.9 | 2619.5 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2620.8 | 2649.0 | 28.2 |
| 6797 | Tampered Signals | 8 | completed | 2650.4 | 2663.0 | 12.6 |
| 6622 | Preyfinder's Demise | 8 | completed | 2663.6 | 2677.6 | 14.1 |
| 6659 | A Visit to the Doctor | 8 | completed | 2679.4 | 2680.6 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2681.2 | 2692.3 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2692.9 | 2703.0 | 10.1 |
| 6662 | Grave Robbery | 8 | completed | 2703.6 | 2713.1 | 9.4 |
| 6663 | Relic Calling | 8 | completed | 2714.0 | 2736.6 | 22.6 |
| 6668 | Science Lesson | 8 | completed | 2737.4 | 2743.0 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 2743.7 | 2766.8 | 23.2 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2767.7 | 2770.6 | 2.9 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2771.2 |  |  |
| 6665 | Vegging Out | 8 | completed | 2884.2 | 2926.5 | 42.2 |
| 4971 | Marooned | 8 | completed | 2927.8 | 2932.7 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 2949.6 | 2964.2 | 14.6 |
| 4952 | DRED Reckoning | 8 | completed | 2964.8 | 2990.0 | 25.1 |
| 3785 | Unwelcome Guests | 8 | completed | 2990.6 | 3046.1 | 55.6 |
| 3765 | He's the Brains | 8 | completed | 3046.8 | 3111.7 | 64.9 |
| 3766 | They're Back! | 8 | accepted | 3112.5 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 3113.4 | 3148.3 | 34.9 |
| 4538 | Expensive Diet | 8 | completed | 3149.2 | 3242.8 | 93.5 |
| 3782 | Dead Silence | 8 | completed | 3243.8 | 3246.6 | 2.9 |
| 3771 | Disturbing Data | 8 | completed | 3247.7 | 3262.1 | 14.3 |
| 4714 | Miner Savior | 9 | completed | 3263.1 | 3327.6 | 64.6 |
| 5024 | Rotten Roan | 9 | completed | 3328.5 | 3339.5 | 11.0 |
| 3912 | Roan Killers | 9 | completed | 3340.1 | 3495.1 | 155.0 |
| 4764 | A Noble Deed | 9 | completed | 3495.9 | 3499.7 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3500.4 | 3501.0 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3501.6 | 3502.4 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3503.0 | 3506.8 | 3.8 |
| 4789 | The Next Steps | 9 | completed | 3507.5 | 3508.5 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3509.1 | 3521.0 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 3521.8 | 3569.7 | 47.9 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3571.3 | 3571.9 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3572.5 | 3656.1 | 83.6 |
| 5021 | Fire and Forget | 9 | completed | 3657.6 | 3668.1 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 3670.8 | 3684.6 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 3686.0 | 3793.6 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 3795.2 | 3796.5 | 1.4 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3797.1 | 3810.4 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3811.0 | 3836.9 | 25.8 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3837.5 | 3856.0 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 3857.5 | 3859.1 | 1.5 |
| 6998 | Gargantuan Tale | 9 | completed | 3860.3 | 3863.4 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 3864.0 | 3966.1 | 102.0 |
| 7000 | Rowsdower at Stake | 9 | completed | 3966.7 | 3972.7 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 3974.3 | 3984.7 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 3985.7 | 4017.2 | 31.5 |
| 7003 | Swapping Troubles | 9 | completed | 4018.3 | 4038.2 | 19.9 |
| 7004 | Biting Back | 9 | completed | 4039.8 | 4118.3 | 78.5 |
| 7005 | Risky Riches | 9 | completed | 4120.1 | 4147.9 | 27.8 |
| 7006 | On to Sylvan Glade | 9 | completed | 4149.1 | 4151.2 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 4151.8 | 4152.5 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4153.1 | 4172.2 | 19.1 |
| 6969 | Making Contact | 10 | completed | 4172.9 | 4186.4 | 13.5 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4187.0 | 4238.1 | 51.1 |
| 6970 | Follow the Data | 10 | completed | 4238.8 | 4256.1 | 17.3 |
| 6971 | A Taste of Augmentation | 10 | completed | 4256.7 | 4281.4 | 24.6 |
| 6972 | Caretaker Showdown | 10 | completed | 4282.0 | 4325.5 | 43.5 |
| 6973 | Careful Pickings | 10 | completed | 4326.5 | 4338.6 | 12.1 |
| 6975 | GOOPed! | 10 | accepted | 4339.4 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4460.9 | 4461.5 | 0.6 |
| 8813 | In Memory | 10 | completed | 4463.8 | 4475.5 | 11.7 |
| 5034 | The Lurking Terror | 10 | completed | 4476.7 | 4511.3 | 34.6 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4511.9 | 4515.1 | 3.2 |
| 4785 | Emergency Extraction | 10 | completed | 4515.8 | 4715.9 | 200.1 |
| 4023 | Gallow's Departed | 9 | completed | 4735.6 | 4775.2 | 39.6 |
| 4723 | Thieving Skeech | 10 | completed | 4794.9 | 4879.4 | 84.5 |
| 3915 | A Freebot Puzzle | 10 | accepted | 4900.1 |  |  |
| 3927 | The War On Slush | 10 | completed | 5029.7 | 5047.5 | 17.8 |
| 3925 | Slushed Away | 10 | completed | 5048.3 | 5743.4 | 695.1 |
| 8857 | Crushing the Crowes | 10 | completed | 5763.4 | 5783.1 | 19.7 |
| 4711 | Prohibition | 10 | completed | 5803.2 | 5855.5 | 52.3 |
| 4718 | Rummage for Clues | 10 | accepted | 5875.8 |  |  |
| 4294 | A Call to Arm | 11 | completed | 6004.3 | 6009.6 | 5.2 |
| 3939 | Alpha Strike | 11 | completed | 6010.4 | 6045.5 | 35.1 |
| 3930 | The Final Showdown | 11 | completed | 6047.6 | 6091.6 | 44.0 |
| 5425 | Gallow's Savior | 11 | completed | 6111.5 | 6131.7 | 20.2 |
| 4727 | Seeking Forster | 11 | completed | 6151.6 | 6214.3 | 62.8 |
| 5407 | Tracking the Trapper | 11 | completed | 6234.2 | 6295.1 | 60.9 |
| 3918 | Too Many Girrok! | 11 | completed | 6315.1 | 6656.6 | 341.5 |
| 4771 | Automated Demolition | 11 | completed | 6657.5 | 6678.1 | 20.6 |
| 5408 | A Grim Inquisition | 11 | completed | 6679.5 | 7274.0 | 594.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 7294.0 | 7373.5 | 79.5 |
| 4741 | Breakout | 11 | completed | 7374.3 | 7386.8 | 12.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 7387.7 | 7795.3 | 407.6 |
| 4743 | Fiery Vengeance | 11 | accepted | 7815.3 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 7880.1 | 7926.3 | 46.2 |
| 7617 | Rockridge Rascals | 11 | completed | 7927.7 | 7941.6 | 13.9 |
| 7618 | Small But Effective | 11 | completed | 7942.5 | 7946.0 | 3.5 |
| 7627 | Cat Burglary | 11 | completed | 7946.8 | 7964.3 | 17.5 |
| 8842 | Invading Arachnids | 11 | completed | 7965.8 | 8603.7 | 637.9 |
| 8853 | Silk Prison | 11 | completed | 8624.3 | 8670.8 | 46.5 |
| 8816 | Unwinding Webs | 11 | completed | 8691.8 | 8817.3 | 125.6 |
| 7051 | Covert Communications | 11 | completed | 8837.3 | 8857.1 | 19.8 |
| 6981 | Ghost Intel | 11 | completed | 8876.9 | 8939.8 | 62.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 8959.6 | 9000.0 | 40.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 9019.8 | 9682.0 | 662.2 |
| 6984 | Divert Attention | 11 | completed | 9682.8 | 9695.6 | 12.8 |
| 6985 | Going Out with a Blast | 11 | completed | 9696.5 | 9706.9 | 10.4 |
| 6986 | Shoot for the Stars | 11 | achieved | 9707.7 |  |  |
| 6987 | Invasive Intelligence | 11 | achieved | 9711.6 |  |  |
| 6990 | Research and Development | 11 | achieved | 9731.7 |  |  |
| 6989 | Listen Like Shadows | 11 | completed | 9861.7 | 9884.7 | 23.0 |
| 8825 | Popping Spiders | 11 | completed | 9885.9 | 9892.7 | 6.8 |
| 6995 | Primal Extraction | 12 | accepted | 9893.9 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 9894.7 | 9901.0 | 6.3 |
| 6962 | A Caring Nurturer | 12 | completed | 9902.0 | 9924.1 | 22.1 |
| 6963 | Indigenous Mapping | 12 | completed | 9924.9 | 9929.9 | 5.0 |
| 4830 | Dangerous Science | 12 | completed | 9931.3 | 9932.5 | 1.1 |
| 4978 | Coming in Hot! | 12 | completed | 9933.3 | 9935.7 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 9936.5 | 10321.2 | 384.8 |
| 4842 | Power Surge | 12 | completed | 10341.1 | 10385.0 | 43.9 |
| 4983 | Stone Compatriot Rescue | 12 | achieved | 10385.8 |  |  |
| 5465 | Shields Up | 12 | achieved | 10391.8 |  |  |
| 4826 | Power Struggle  | 12 | completed | 10458.0 | 10478.1 | 20.1 |
| 4984 | Death from Above | 12 | completed | 10498.1 | 10570.2 | 72.1 |
| 4982 | Following Orders | 12 | accepted | 10590.7 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 10668.6 | 10951.2 | 282.6 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 10952.1 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 10959.6 | 10961.4 | 1.8 |
| 7064 | Desperate Times | 13 | completed | 10962.4 | 10981.2 | 18.8 |
| 6897 | Decontamination | 13 | achieved | 10981.9 |  |  |
| 6905 | Vital Recovery | 13 | completed | 11009.6 | 11053.2 | 43.6 |
| 6903 | Sparks | 13 | completed | 11054.1 | 11140.5 | 86.5 |
| 6904 | Tinder | 13 | accepted | 11141.2 |  |  |
| 9137 | Eldan Prismatic Lens | 13 | completed | 11155.3 | 11160.1 | 4.7 |
| 9136 | Loftite Crystal Skull | 13 | completed | 11161.3 | 11166.1 | 4.7 |
| 5101 | A Sticky Situation | 14 | completed | 11167.3 | 11264.5 | 97.2 |
| 5187 | Ammunition Reloaded! | 14 | completed | 11265.2 | 11620.7 | 355.5 |
| 5182 | Dominion Crash Data | 14 | completed | 11640.9 | 12334.7 | 693.8 |
| 4876 | Migrant Mootation | 14 | completed | 12335.8 | 12711.5 | 375.8 |
| 4760 | The Medical Station | 14 | completed | 12713.2 | 12725.4 | 12.1 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 12726.6 | 12746.3 | 19.8 |
| 4814 | Keeping the Lights On | 14 | completed | 12786.4 | 13186.9 | 400.6 |
| 5014 | The Focus of Air | 14 | completed | 13207.2 | 13257.9 | 50.7 |
| 5183 | Out on a Whim | 14 | completed | 13277.8 | 13333.1 | 55.3 |
| 4944 | Unlikely Heroes | 14 | accepted | 13353.3 |  |  |
| 9083 | Chromatic Magnificence | 14 | accepted | 13473.6 |  |  |
| 5181 | Exile Express | 14 | completed | 13553.3 | 13656.6 | 103.3 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 13676.4 | 13961.7 | 285.2 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 13981.6 | 14228.4 | 246.9 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | accepted | 14248.3 |  |  |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| objective_stuck | 1 | 10037 Support Training: Tanking | the objective didn't advance in three tries | activate [70968]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6672 Greenbough Guardian | the objective didn't advance in three tries | activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 3915 A Freebot Puzzle | the objective didn't advance in three tries | {:spell, 25306, []}; objective text: "Rebuild Helix"; progress 0/1 after 3 attempts (2 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 4718 Rummage for Clues | the objective didn't advance in three tries | {:mixed, [17269], []}; objective text: "Search for $(vitem=415) in $m(creature=17269)"; progress 1/4 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 6986 Shoot for the Stars | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6987 Invasive Intelligence | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6990 Research and Development | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 4983 Stone Compatriot Rescue | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5465 Shields Up | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 2 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6897 Decontamination | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| spell_not_known | 3 | 6904  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 39992 (base 24217): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6904 Tinder | the objective didn't advance in three tries | {:spell, 39992, [33157, 33367, 32843, 32497, 32844, 32502, 32850, 32500, 32814, 32845, 33018, 32722, 33359, 61458, 33059, 33233, 33234, 41734, 41752, 41732, 33573, 33572, 33571, 45825, 33741, 33742, 33743]}; objective text: "Torch Ravenous Mordesh with an Inferno Reaper"; progress 0/10 after 3 attem | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| quest_item_missing | 3 | 4944  |  | the quest's item 12573 is not in the bags |  |
| objective_stuck | 1 | 4944 Unlikely Heroes | the objective didn't advance in three tries | {:use_item, 12573, [19197, 19199, 19201]}; objective text: "Use the Roll Call Sheet to muster recruits"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 7
- action_set_in_combat: 236
- action_set_updates: 7
- activations: 439
- amps_taken: 10
- bags_equipped: 1
- bags_full: 460
- cast_refused_0x33: 113
- cast_refused_0x4: 3
- cast_refused_0xD: 31
- cast_refused_0xF: 169
- casts: 5776
- client_packets_received: 262383
- combat_log_entries: 8162
- creatures_avoided: 2
- csi_answered: 39
- deaths: 22
- equipped_upgrades: 20
- events_not_started: 1
- fight_notes: 13
- fight_seconds: 3167
- fight_secs_died: 98
- fight_secs_futile: 40
- fight_secs_goal: 12
- fight_secs_killed: 3017
- fights_died: 9
- fights_futile: 4
- fights_goal: 2
- fights_killed: 272
- fights_unfinished: 15
- group_quests_skipped: 10
- holdouts_ended: 3
- holocrypt_wakes: 14
- item_uses: 15
- items_discarded: 144
- items_sold: 52
- junk_deleted: 107
- kills: 272
- loot_granted: 622
- loot_offered: 640
- objective_attempts: 401
- path_missions_completed: 2
- path_missions_tried: 3
- quest_abilities_granted: 84
- quest_abilities_removed: 13
- quest_ability_casts: 48
- quests_completed: 189
- repairs: 3
- retreats: 10
- server_warnings_by_tag: {'Ability': 243, 'Challenge': 11, 'Inventory': 1, 'Quest': 1, 'Terrain': 3}
- spells_started: 13469
- teleports: 95
- time_combat_s: 3308
- time_dialog_s: 143
- time_housekeeping_s: 82
- time_loot_s: 232
- time_overhead_s: 1170
- time_pump_s: 14238
- time_recover_s: 7429
- time_side_s: 76
- time_stuck_s: 106
- time_travel_s: 393
- time_using_s: 1627
- training_room_entries: 2
- turn_in_room_made: 9
- vacuums: 282
- xp_kill: 21293
- xp_kill_events: 330
- xp_other: 1546
- xp_quest: 63848
- xp_rest_bonus: 0
- zone_changes: 396
