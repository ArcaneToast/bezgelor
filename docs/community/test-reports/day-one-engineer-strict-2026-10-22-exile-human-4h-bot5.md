# Day one: engineer (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `827d6e66` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14461.2 s (budget 14400 s) |
| Quests | 183 completed of 201 attempted |
| Deaths | 25 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.9 |
| 4 | 376.1 |
| 5 | 632.4 |
| 6 | 1103.6 |
| 7 | 1459.2 |
| 8 | 1946.6 |
| 9 | 2534.5 |
| 10 | 3670.1 |
| 11 | 4132.1 |
| 12 | 5598.6 |
| 13 | 9169.7 |
| 14 | 12745.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 9.0 | 138.2 | 129.2 |
| 3667 | The Tower | 3 | completed | 138.8 | 140.7 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 141.3 | 207.7 | 66.4 |
| 8961 | Wreckage Refuge | 3 | completed | 208.6 | 209.2 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 210.0 | 210.6 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 211.5 | 212.0 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 212.9 | 213.5 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 214.0 | 376.1 | 162.1 |
| 3741 | Scattered Supplies | 4 | completed | 376.8 | 397.4 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 398.1 | 412.4 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 413.1 | 481.7 | 68.6 |
| 4526 | Spatial Anomaly | 4 | completed | 482.6 | 484.6 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 485.4 | 494.9 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 496.0 | 496.5 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 497.5 | 498.1 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 498.8 | 654.7 | 155.9 |
| 3963 | More Important Than Revenge | 5 | completed | 655.2 | 1020.2 | 364.9 |
| 8962 | A Banner Day | 5 | completed | 657.9 | 658.5 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 659.1 | 668.0 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 669.0 | 670.0 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 1022.7 | 1023.2 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1024.5 | 1042.5 | 18.0 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1043.1 | 1043.7 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1044.3 | 1055.3 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1055.9 | 1082.9 | 27.1 |
| 4544 | Sweep and Clear | 6 | completed | 1083.7 | 1103.6 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1104.2 | 1109.6 | 5.3 |
| 10037 | Support Training: Tanking | 6 | accepted | 1110.6 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1149.7 | 1154.1 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1155.1 | 1160.8 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1161.7 | 1965.2 | 803.5 |
| 6679 | Flower Brigade | 6 | completed | 1165.2 | 1311.1 | 145.8 |
| 6674 | Catch and Release | 6 | completed | 1312.5 | 1335.1 | 22.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1336.6 | 1353.4 | 16.7 |
| 6671 | A Fiery Escape | 6 | completed | 1354.0 | 1363.4 | 9.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1364.9 | 1419.2 | 54.4 |
| 6672 | Greenbough Guardian | 6 | accepted | 1419.8 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1432.7 | 1435.5 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 1436.5 | 1459.2 | 22.7 |
| 10071 | Support Training: Tanking | 6 | completed | 1459.9 | 1482.8 | 22.9 |
| 4948 | Release the Hounds  | 6 | completed | 1484.0 | 1494.7 | 10.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1496.2 | 1496.8 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 1497.4 | 1552.0 | 54.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1552.6 | 1618.1 | 65.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1619.5 | 1632.8 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1633.7 | 1634.5 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1635.2 | 1639.9 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1641.1 | 1642.3 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1643.0 | 1644.1 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1644.7 | 1655.8 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1656.7 | 1679.2 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1679.8 | 1735.8 | 56.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1736.6 | 1751.7 | 15.1 |
| 4536 | Yeti Extermination | 7 | completed | 1752.4 | 1822.5 | 70.0 |
| 4946 | Dragged Off.... | 7 | completed | 1823.3 | 1837.5 | 14.2 |
| 3792 | Trapped | 7 | completed | 1838.7 | 1876.3 | 37.6 |
| 4951 | Weapons of War | 7 | completed | 1878.3 | 1946.6 | 68.4 |
| 6619 | The Watcher's Way | 7 | completed | 1947.8 | 1951.4 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1952.0 | 1964.6 | 12.6 |
| 6620 | Predators and Prey | 7 | completed | 1965.8 | 2077.5 | 111.7 |
| 6621 | Tools of the Trade | 7 | completed | 2079.1 | 2094.0 | 14.9 |
| 6625 | Flush the Ambush | 7 | completed | 2094.9 | 2188.6 | 93.7 |
| 6624 | Composing a Toxoid | 7 | completed | 2189.2 | 2320.5 | 131.3 |
| 6623 | Stitched Together | 7 | completed | 2321.9 | 2333.2 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2336.1 | 2370.4 | 34.3 |
| 6629 | Watcher's Warning | 7 | completed | 2371.0 | 2452.7 | 81.6 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2453.8 | 2454.3 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2455.5 | 2478.1 | 22.6 |
| 6797 | Tampered Signals | 8 | completed | 2479.5 | 2492.0 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2492.6 | 2509.3 | 16.6 |
| 6659 | A Visit to the Doctor | 8 | completed | 2511.0 | 2512.2 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2512.8 | 2523.9 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2524.5 | 2534.5 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2535.3 | 2545.1 | 9.8 |
| 6663 | Relic Calling | 8 | completed | 2546.0 | 2562.6 | 16.6 |
| 6668 | Science Lesson | 8 | completed | 2563.4 | 2569.0 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 2569.6 | 2592.7 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2593.6 | 2596.4 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2597.0 |  |  |
| 6665 | Vegging Out | 8 | completed | 2981.2 | 3025.8 | 44.6 |
| 4971 | Marooned | 8 | completed | 3027.2 | 3032.0 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 3032.8 | 3033.4 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 3034.5 | 3049.2 | 14.6 |
| 4952 | DRED Reckoning | 8 | completed | 3049.8 | 3172.6 | 122.8 |
| 3785 | Unwelcome Guests | 8 | completed | 3173.2 | 3234.2 | 61.0 |
| 3765 | He's the Brains | 8 | completed | 3234.8 | 3296.2 | 61.4 |
| 3766 | They're Back! | 8 | accepted | 3296.9 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 3297.8 | 3332.7 | 34.8 |
| 4538 | Expensive Diet | 8 | completed | 3333.6 | 3462.0 | 128.4 |
| 3782 | Dead Silence | 8 | completed | 3463.0 | 3465.8 | 2.8 |
| 3771 | Disturbing Data | 8 | completed | 3466.9 | 3481.2 | 14.2 |
| 4714 | Miner Savior | 9 | completed | 3482.1 | 3566.3 | 84.2 |
| 5024 | Rotten Roan | 9 | completed | 3567.1 | 3578.1 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 3578.7 | 3716.4 | 137.8 |
| 4764 | A Noble Deed | 9 | completed | 3717.1 | 3720.9 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3721.5 | 3722.0 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3722.7 | 3723.4 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3724.0 | 3727.8 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 3728.5 | 3729.4 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3730.1 | 3742.0 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 3742.8 | 3769.5 | 26.7 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3770.3 | 3770.9 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3771.5 | 3856.0 | 84.5 |
| 5021 | Fire and Forget | 9 | completed | 3857.5 | 3868.0 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 3870.6 | 3884.4 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 3885.8 | 3993.3 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 3994.9 | 3996.2 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3996.9 | 4010.1 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 4010.7 | 4033.2 | 22.5 |
| 7025 | Sylvan Test of Heart | 9 | completed | 4033.8 | 4052.3 | 18.6 |
| 8759 | Crowning Ceremony | 9 | completed | 4053.9 | 4055.4 | 1.5 |
| 6998 | Gargantuan Tale | 9 | completed | 4056.6 | 4059.8 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 4060.4 | 4131.3 | 71.0 |
| 7000 | Rowsdower at Stake | 9 | completed | 4132.9 | 4138.9 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 4140.4 | 4150.8 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 4152.7 | 4154.9 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 4156.0 | 4175.8 | 19.8 |
| 7004 | Biting Back | 9 | completed | 4178.2 | 4249.2 | 71.0 |
| 7005 | Risky Riches | 9 | completed | 4250.9 | 4278.6 | 27.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4279.8 | 4281.9 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 4283.3 | 4284.0 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4284.6 | 4303.6 | 19.0 |
| 6969 | Making Contact | 10 | completed | 4304.3 | 4318.3 | 14.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4318.9 | 4400.1 | 81.2 |
| 6970 | Follow the Data | 10 | completed | 4400.8 | 4418.2 | 17.4 |
| 6971 | A Taste of Augmentation | 10 | completed | 4418.8 | 4443.3 | 24.5 |
| 6972 | Caretaker Showdown | 10 | completed | 4444.0 | 4487.2 | 43.2 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4488.8 | 4489.4 | 0.6 |
| 6975 | GOOPed! | 10 | accepted | 4491.5 |  |  |
| 6973 | Careful Pickings | 10 | completed | 4586.6 | 4598.8 | 12.1 |
| 8813 | In Memory | 10 | completed | 4599.9 | 4611.5 | 11.6 |
| 5034 | The Lurking Terror | 10 | completed | 4612.7 | 4638.6 | 25.9 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4639.2 | 4642.3 | 3.1 |
| 4785 | Emergency Extraction | 10 | accepted | 4642.9 |  |  |
| 4711 | Prohibition | 10 | completed | 5547.4 | 5561.1 | 13.8 |
| 3927 | The War On Slush | 10 | completed | 5561.8 | 5598.6 | 36.8 |
| 3925 | Slushed Away | 10 | completed | 5618.4 | 6132.9 | 514.5 |
| 8857 | Crushing the Crowes | 10 | completed | 6152.9 | 6172.6 | 19.7 |
| 4718 | Rummage for Clues | 10 | completed | 6192.7 | 6248.4 | 55.7 |
| 3915 | A Freebot Puzzle | 10 | completed | 6268.7 | 6294.5 | 25.8 |
| 4723 | Thieving Skeech | 10 | completed | 6295.8 | 6310.0 | 14.2 |
| 5408 | A Grim Inquisition | 11 | completed | 6311.3 | 6750.9 | 439.5 |
| 4737 | Freedom at Any Cost | 11 | completed | 6771.0 | 6862.6 | 91.7 |
| 4741 | Breakout | 11 | completed | 6863.4 | 6875.9 | 12.4 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6876.8 | 7156.1 | 279.2 |
| 4743 | Fiery Vengeance | 11 | completed | 7176.0 | 7224.9 | 48.9 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 7245.3 | 7577.8 | 332.5 |
| 7617 | Rockridge Rascals | 11 | completed | 7598.2 | 7701.8 | 103.6 |
| 7618 | Small But Effective | 11 | completed | 7721.7 | 7763.2 | 41.6 |
| 7627 | Cat Burglary | 11 | completed | 7783.1 | 7838.6 | 55.5 |
| 8842 | Invading Arachnids | 11 | completed | 7859.0 | 8664.4 | 805.4 |
| 8853 | Silk Prison | 11 | completed | 8665.3 | 8673.7 | 8.5 |
| 8816 | Unwinding Webs | 11 | completed | 8674.8 | 8681.6 | 6.8 |
| 7051 | Covert Communications | 11 | completed | 8682.6 | 8683.3 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 8684.1 | 8690.0 | 5.9 |
| 6982 | Reprogramming Interrogation | 11 | completed | 8690.8 | 8693.1 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 8694.7 | 9169.7 | 475.0 |
| 6984 | Divert Attention | 11 | completed | 9189.5 | 9264.3 | 74.8 |
| 6985 | Going Out with a Blast | 11 | completed | 9265.2 | 9275.7 | 10.5 |
| 6986 | Shoot for the Stars | 11 | completed | 9276.5 | 9279.7 | 3.2 |
| 6987 | Invasive Intelligence | 11 | completed | 9280.8 | 9300.2 | 19.4 |
| 6990 | Research and Development | 11 | achieved | 9301.0 |  |  |
| 6989 | Listen Like Shadows | 11 | completed | 9611.0 | 9677.9 | 66.9 |
| 8825 | Popping Spiders | 11 | completed | 9679.1 | 9704.9 | 25.8 |
| 6961 | A Meeting of Minds | 12 | completed | 9724.8 | 9764.9 | 40.0 |
| 6995 | Primal Extraction | 12 | accepted | 9784.7 |  |  |
| 6953 | Trespasser | 12 | completed | 9804.6 | 9844.7 | 40.1 |
| 6957 | Further Analysis | 12 | completed | 9864.6 | 10745.5 | 880.9 |
| 6955 | Seeking the Source | 12 | completed | 10765.6 | 10833.8 | 68.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 10853.7 | 10894.1 | 40.4 |
| 6964 | Spilling Lifeblood | 12 | completed | 10914.0 | 11377.4 | 463.4 |
| 6959 | Horizon | 12 | achieved | 11397.7 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 11541.6 | 11601.7 | 60.1 |
| 6963 | Indigenous Mapping | 12 | completed | 11621.6 | 11683.6 | 62.0 |
| 7028 | Surf's Way Up | 12 | completed | 11703.7 | 11805.1 | 101.4 |
| 4983 | Stone Compatriot Rescue | 12 | achieved | 11825.6 |  |  |
| 4978 | Coming in Hot! | 12 | completed | 11869.8 | 11891.2 | 21.4 |
| 4856 | The Best Offense | 12 | completed | 11911.1 | 12419.7 | 508.6 |
| 4842 | Power Surge | 12 | completed | 12420.5 | 12425.2 | 4.7 |
| 5465 | Shields Up | 12 | achieved | 12426.1 |  |  |
| 4826 | Power Struggle  | 12 | completed | 12454.2 | 12455.3 | 1.1 |
| 4984 | Death from Above | 12 | completed | 12456.2 | 12471.3 | 15.1 |
| 4982 | Following Orders | 12 | accepted | 12472.8 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 12474.6 | 12747.0 | 272.4 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 12747.9 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 12755.7 | 12757.8 | 2.1 |
| 7064 | Desperate Times | 13 | completed | 12759.1 | 12779.1 | 20.0 |
| 6897 | Decontamination | 13 | achieved | 12780.0 |  |  |
| 6905 | Vital Recovery | 13 | completed | 12808.2 | 12852.2 | 44.0 |
| 6903 | Sparks | 13 | completed | 12853.3 | 12940.3 | 87.0 |
| 6904 | Tinder | 13 | accepted | 12941.1 |  |  |
| 9137 | Eldan Prismatic Lens | 13 | completed | 12956.1 | 12961.1 | 5.1 |
| 9136 | Loftite Crystal Skull | 13 | completed | 12962.6 | 12967.7 | 5.1 |
| 9160 | Housing of the Future | 14 | achieved | 12968.9 |  |  |
| 4944 | Unlikely Heroes | 14 | accepted | 12982.5 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 12988.5 | 13304.1 | 315.6 |
| 4876 | Migrant Mootation | 14 | completed | 13305.2 | 13658.8 | 353.6 |
| 4760 | The Medical Station | 14 | completed | 13678.7 | 13728.9 | 50.1 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 13749.1 | 13768.9 | 19.8 |
| 4814 | Keeping the Lights On | 14 | completed | 13808.9 | 14086.3 | 277.4 |
| 5187 | Ammunition Reloaded! | 14 | achieved | 14106.6 |  |  |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 10037 Support Training: Tanking | the objective didn't advance in three tries | activate [70968]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6672 Greenbough Guardian | the objective didn't advance in three tries | activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 4785 Emergency Extraction | the objective didn't advance in three tries | kill [17692, 17693, 14863]; objective text: "Kill Slateface Gronyx"; progress 600/1000 after 3 attempts (229 s last) |  |
| turn_in_refused | 1 | 6990 Research and Development | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6959 Horizon | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 4983 Stone Compatriot Rescue | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5465 Shields Up | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 2 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6897 Decontamination | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| spell_not_known | 3 | 6904  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 39992 (base 24217): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6904 Tinder | the objective didn't advance in three tries | {:spell, 39992, [33157, 33367, 32843, 32497, 32844, 32502, 32850, 32500, 32814, 32845, 33018, 32722, 33359, 61458, 33059, 33233, 33234, 41734, 41752, 41732, 33573, 33572, 33571, 45825, 33741, 33742, 33743]}; objective text: "Torch Ravenous Mordesh with an Inferno Reaper"; progress 0/10 after 3 attem | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 9160 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| quest_item_missing | 3 | 4944  |  | the quest's item 12573 is not in the bags |  |
| objective_stuck | 1 | 4944 Unlikely Heroes | the objective didn't advance in three tries | {:use_item, 12573, [19197, 19199, 19201]}; objective text: "Use the Roll Call Sheet to muster recruits"; progress 0/3 after 3 attempts (0 s last) |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_dead_retry: 8
- action_set_in_combat: 256
- action_set_updates: 6
- activations: 426
- amps_taken: 8
- bags_equipped: 1
- bags_full: 442
- cast_refused_0x33: 32
- cast_refused_0xD: 101
- cast_refused_0xF: 13
- casts: 3260
- client_packets_received: 290705
- combat_log_entries: 12409
- csi_answered: 38
- deaths: 25
- equipped_upgrades: 20
- events_not_started: 1
- fight_notes: 20
- fight_seconds: 3922
- fight_secs_died: 196
- fight_secs_futile: 50
- fight_secs_goal: 14
- fight_secs_killed: 3602
- fight_secs_timeout: 60
- fights_died: 14
- fights_futile: 5
- fights_goal: 2
- fights_killed: 352
- fights_timeout: 1
- fights_unfinished: 22
- group_quests_skipped: 10
- holdouts_ended: 3
- holocrypt_wakes: 15
- item_uses: 12
- items_discarded: 206
- items_sold: 46
- junk_deleted: 157
- kills: 352
- loot_granted: 745
- loot_offered: 758
- objective_attempts: 380
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 70
- quest_abilities_removed: 14
- quest_ability_casts: 46
- quests_completed: 183
- repairs: 4
- retreats: 11
- server_warnings_by_tag: {'Ability': 264, 'Challenge': 14, 'Quest': 1, 'Terrain': 1}
- spells_started: 14471
- teleports: 111
- time_combat_s: 4076
- time_dialog_s: 123
- time_housekeeping_s: 95
- time_loot_s: 301
- time_overhead_s: 377
- time_pump_s: 14225
- time_recover_s: 7540
- time_side_s: 46
- time_stuck_s: 1143
- time_travel_s: 393
- time_using_s: 1511
- training_room_entries: 2
- turn_in_room_made: 10
- vacuums: 352
- xp_kill: 24188
- xp_kill_events: 376
- xp_other: 2030
- xp_quest: 60808
- xp_rest_bonus: 0
- zone_changes: 386
