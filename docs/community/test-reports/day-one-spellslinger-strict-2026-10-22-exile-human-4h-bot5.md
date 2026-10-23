# Day one: spellslinger (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `827d6e66` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 12158.5 s (budget 14400 s) |
| Quests | 203 completed of 226 attempted |
| Deaths | 23 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.4 |
| 4 | 711.6 |
| 5 | 1317.4 |
| 6 | 1769.1 |
| 7 | 2558.7 |
| 8 | 3095.9 |
| 9 | 3964.1 |
| 10 | 4914.5 |
| 11 | 5376.9 |
| 12 | 6113.5 |
| 13 | 7824.1 |
| 14 | 8965.3 |
| 15 | 12158.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.3 | 232.7 | 224.4 |
| 3667 | The Tower | 3 | completed | 233.3 | 235.2 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 235.8 | 330.3 | 94.5 |
| 8961 | Wreckage Refuge | 3 | completed | 331.1 | 331.6 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 332.5 | 333.0 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 333.9 | 334.5 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 335.3 | 335.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 336.5 | 711.6 | 375.1 |
| 3741 | Scattered Supplies | 4 | completed | 712.3 | 732.9 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 733.6 | 747.9 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 748.5 | 929.8 | 181.3 |
| 4526 | Spatial Anomaly | 4 | completed | 930.6 | 932.6 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 933.5 | 943.0 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 944.1 | 944.6 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 945.6 | 946.1 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 946.9 | 1359.9 | 413.0 |
| 3963 | More Important Than Revenge | 5 | completed | 1360.5 | 1675.8 | 315.3 |
| 8962 | A Banner Day | 5 | completed | 1363.1 | 1363.7 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1364.3 | 1373.3 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 1374.3 | 1375.3 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 1678.9 | 1679.5 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1680.7 | 1704.8 | 24.1 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1705.4 | 1706.0 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1706.6 | 1717.7 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1718.2 | 1747.3 | 29.1 |
| 4544 | Sweep and Clear | 6 | completed | 1747.9 | 1767.8 | 19.9 |
| 8953 | The Algoroc Accord | 6 | completed | 1768.5 | 1769.1 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 1769.7 | 1981.1 | 211.4 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1981.7 | 2091.2 | 109.4 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2091.8 | 2105.0 | 13.2 |
| 10043 | Support Training: Healing | 6 | accepted | 2105.6 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 2115.7 | 2120.0 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 2121.0 | 2126.7 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 2127.6 | 3096.5 | 968.9 |
| 6679 | Flower Brigade | 6 | completed | 2131.1 | 2406.9 | 275.7 |
| 6674 | Catch and Release | 6 | completed | 2408.3 | 2430.9 | 22.7 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2432.8 | 2449.6 | 16.7 |
| 6671 | A Fiery Escape | 6 | completed | 2450.2 | 2460.8 | 10.7 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2461.4 | 2558.7 | 97.3 |
| 6672 | Greenbough Guardian | 6 | accepted | 2559.4 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 2572.3 | 2575.1 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 2576.1 | 2598.8 | 22.6 |
| 4948 | Release the Hounds  | 6 | completed | 2600.0 | 2610.7 | 10.7 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2612.4 | 2617.7 | 5.2 |
| 10073 | Support Training: Healing | 6 | accepted | 2618.4 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 2628.5 | 2629.7 | 1.2 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2630.3 | 2635.1 | 4.8 |
| 5317 | An Eye for the Color | 6 | completed | 2636.0 | 2636.9 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 2637.5 | 2638.5 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2639.1 | 2650.2 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2651.0 | 2673.5 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 2674.1 | 2750.6 | 76.4 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2751.4 | 2766.5 | 15.1 |
| 4536 | Yeti Extermination | 7 | completed | 2767.3 | 2839.7 | 72.5 |
| 4946 | Dragged Off.... | 7 | completed | 2859.5 | 2873.7 | 14.2 |
| 3792 | Trapped | 7 | completed | 2874.9 | 2969.5 | 94.7 |
| 4951 | Weapons of War | 7 | completed | 2971.6 | 3059.0 | 87.4 |
| 6619 | The Watcher's Way | 7 | completed | 3079.2 | 3082.8 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 3083.4 | 3095.9 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 3097.1 | 3289.6 | 192.5 |
| 6621 | Tools of the Trade | 7 | completed | 3291.2 | 3306.2 | 14.9 |
| 6625 | Flush the Ambush | 7 | completed | 3307.1 | 3405.7 | 98.6 |
| 6624 | Composing a Toxoid | 7 | completed | 3406.3 | 3614.0 | 207.7 |
| 6623 | Stitched Together | 7 | completed | 3615.4 | 3626.7 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 3629.7 | 3668.9 | 39.2 |
| 6629 | Watcher's Warning | 7 | completed | 3669.5 | 3820.7 | 151.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 3821.8 | 3822.4 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 3823.6 | 3856.3 | 32.7 |
| 6797 | Tampered Signals | 8 | completed | 3857.7 | 3870.2 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 3870.8 | 3928.5 | 57.7 |
| 6659 | A Visit to the Doctor | 8 | completed | 3930.4 | 3931.5 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 3932.1 | 3943.2 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 3943.8 | 3953.8 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 3954.4 | 3963.8 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 3964.8 | 3988.5 | 23.7 |
| 6668 | Science Lesson | 8 | completed | 3989.4 | 3995.1 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 3995.7 | 4018.7 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 4019.6 | 4022.4 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 4023.0 |  |  |
| 6665 | Vegging Out | 8 | completed | 4202.0 | 4248.2 | 46.3 |
| 4971 | Marooned | 8 | completed | 4249.6 | 4254.4 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 4271.4 | 4286.0 | 14.6 |
| 4952 | DRED Reckoning | 8 | completed | 4286.6 | 4314.4 | 27.8 |
| 3785 | Unwelcome Guests | 8 | completed | 4315.0 | 4401.3 | 86.4 |
| 3765 | He's the Brains | 8 | completed | 4401.9 | 4460.7 | 58.8 |
| 3766 | They're Back! | 8 | accepted | 4461.5 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 4462.4 | 4497.2 | 34.8 |
| 4538 | Expensive Diet | 8 | completed | 4498.1 | 4631.1 | 133.0 |
| 3782 | Dead Silence | 8 | completed | 4632.1 | 4634.9 | 2.8 |
| 3771 | Disturbing Data | 8 | completed | 4636.0 | 4650.2 | 14.3 |
| 4714 | Miner Savior | 9 | completed | 4651.2 | 4739.8 | 88.7 |
| 5024 | Rotten Roan | 9 | completed | 4740.6 | 4751.6 | 11.0 |
| 3912 | Roan Killers | 9 | completed | 4752.3 | 4914.5 | 162.2 |
| 4764 | A Noble Deed | 9 | completed | 4915.3 | 4919.4 | 4.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 4920.0 | 4920.6 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4921.2 | 4922.0 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 4922.6 | 4926.3 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 4927.1 | 4928.0 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 4928.6 | 4940.6 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 4942.0 | 4972.9 | 31.0 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 4973.8 | 4974.3 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 4974.9 | 5087.5 | 112.6 |
| 5021 | Fire and Forget | 9 | completed | 5089.0 | 5099.5 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 5102.1 | 5115.9 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 5117.3 | 5224.9 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 5226.4 | 5227.7 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 5228.3 | 5241.6 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 5242.2 | 5265.4 | 23.1 |
| 7025 | Sylvan Test of Heart | 9 | completed | 5266.0 | 5284.5 | 18.6 |
| 8759 | Crowning Ceremony | 9 | completed | 5286.0 | 5287.6 | 1.5 |
| 6998 | Gargantuan Tale | 9 | completed | 5288.8 | 5291.9 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 5292.5 | 5369.4 | 76.9 |
| 7000 | Rowsdower at Stake | 9 | completed | 5370.0 | 5376.0 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 5377.6 | 5388.0 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 5389.1 | 5391.3 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 5392.3 | 5412.2 | 19.8 |
| 7004 | Biting Back | 9 | completed | 5413.6 | 5482.7 | 69.1 |
| 7005 | Risky Riches | 9 | completed | 5484.5 | 5512.2 | 27.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 5513.4 | 5515.5 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 5516.1 | 5516.8 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 5517.4 | 5536.4 | 19.0 |
| 6969 | Making Contact | 10 | completed | 5537.1 | 5551.1 | 14.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 5551.7 | 5643.1 | 91.4 |
| 6970 | Follow the Data | 10 | completed | 5643.8 | 5661.1 | 17.4 |
| 6971 | A Taste of Augmentation | 10 | completed | 5661.7 | 5686.3 | 24.5 |
| 6972 | Caretaker Showdown | 10 | completed | 5686.9 | 5736.4 | 49.5 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5738.2 | 5738.8 | 0.6 |
| 6975 | GOOPed! | 10 | accepted | 5740.9 |  |  |
| 6973 | Careful Pickings | 10 | completed | 5851.8 | 5864.1 | 12.2 |
| 8813 | In Memory | 10 | completed | 5865.1 | 5876.8 | 11.6 |
| 5034 | The Lurking Terror | 10 | completed | 5878.0 | 5908.0 | 30.0 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 5908.6 | 5911.6 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 5912.3 | 6042.0 | 129.7 |
| 4023 | Gallow's Departed | 9 | completed | 6042.6 | 6044.1 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 6044.8 | 6058.4 | 13.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 6060.1 | 6113.5 | 53.4 |
| 4711 | Prohibition | 10 | completed | 6133.5 | 6166.7 | 33.2 |
| 3927 | The War On Slush | 10 | achieved | 6186.6 |  |  |
| 8857 | Crushing the Crowes | 10 | completed | 6295.5 | 6296.2 | 0.7 |
| 4294 | A Call to Arm | 11 | completed | 6297.5 | 6302.7 | 5.2 |
| 3939 | Alpha Strike | 11 | completed | 6303.5 | 6346.1 | 42.7 |
| 3930 | The Final Showdown | 11 | completed | 6348.1 | 6382.0 | 33.8 |
| 5425 | Gallow's Savior | 11 | completed | 6382.8 | 6383.9 | 1.1 |
| 4727 | Seeking Forster | 11 | completed | 6384.7 | 6390.5 | 5.8 |
| 5407 | Tracking the Trapper | 11 | completed | 6391.3 | 6395.0 | 3.7 |
| 3918 | Too Many Girrok! | 11 | completed | 6396.0 | 6580.8 | 184.8 |
| 4771 | Automated Demolition | 11 | completed | 6581.8 | 6602.3 | 20.6 |
| 5408 | A Grim Inquisition | 11 | completed | 6603.6 | 6794.7 | 191.1 |
| 4737 | Freedom at Any Cost | 11 | completed | 6795.6 | 6826.6 | 31.0 |
| 4741 | Breakout | 11 | completed | 6827.4 | 6877.9 | 50.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6897.9 | 7160.8 | 262.9 |
| 4743 | Fiery Vengeance | 11 | completed | 7180.7 | 7229.5 | 48.8 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 7250.1 | 7614.4 | 364.3 |
| 7617 | Rockridge Rascals | 11 | completed | 7615.8 | 7637.8 | 22.0 |
| 7618 | Small But Effective | 11 | completed | 7638.6 | 7642.1 | 3.5 |
| 7627 | Cat Burglary | 11 | completed | 7643.0 | 7660.4 | 17.4 |
| 8842 | Invading Arachnids | 11 | completed | 7661.8 | 7794.8 | 133.0 |
| 8853 | Silk Prison | 11 | completed | 7795.6 | 7804.0 | 8.4 |
| 8816 | Unwinding Webs | 11 | completed | 7805.2 | 7811.9 | 6.8 |
| 7051 | Covert Communications | 11 | completed | 7812.9 | 7813.6 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 7814.4 | 7820.2 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 7821.0 | 7823.3 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 7825.0 | 7995.6 | 170.6 |
| 6984 | Divert Attention | 11 | completed | 7996.4 | 8009.3 | 12.8 |
| 6985 | Going Out with a Blast | 11 | completed | 8010.1 | 8020.5 | 10.4 |
| 6986 | Shoot for the Stars | 11 | completed | 8021.3 | 8024.4 | 3.1 |
| 6987 | Invasive Intelligence | 11 | completed | 8025.4 | 8044.7 | 19.3 |
| 6990 | Research and Development | 11 | achieved | 8045.5 |  |  |
| 6989 | Listen Like Shadows | 11 | completed | 8211.3 | 8234.2 | 23.0 |
| 8825 | Popping Spiders | 11 | completed | 8236.3 | 8243.0 | 6.8 |
| 6961 | A Meeting of Minds | 12 | completed | 8243.9 | 8245.9 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 8246.8 |  |  |
| 6953 | Trespasser | 12 | completed | 8247.6 | 8249.7 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 8250.5 | 8497.0 | 246.5 |
| 6955 | Seeking the Source | 12 | completed | 8498.1 | 8509.3 | 11.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 8510.1 | 8512.6 | 2.4 |
| 6964 | Spilling Lifeblood | 12 | completed | 8513.4 | 8639.5 | 126.1 |
| 6959 | Horizon | 12 | achieved | 8640.8 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 8651.4 | 8673.4 | 22.1 |
| 6963 | Indigenous Mapping | 12 | completed | 8674.3 | 8679.2 | 5.0 |
| 7028 | Surf's Way Up | 12 | completed | 8680.3 | 8686.6 | 6.3 |
| 4830 | Dangerous Science | 12 | completed | 8688.1 | 8689.3 | 1.2 |
| 4978 | Coming in Hot! | 12 | completed | 8690.1 | 8692.5 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 8693.3 | 8959.7 | 266.4 |
| 4842 | Power Surge | 12 | completed | 8960.5 | 8965.3 | 4.7 |
| 4983 | Stone Compatriot Rescue | 12 | achieved | 8966.1 |  |  |
| 5465 | Shields Up | 12 | achieved | 8972.1 |  |  |
| 4826 | Power Struggle  | 12 | completed | 9000.0 | 9001.1 | 1.1 |
| 4984 | Death from Above | 12 | completed | 9002.1 | 9017.1 | 15.1 |
| 4982 | Following Orders | 12 | accepted | 9018.6 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 9020.5 | 9136.3 | 115.8 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 9137.2 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 9145.0 | 9147.1 | 2.1 |
| 7064 | Desperate Times | 13 | completed | 9148.3 | 9168.3 | 19.9 |
| 6897 | Decontamination | 13 | achieved | 9169.1 |  |  |
| 6905 | Vital Recovery | 13 | completed | 9197.2 | 9241.2 | 44.0 |
| 6903 | Sparks | 13 | completed | 9242.3 | 9329.2 | 86.9 |
| 6904 | Tinder | 13 | accepted | 9330.0 |  |  |
| 9137 | Eldan Prismatic Lens | 13 | completed | 9344.9 | 9350.0 | 5.0 |
| 9136 | Loftite Crystal Skull | 13 | completed | 9351.4 | 9356.5 | 5.0 |
| 9160 | Housing of the Future | 14 | achieved | 9357.7 |  |  |
| 4944 | Unlikely Heroes | 14 | accepted | 9371.2 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 9377.0 | 9558.2 | 181.2 |
| 4876 | Migrant Mootation | 14 | completed | 9559.3 | 10035.5 | 476.2 |
| 4760 | The Medical Station | 14 | completed | 10036.4 | 10048.5 | 12.1 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 10049.8 | 10050.6 | 0.8 |
| 4814 | Keeping the Lights On | 14 | completed | 10052.4 | 10311.2 | 258.7 |
| 5187 | Ammunition Reloaded! | 14 | completed | 10312.3 | 10656.9 | 344.6 |
| 5101 | A Sticky Situation | 14 | completed | 10657.8 | 10723.1 | 65.3 |
| 5183 | Out on a Whim | 14 | completed | 10743.6 | 10793.5 | 49.9 |
| 5014 | The Focus of Air | 14 | completed | 10813.7 | 10854.1 | 40.5 |
| 9083 | Chromatic Magnificence | 14 | accepted | 10874.3 |  |  |
| 5181 | Exile Express | 14 | completed | 10954.0 | 11057.4 | 103.4 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 11077.4 | 11138.6 | 61.2 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 11158.5 | 11219.8 | 61.3 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | achieved | 11239.7 |  |  |
| 9093 | Talon of Osiric | 14 | completed | 11321.6 | 11345.9 | 24.3 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 11347.2 | 11367.0 | 19.8 |
| 4745 | Chemical Warfare | 15 | achieved | 11387.3 |  |  |
| 4816 | Last Moments | 15 | completed | 11491.6 | 11511.9 | 20.2 |
| 5207 | Evacuate Tempest Refuge | 15 | completed | 11532.0 | 11577.2 | 45.2 |
| 5124 | Beyond the Barricades | 15 | completed | 11597.1 | 11757.9 | 160.8 |
| 4753 | Defense Breach | 15 | completed | 11758.8 | 11888.3 | 129.5 |
| 4926 | Calling the Arkship | 15 | achieved | 11889.2 |  |  |
| 4756 | Sabotage | 15 | completed | 11896.0 | 12133.2 | 237.2 |
| 4961 | Double Trouble | 15 | achieved | 12134.1 |  |  |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |
| 3925 | Slushed Away | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| no_heal | 4 |  |  | no healing ability in the action set [27638, 20684, 20325, 20718, 30666] |  |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6672 Greenbough Guardian | the objective didn't advance in three tries | activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last) |  |
| no_heal | 4 |  |  | no healing ability in the action set [27638, 20684, 20325, 20718, 30666, 23441] |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 3927 The War On Slush | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| accept_refused | 1 | 3925 Slushed Away | the server didn't accept the quest | no ServerQuestStateChange Accepted from Justice Alastair (22759) |  |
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
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 9900 Thayd Tour: Gate to Galeras | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 4745 Chemical Warfare | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 4926 Calling the Arkship | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |

## Counters

- action_set_dead_retry: 4
- action_set_in_combat: 336
- action_set_updates: 6
- activations: 468
- amps_taken: 8
- bags_equipped: 1
- bags_full: 459
- cast_refused_0xA7: 164
- cast_refused_0xD: 1
- cast_refused_0xF: 33
- casts: 5217
- client_packets_received: 330049
- combat_log_entries: 16315
- creatures_avoided: 4
- csi_answered: 40
- deaths: 23
- equipped_upgrades: 18
- events_not_started: 1
- fight_notes: 26
- fight_seconds: 5187
- fight_secs_died: 160
- fight_secs_futile: 384
- fight_secs_killed: 4643
- fights_died: 10
- fights_futile: 16
- fights_killed: 324
- fights_unfinished: 26
- group_quests_skipped: 10
- heals_cast: 138
- holdouts_ended: 3
- holocrypt_wakes: 15
- item_uses: 15
- items_discarded: 156
- items_sold: 61
- junk_deleted: 119
- kills: 324
- loot_granted: 680
- loot_offered: 693
- objective_attempts: 414
- path_missions_tried: 3
- quest_abilities_granted: 46
- quest_abilities_removed: 14
- quest_ability_casts: 46
- quests_completed: 203
- repairs: 3
- rest_heals: 597
- retreats: 13
- server_warnings_by_tag: {'Ability': 340, 'Challenge': 6, 'Inventory': 1, 'Quest': 1, 'Terrain': 1}
- shields_cast: 208
- spells_started: 22670
- teleports: 110
- time_combat_s: 5362
- time_dialog_s: 184
- time_housekeeping_s: 101
- time_loot_s: 273
- time_overhead_s: 366
- time_pump_s: 11985
- time_recover_s: 3827
- time_side_s: 42
- time_stuck_s: 60
- time_travel_s: 425
- time_using_s: 1580
- training_room_entries: 2
- turn_in_room_made: 12
- vacuums: 329
- xp_kill: 25656
- xp_kill_events: 363
- xp_other: 2030
- xp_quest: 72167
- xp_rest_bonus: 0
- zone_changes: 443
