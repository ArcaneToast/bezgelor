# Day one rerun on today's main, and the first Dominion and Aurin runs (2026-10-14)

Strict day-one runs (two hours each, all experience earned, no GM command but `!teleport`) of the Exile Warrior and Engineer on the main of 2026-10-13 (commit `bf570185`), compared with the Wave B reports of the day before (`day-one-*-2026-10-13-waveb-strict-2h`), and the first Dominion (Mechari Warrior and Engineer, Draken Stalker) and Aurin (Esper) runs. Synthetic data from a test server; method in `docs/research/2026-10-11-day-one.md`.

What changed since the Wave B reports: creature health follows the corrected formula (BaseHealth + 14 x Stamina; 18 to 37% more in the open world), telegraph rows hit only through their hit areas, and the bot heals, rests, repairs and faces its target. The Exile numbers below are the effect of all three. The deaths fall by about two thirds to three quarters (Warrior 186 to 48, Engineer 248 to 79) and the levels come later: the Warrior reaches level 4 199 s later and level 11 1,783 s later, the Engineer 67 s and 758 s later, because the characters rest between fights and the creatures have more health.

Limits of this report:

* Only the Warrior and Engineer were rerun. The Esper run was stopped when the Dominion work took priority, and Medic, Stalker and Spellslinger were not rerun: their Wave B numbers stand.
* The Exile reruns use a bot that does not answer ClientSideInteraction windows (rescues, keypads, yes/no prompts); the Wave B bot did not either, so they compare. Every Dominion and Aurin run answers them (`csi_answered` in the counters), so those runs are not comparable with the Exile ones in quests completed. Nature's Uprising at the Aurin start goes from stuck to done in 109 s with the answer. An Exile run with the answering bot is still to do.
* The first two Dominion runs ("npe-stalled" in the file name) started in the New Player Experience (the arkship) but could not finish it: the Sim-Turret of "The Face of the Enemy" could not be attacked (faction 219 was friendly to players), so the character left the tutorial after 2 of its 9 quests and played Levian Bay from level 1. The run without that label has the fix (commit `820ad8ab`, main `5afe98d4`) and plays the whole Dominion tutorial in about 440 s, landing at Levian Bay at level 3.
* The Draken Stalker and the Aurin Esper start at level 3 on Nexus (the Veteran start), not in the tutorial. They ran 50 minutes with the client parser off (`DAY_ONE_ORACLE=0`); the rest ran two hours with it on. The table's "Exile, aurin" is the Exile faction.

## Result per run

| Run | Class | Report | Level | Runtime (s) | Quests completed | Deaths | Taken, not finished | Earlier: level | Earlier: quests | Earlier: deaths |
|---|---|---|---|---|---|---|---|---|---|---|
| Dominion, mechari | engineer | `engineer-strict-2026-10-14-dominion-mechari-2h-main` | 12 | 7214 | 117 of 136 | 61 | 24 |  | | |
| Dominion, mechari | engineer | `engineer-strict-2026-10-14-dominion-mechari-2h-npe-stalled` | 12 | 7230 | 111 of 130 | 49 | 23 |  | | |
| Exile | engineer | `engineer-strict-2026-10-14-exile-rerun-2h` | 13 | 7216 | 125 of 152 | 79 | 28 | 14 | 159 of 183 | 248 |
| Exile, aurin | esper | `esper-strict-2026-10-14-aurin-2h-arboretum` | 11 | 7221 | 103 of 117 | 34 | 14 |  | | |
| Exile, aurin | esper | `esper-strict-2026-10-14-aurin-2h-head` | 12 | 7208 | 118 of 128 | 27 | 10 |  | | |
| Exile, aurin | esper | `esper-strict-2026-10-14-aurin-2h-main` | 11 | 7260 | 104 of 117 | 19 | 13 |  | | |
| Exile, aurin | esper | `esper-strict-2026-10-14-exile-aurin-50min` | 8 | 3060 | 52 of 59 | 6 | 7 |  | | |
| Exile | esper | `esper-strict-2026-10-14-exile-rerun-2h-main` | 11 | 7242 | 102 of 122 | 28 | 21 | 15 | 158 of 184 | 84 |
| Exile | medic | `medic-strict-2026-10-14-exile-rerun-2h-main` | 14 | 7260 | 158 of 184 | 25 | 27 | 15 | 161 of 185 | 54 |
| Exile | spellslinger | `spellslinger-strict-2026-10-14-exile-rerun-2h-main` | 10 | 7203 | 88 of 105 | 47 | 17 | 12 | 120 of 140 | 147 |
| Dominion, draken | stalker | `stalker-strict-2026-10-14-dominion-draken-50min` | 8 | 3039 | 59 of 66 | 17 | 7 |  | | |
| Exile | stalker | `stalker-strict-2026-10-14-exile-rerun-2h-main` | 13 | 7253 | 124 of 149 | 85 | 25 | 15 | 158 of 183 | 168 |
| Dominion, mechari | warrior | `warrior-strict-2026-10-14-dominion-mechari-2h` | 11 | 7260 | 103 of 117 | 38 | 18 |  | | |
| Dominion, mechari | warrior | `warrior-strict-2026-10-14-dominion-mechari-2h-npe-stalled` | 11 | 7200 | 101 of 116 | 24 | 18 |  | | |
| Exile | warrior | `warrior-strict-2026-10-14-exile-rerun-2h` | 11 | 7200 | 107 of 134 | 48 | 28 | 13 | 142 of 163 | 186 |

## Seconds at which each level was reached

| Run | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| engineer (Dominion, mechari) | 3 | 135 | 181 | 358 | 712 | 1410 | 1702 | 2157 | 3189 | 4139 | 5053 | 6747 |  |  |  |
| engineer (Dominion, mechari) | 3 | 316 | 615 | 1015 | 1292 | 1757 | 2046 | 3190 | 3841 | 4632 | 5511 | 7025 |  |  |  |
| engineer (Exile) |  |  | 3 | 246 | 477 | 802 | 1192 | 1696 | 2864 | 3943 | 5016 | 5737 | 7031 |  |  |
| engineer (Exile), earlier |  |  | 2 | 179 | 435 | 759 | 1042 | 1514 | 2645 | 3439 | 4258 | 4953 | 5774 | 6475 |  |
| esper (Exile, aurin) |  |  | 4 | 233 | 1244 | 1626 | 2348 | 3006 | 4239 | 5058 | 6037 |  |  |  |  |
| esper (Exile, aurin) |  |  | 4 | 240 | 602 | 1076 | 1549 | 2707 | 3522 | 4455 | 5160 | 7007 |  |  |  |
| esper (Exile, aurin) |  |  | 4 | 984 | 1718 | 2052 | 2380 | 3316 | 4457 | 5205 | 6338 |  |  |  |  |
| esper (Exile, aurin) |  |  | 3 | 844 | 1634 | 1854 | 2346 | 2936 |  |  |  |  |  |  |  |
| esper (Exile) |  |  | 3 | 550 | 978 | 1906 | 2348 | 2932 | 4341 | 5171 | 6078 |  |  |  |  |
| esper (Exile), earlier |  |  | 2 | 140 | 314 | 575 | 814 | 1121 | 1696 | 2175 | 2726 | 3164 | 3762 | 4745 | 6592 |
| medic (Exile) |  |  | 3 | 714 | 1011 | 1782 | 2055 | 2397 | 3055 | 3682 | 4445 | 5298 | 5875 | 6547 |  |
| medic (Exile), earlier |  |  | 2 | 290 | 513 | 817 | 1097 | 1430 | 2109 | 2606 | 3251 | 3772 | 4244 | 4897 | 5988 |
| spellslinger (Exile) |  |  | 3 | 568 | 1012 | 2027 | 2626 | 3242 | 4894 | 6066 |  |  |  |  |  |
| spellslinger (Exile), earlier |  |  | 2 | 326 | 658 | 943 | 1339 | 2037 | 3488 | 4357 | 6133 | 7028 |  |  |  |
| stalker (Dominion, draken) |  |  | 3 | 220 | 774 | 1391 | 1508 | 2018 |  |  |  |  |  |  |  |
| stalker (Exile) |  |  | 4 | 325 | 591 | 955 | 1326 | 1747 | 3251 | 4050 | 5367 | 6075 | 7114 |  |  |
| stalker (Exile), earlier |  |  | 3 | 193 | 425 | 783 | 1055 | 1718 | 2750 | 3345 | 3998 | 4547 | 5038 | 5732 | 6778 |
| warrior (Dominion, mechari) | 3 | 263 | 314 | 600 | 1125 | 1757 | 1967 | 2457 | 3548 | 4354 | 5832 |  |  |  |  |
| warrior (Dominion, mechari) | 3 | 568 | 996 | 1589 | 1810 | 2268 | 2551 | 3038 | 3633 | 4374 | 5376 |  |  |  |  |
| warrior (Exile) |  |  | 4 | 456 | 932 | 1286 | 1720 | 2312 | 3594 | 4581 | 6556 |  |  |  |  |
| warrior (Exile), earlier |  |  | 3 | 257 | 524 | 875 | 1360 | 1757 | 2818 | 3654 | 4773 | 5605 | 6402 |  |  |

## Seconds spent at each level

| Run | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| engineer (Dominion, mechari) | 132 | 45 | 177 | 354 | 698 | 292 | 456 | 1032 | 951 | 914 | 1694 |  |  |  |  |
| engineer (Dominion, mechari) | 313 | 300 | 400 | 277 | 464 | 289 | 1144 | 651 | 791 | 880 | 1514 |  |  |  |  |
| engineer (Exile) |  |  | 243 | 230 | 326 | 390 | 504 | 1168 | 1078 | 1074 | 720 | 1294 |  |  |  |
| engineer (Exile), earlier |  |  | 177 | 256 | 324 | 283 | 472 | 1132 | 793 | 819 | 696 | 821 | 700 |  |  |
| esper (Exile, aurin) |  |  | 229 | 1011 | 382 | 722 | 657 | 1233 | 819 | 979 |  |  |  |  |  |
| esper (Exile, aurin) |  |  | 236 | 362 | 474 | 472 | 1158 | 816 | 933 | 705 | 1847 |  |  |  |  |
| esper (Exile, aurin) |  |  | 980 | 734 | 335 | 327 | 937 | 1141 | 747 | 1134 |  |  |  |  |  |
| esper (Exile, aurin) |  |  | 841 | 790 | 219 | 492 | 590 |  |  |  |  |  |  |  |  |
| esper (Exile) |  |  | 547 | 428 | 928 | 442 | 583 | 1409 | 830 | 907 |  |  |  |  |  |
| esper (Exile), earlier |  |  | 138 | 174 | 261 | 239 | 307 | 575 | 479 | 552 | 438 | 598 | 983 | 1847 |  |
| medic (Exile) |  |  | 711 | 297 | 771 | 273 | 343 | 658 | 627 | 763 | 853 | 577 | 672 |  |  |
| medic (Exile), earlier |  |  | 288 | 223 | 304 | 280 | 332 | 680 | 497 | 645 | 521 | 473 | 652 | 1091 |  |
| spellslinger (Exile) |  |  | 565 | 444 | 1015 | 599 | 616 | 1652 | 1171 |  |  |  |  |  |  |
| spellslinger (Exile), earlier |  |  | 324 | 332 | 285 | 396 | 699 | 1451 | 869 | 1776 | 895 |  |  |  |  |
| stalker (Dominion, draken) |  |  | 217 | 554 | 618 | 117 | 510 |  |  |  |  |  |  |  |  |
| stalker (Exile) |  |  | 322 | 266 | 365 | 371 | 422 | 1503 | 799 | 1317 | 708 | 1039 |  |  |  |
| stalker (Exile), earlier |  |  | 190 | 232 | 358 | 272 | 663 | 1032 | 596 | 653 | 549 | 491 | 694 | 1046 |  |
| warrior (Dominion, mechari) | 260 | 51 | 286 | 525 | 632 | 210 | 490 | 1091 | 806 | 1478 |  |  |  |  |  |
| warrior (Dominion, mechari) | 565 | 428 | 593 | 222 | 458 | 283 | 487 | 595 | 741 | 1002 |  |  |  |  |  |
| warrior (Exile) |  |  | 453 | 476 | 354 | 434 | 592 | 1281 | 987 | 1975 |  |  |  |  |  |
| warrior (Exile), earlier |  |  | 254 | 268 | 350 | 485 | 397 | 1061 | 836 | 1119 | 832 | 797 |  |  |  |

## Quests taken and not finished

**engineer (Dominion, mechari)**: 6606 Recognition of Faith (level 6, accepted), 6779 No Refunds (level 7, accepted), 6584 Tracking Mistclaw (level 8, accepted), 8830 WANTED: Unbound Hydroguard [GROUP 2+] (level 8, accepted), 5501 Dark Moodie Magic (level 8, accepted), 5474 WANTED: Chompy the Devourer [GROUP 2+] (level 8, accepted), 5714 Turn Up the Heat (level 9, accepted), 5758 Mitey Infestation (level 9, accepted), 5693 Into the Lab Below (level 9, accepted), 6794 The Sunken Temple [GROUP 2+] (level 9, accepted), 6894 All Hail the Queen [GROUP 2+] (level 9, accepted), 6890 Lost In The Woods (level 9, accepted), 5765 WANTED: The Hillscourge Horror [GROUP 2+] (level 10, accepted), 5633 Into the Wild (level 11, accepted), 6878 Deciphering the Unknown (level 11, accepted), 8832 WANTED: Larallen Sentinel [GROUP 2+] (level 11, accepted), 6648 A Vigilant Defense (level 12, accepted), 6612 Sobering Up (level 12, accepted), 5922 What Must Be Done (level 12, accepted), 10533 None (level None, achieved), 10524 None (level None, achieved), 10521 None (level None, achieved), 10532 None (level None, achieved), 6656 Baiting the Giant (level 12, offered)

**engineer (Dominion, mechari)**: 6606 Recognition of Faith (level 6, accepted), 6779 No Refunds (level 7, accepted), 6584 Tracking Mistclaw (level 8, accepted), 8830 WANTED: Unbound Hydroguard [GROUP 2+] (level 8, accepted), 5501 Dark Moodie Magic (level 8, accepted), 5474 WANTED: Chompy the Devourer [GROUP 2+] (level 8, accepted), 5714 Turn Up the Heat (level 9, accepted), 5758 Mitey Infestation (level 9, accepted), 5693 Into the Lab Below (level 9, accepted), 6794 The Sunken Temple [GROUP 2+] (level 9, accepted), 6894 All Hail the Queen [GROUP 2+] (level 9, accepted), 6890 Lost In The Woods (level 9, accepted), 5765 WANTED: The Hillscourge Horror [GROUP 2+] (level 10, accepted), 5633 Into the Wild (level 11, accepted), 6878 Deciphering the Unknown (level 11, accepted), 8832 WANTED: Larallen Sentinel [GROUP 2+] (level 11, accepted), 6648 A Vigilant Defense (level 12, accepted), 6612 Sobering Up (level 12, accepted), 5922 What Must Be Done (level 12, accepted), 10533 None (level None, achieved), 10521 None (level None, achieved), 10532 None (level None, achieved), 6656 Baiting the Giant (level 12, offered)

**engineer (Exile)**: 3487 Shellshock! (level 5, accepted), 3780 Deadstar Annihilation (level 6, accepted), 3777 By Leaps and Bounds (level 6, accepted), 10070 Support Training: Tanking (level 6, accepted), 6671 A Fiery Escape (level 6, accepted), 4536 Yeti Extermination (level 7, accepted), 7613 WANTED: Grevitch the Gruesome [GROUP 2+] (level 8, accepted), 6662 Grave Robbery (level 8, accepted), 6667 Moodoo Voodoo (level 8, accepted), 4952 DRED Reckoning (level 8, accepted), 3765 He's the Brains (level 8, accepted), 3889 WANTED: Demonclaw [GROUP 2+] (level 8, accepted), 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] (level 9, accepted), 6999 Hijunga Defenses (level 9, accepted), 7022 Herbal Remedy (level 9, accepted), 6968 Gather the Crew (level 10, accepted), 3913 WANTED: Blackpaw [GROUP 2+] (level 11, accepted), 4743 Fiery Vengeance (level 11, accepted), 7616 Corrupted Reconnaissance (level 11, accepted), 7108 WANTED: Darkbite [GROUP 2+] (level 11, accepted), 6995 Primal Extraction (level 12, accepted), 4983 Stone Compatriot Rescue (level 12, accepted), 4978 Coming in Hot! (level 12, accepted), 4973 WANTED: The Dredger [GROUP 2+] (level 12, accepted), 10125 Expedition: Outpost M-13 (level 13, accepted), 5182 Dominion Crash Data (level 14, accepted), 4814 Keeping the Lights On (level 14, achieved), 4762 This Little Land of Mines (level 14, offered)

Not open in the earlier run: 7613 WANTED: Grevitch the Gruesome [GROUP 2+], 3889 WANTED: Demonclaw [GROUP 2+], 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+], 3913 WANTED: Blackpaw [GROUP 2+], 7108 WANTED: Darkbite [GROUP 2+], 4973 WANTED: The Dredger [GROUP 2+], 5182 Dominion Crash Data, 4814 Keeping the Lights On. Open then, not now (finished, or not reached): 4944 Unlikely Heroes, 4985 WANTED: The Canimid Problem [GROUP 2+], 9083 Chromatic Magnificence, 4802 The Warden, 4847 Anomalous Augmentation.

**esper (Exile, aurin)**: 7540 Elderoot's Request (level 4, accepted), 6671 A Fiery Escape (level 6, accepted), 3777 By Leaps and Bounds (level 6, accepted), 10072 Support Training: Healing (level 6, accepted), 7613 WANTED: Grevitch the Gruesome [GROUP 2+] (level 8, accepted), 6667 Moodoo Voodoo (level 8, accepted), 4952 DRED Reckoning (level 8, accepted), 3765 He's the Brains (level 8, accepted), 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] (level 9, accepted), 7025 Sylvan Test of Heart (level 9, accepted), 6972 Caretaker Showdown (level 10, accepted), 5408 A Grim Inquisition (level 11, accepted), 4743 Fiery Vengeance (level 11, accepted), 4029 Choppin' Down Stumpkins (level 11, achieved)

**esper (Exile, aurin)**: 6671 A Fiery Escape (level 6, accepted), 10072 Support Training: Healing (level 6, accepted), 3777 By Leaps and Bounds (level 6, accepted), 6667 Moodoo Voodoo (level 8, accepted), 4952 DRED Reckoning (level 8, accepted), 3765 He's the Brains (level 8, accepted), 5034 The Lurking Terror (level 10, accepted), 5408 A Grim Inquisition (level 11, accepted), 4743 Fiery Vengeance (level 11, accepted), 4029 Choppin' Down Stumpkins (level 11, achieved)

**esper (Exile, aurin)**: 8804 The Arboretum (level 3, accepted), 6671 A Fiery Escape (level 6, accepted), 10043 Support Training: Healing (level 6, accepted), 6667 Moodoo Voodoo (level 8, accepted), 4952 DRED Reckoning (level 8, accepted), 3765 He's the Brains (level 8, accepted), 3889 WANTED: Demonclaw [GROUP 2+] (level 8, accepted), 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] (level 9, accepted), 7025 Sylvan Test of Heart (level 9, accepted), 6972 Caretaker Showdown (level 10, accepted), 4743 Fiery Vengeance (level 11, accepted), 7616 Corrupted Reconnaissance (level 11, accepted), 8842 Invading Arachnids (level 11, accepted)

**esper (Exile, aurin)**: 8804 The Arboretum (level 3, accepted), 6671 A Fiery Escape (level 6, accepted), 3777 By Leaps and Bounds (level 6, accepted), 10072 Support Training: Healing (level 6, accepted), 4536 Yeti Extermination (level 7, accepted), 7613 WANTED: Grevitch the Gruesome [GROUP 2+] (level 8, accepted), 6667 Moodoo Voodoo (level 8, accepted)

**esper (Exile)**: 3487 Shellshock! (level 5, accepted), 3780 Deadstar Annihilation (level 6, accepted), 3777 By Leaps and Bounds (level 6, accepted), 10043 Support Training: Healing (level 6, accepted), 6671 A Fiery Escape (level 6, accepted), 4952 DRED Reckoning (level 8, accepted), 3765 He's the Brains (level 8, accepted), 7613 WANTED: Grevitch the Gruesome [GROUP 2+] (level 8, accepted), 6662 Grave Robbery (level 8, accepted), 6667 Moodoo Voodoo (level 8, accepted), 6999 Hijunga Defenses (level 9, accepted), 7022 Herbal Remedy (level 9, accepted), 6968 Gather the Crew (level 10, accepted), 7108 WANTED: Darkbite [GROUP 2+] (level 11, accepted), 5408 A Grim Inquisition (level 11, accepted), 4743 Fiery Vengeance (level 11, accepted), 7616 Corrupted Reconnaissance (level 11, accepted), 4983 Stone Compatriot Rescue (level 12, accepted), 4978 Coming in Hot! (level 12, accepted), 4973 WANTED: The Dredger [GROUP 2+] (level 12, accepted), 5284 Mining Opportunity (level 8, offered)

Not open in the earlier run: 3780 Deadstar Annihilation, 7613 WANTED: Grevitch the Gruesome [GROUP 2+], 7108 WANTED: Darkbite [GROUP 2+], 5408 A Grim Inquisition, 4973 WANTED: The Dredger [GROUP 2+], 5284 Mining Opportunity. Open then, not now (finished, or not reached): 4536 Yeti Extermination, 6995 Primal Extraction, 10125 Expedition: Outpost M-13, 4944 Unlikely Heroes, 4985 WANTED: The Canimid Problem [GROUP 2+], 9083 Chromatic Magnificence, 4802 The Warden, 4846 The Hidden Excavation, 4516 Boss Xagg's Due, 4515 Scientific Recovery, 8806 An All-Consuming Passion, 4762 This Little Land of Mines.

**medic (Exile)**: 3487 Shellshock! (level 5, accepted), 3780 Deadstar Annihilation (level 6, accepted), 3777 By Leaps and Bounds (level 6, accepted), 6671 A Fiery Escape (level 6, accepted), 10072 Support Training: Healing (level 6, accepted), 6662 Grave Robbery (level 8, accepted), 6667 Moodoo Voodoo (level 8, accepted), 4952 DRED Reckoning (level 8, accepted), 3765 He's the Brains (level 8, accepted), 6999 Hijunga Defenses (level 9, accepted), 7022 Herbal Remedy (level 9, accepted), 6968 Gather the Crew (level 10, accepted), 4743 Fiery Vengeance (level 11, accepted), 7616 Corrupted Reconnaissance (level 11, accepted), 7108 WANTED: Darkbite [GROUP 2+] (level 11, accepted), 6995 Primal Extraction (level 12, accepted), 4983 Stone Compatriot Rescue (level 12, accepted), 4978 Coming in Hot! (level 12, accepted), 4973 WANTED: The Dredger [GROUP 2+] (level 12, accepted), 10125 Expedition: Outpost M-13 (level 13, accepted), 4944 Unlikely Heroes (level 14, accepted), 4985 WANTED: The Canimid Problem [GROUP 2+] (level 15, accepted), 9083 Chromatic Magnificence (level 14, accepted), 4802 The Warden (level 16, accepted), 7631 WANTED: Bonetalon [GROUP 2+] (level 17, accepted), 4847 Anomalous Augmentation (level 17, accepted), 4762 This Little Land of Mines (level 14, offered)

Not open in the earlier run: 10072 Support Training: Healing, 7108 WANTED: Darkbite [GROUP 2+], 4973 WANTED: The Dredger [GROUP 2+], 7631 WANTED: Bonetalon [GROUP 2+], 4847 Anomalous Augmentation. Open then, not now (finished, or not reached): 10043 Support Training: Healing, 4536 Yeti Extermination, 4846 The Hidden Excavation.

**spellslinger (Exile)**: 3487 Shellshock! (level 5, accepted), 3780 Deadstar Annihilation (level 6, accepted), 3777 By Leaps and Bounds (level 6, accepted), 10043 Support Training: Healing (level 6, accepted), 6671 A Fiery Escape (level 6, accepted), 7613 WANTED: Grevitch the Gruesome [GROUP 2+] (level 8, accepted), 6662 Grave Robbery (level 8, accepted), 6667 Moodoo Voodoo (level 8, accepted), 4952 DRED Reckoning (level 8, accepted), 3765 He's the Brains (level 8, accepted), 3889 WANTED: Demonclaw [GROUP 2+] (level 8, accepted), 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] (level 9, accepted), 6999 Hijunga Defenses (level 9, accepted), 7022 Herbal Remedy (level 9, accepted), 6968 Gather the Crew (level 10, accepted), 3913 WANTED: Blackpaw [GROUP 2+] (level 11, accepted), 5408 A Grim Inquisition (level 11, accepted)

Not open in the earlier run: 7613 WANTED: Grevitch the Gruesome [GROUP 2+], 3889 WANTED: Demonclaw [GROUP 2+], 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+], 3913 WANTED: Blackpaw [GROUP 2+], 5408 A Grim Inquisition. Open then, not now (finished, or not reached): 4536 Yeti Extermination, 4743 Fiery Vengeance, 7616 Corrupted Reconnaissance, 6995 Primal Extraction, 4983 Stone Compatriot Rescue, 4978 Coming in Hot!, 10125 Expedition: Outpost M-13, 6906 WANTED: Drugaur the Rotted [GROUP 2+].

**stalker (Dominion, draken)**: 6606 Recognition of Faith (level 6, accepted), 6779 No Refunds (level 7, accepted), 6584 Tracking Mistclaw (level 8, accepted), 8830 WANTED: Unbound Hydroguard [GROUP 2+] (level 8, accepted), 5501 Dark Moodie Magic (level 8, accepted), 5474 WANTED: Chompy the Devourer [GROUP 2+] (level 8, accepted), 5608 What's Mine is Mine (level 8, accepted)

**stalker (Exile)**: 3487 Shellshock! (level 5, accepted), 3780 Deadstar Annihilation (level 6, accepted), 10070 Support Training: Tanking (level 6, accepted), 6671 A Fiery Escape (level 6, accepted), 7613 WANTED: Grevitch the Gruesome [GROUP 2+] (level 8, accepted), 6662 Grave Robbery (level 8, accepted), 6667 Moodoo Voodoo (level 8, accepted), 4952 DRED Reckoning (level 8, accepted), 3765 He's the Brains (level 8, accepted), 3889 WANTED: Demonclaw [GROUP 2+] (level 8, accepted), 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] (level 9, accepted), 6999 Hijunga Defenses (level 9, accepted), 7022 Herbal Remedy (level 9, accepted), 6968 Gather the Crew (level 10, accepted), 3913 WANTED: Blackpaw [GROUP 2+] (level 11, accepted), 5408 A Grim Inquisition (level 11, accepted), 4743 Fiery Vengeance (level 11, accepted), 7616 Corrupted Reconnaissance (level 11, accepted), 7108 WANTED: Darkbite [GROUP 2+] (level 11, accepted), 6995 Primal Extraction (level 12, accepted), 4983 Stone Compatriot Rescue (level 12, accepted), 4978 Coming in Hot! (level 12, accepted), 4973 WANTED: The Dredger [GROUP 2+] (level 12, accepted), 10125 Expedition: Outpost M-13 (level 13, accepted), 4876 Migrant Mootation (level 14, achieved)

Not open in the earlier run: 7613 WANTED: Grevitch the Gruesome [GROUP 2+], 3889 WANTED: Demonclaw [GROUP 2+], 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+], 3913 WANTED: Blackpaw [GROUP 2+], 5408 A Grim Inquisition, 7108 WANTED: Darkbite [GROUP 2+], 4973 WANTED: The Dredger [GROUP 2+], 4876 Migrant Mootation. Open then, not now (finished, or not reached): 3777 By Leaps and Bounds, 4536 Yeti Extermination, 6626 End of the Elders, 4944 Unlikely Heroes, 4985 WANTED: The Canimid Problem [GROUP 2+], 9083 Chromatic Magnificence, 4802 The Warden, 4846 The Hidden Excavation, 4762 This Little Land of Mines.

**warrior (Dominion, mechari)**: 6606 Recognition of Faith (level 6, accepted), 6779 No Refunds (level 7, accepted), 6584 Tracking Mistclaw (level 8, accepted), 8830 WANTED: Unbound Hydroguard [GROUP 2+] (level 8, accepted), 5501 Dark Moodie Magic (level 8, accepted), 5474 WANTED: Chompy the Devourer [GROUP 2+] (level 8, accepted), 5714 Turn Up the Heat (level 9, accepted), 5758 Mitey Infestation (level 9, accepted), 5693 Into the Lab Below (level 9, accepted), 6794 The Sunken Temple [GROUP 2+] (level 9, accepted), 6894 All Hail the Queen [GROUP 2+] (level 9, accepted), 6890 Lost In The Woods (level 9, accepted), 5765 WANTED: The Hillscourge Horror [GROUP 2+] (level 10, accepted), 3509 An Aurin Infestation (level 11, accepted), 10533 None (level None, achieved), 10524 None (level None, achieved), 10521 None (level None, achieved), 10532 None (level None, achieved)

**warrior (Dominion, mechari)**: 6606 Recognition of Faith (level 6, accepted), 6779 No Refunds (level 7, accepted), 6584 Tracking Mistclaw (level 8, accepted), 5501 Dark Moodie Magic (level 8, accepted), 5474 WANTED: Chompy the Devourer [GROUP 2+] (level 8, accepted), 5714 Turn Up the Heat (level 9, accepted), 5758 Mitey Infestation (level 9, accepted), 5693 Into the Lab Below (level 9, accepted), 6794 The Sunken Temple [GROUP 2+] (level 9, accepted), 6894 All Hail the Queen [GROUP 2+] (level 9, accepted), 6890 Lost In The Woods (level 9, accepted), 5765 WANTED: The Hillscourge Horror [GROUP 2+] (level 10, accepted), 5633 Into the Wild (level 11, accepted), 6878 Deciphering the Unknown (level 11, accepted), 8832 WANTED: Larallen Sentinel [GROUP 2+] (level 11, accepted), 10533 None (level None, achieved), 10521 None (level None, achieved), 10532 None (level None, achieved)

**warrior (Exile)**: 3487 Shellshock! (level 5, accepted), 3780 Deadstar Annihilation (level 6, accepted), 3777 By Leaps and Bounds (level 6, accepted), 10070 Support Training: Tanking (level 6, accepted), 6671 A Fiery Escape (level 6, accepted), 4536 Yeti Extermination (level 7, accepted), 7613 WANTED: Grevitch the Gruesome [GROUP 2+] (level 8, accepted), 6662 Grave Robbery (level 8, accepted), 6667 Moodoo Voodoo (level 8, accepted), 4952 DRED Reckoning (level 8, accepted), 3765 He's the Brains (level 8, accepted), 3889 WANTED: Demonclaw [GROUP 2+] (level 8, accepted), 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] (level 9, accepted), 6999 Hijunga Defenses (level 9, accepted), 7022 Herbal Remedy (level 9, accepted), 6968 Gather the Crew (level 10, accepted), 3913 WANTED: Blackpaw [GROUP 2+] (level 11, accepted), 5408 A Grim Inquisition (level 11, accepted), 4743 Fiery Vengeance (level 11, accepted), 7616 Corrupted Reconnaissance (level 11, accepted), 7108 WANTED: Darkbite [GROUP 2+] (level 11, accepted), 6995 Primal Extraction (level 12, accepted), 4983 Stone Compatriot Rescue (level 12, accepted), 4978 Coming in Hot! (level 12, accepted), 4973 WANTED: The Dredger [GROUP 2+] (level 12, accepted), 10125 Expedition: Outpost M-13 (level 13, accepted), 6899 Ring of Fire (level 13, accepted), 5284 Mining Opportunity (level 8, offered)

Not open in the earlier run: 7613 WANTED: Grevitch the Gruesome [GROUP 2+], 3889 WANTED: Demonclaw [GROUP 2+], 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+], 3913 WANTED: Blackpaw [GROUP 2+], 5408 A Grim Inquisition, 7108 WANTED: Darkbite [GROUP 2+], 4973 WANTED: The Dredger [GROUP 2+], 6899 Ring of Fire, 5284 Mining Opportunity. Open then, not now (finished, or not reached): 4944 Unlikely Heroes, 4747 Honey Haulin', 4762 This Little Land of Mines.

## Blockers by kind

| Run | accept_refused | action_set_refused | event_objective | holdout_not_finished | no_heal | no_live_target | no_place | no_spawn | objective_stuck | path_mission_stuck | quest_not_achieved | spell_not_known | teleport_failed | unsupported_objective |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| engineer (Dominion, mechari) | 0 | 0 | 12 | 1 | 0 | 9 | 6 | 1 | 23 | 3 | 10 | 0 | 1 | 3 |
| engineer (Dominion, mechari) | 0 | 0 | 12 | 0 | 0 | 9 | 6 | 1 | 23 | 2 | 9 | 0 | 2 | 3 |
| engineer (Exile) | 0 | 0 | 0 | 0 | 0 | 19 | 0 | 10 | 33 | 2 | 16 | 0 | 4 | 1 |
| esper (Exile, aurin) | 0 | 0 | 0 | 1 | 3 | 9 | 0 | 0 | 17 | 3 | 9 | 3 | 0 | 0 |
| esper (Exile, aurin) | 0 | 0 | 0 | 0 | 0 | 9 | 0 | 3 | 14 | 2 | 7 | 3 | 4 | 0 |
| esper (Exile, aurin) | 0 | 0 | 0 | 1 | 0 | 12 | 3 | 3 | 17 | 2 | 7 | 3 | 3 | 1 |
| esper (Exile, aurin) | 0 | 0 | 0 | 1 | 3 | 0 | 3 | 0 | 8 | 2 | 3 | 0 | 0 | 0 |
| esper (Exile) | 1 | 0 | 0 | 0 | 3 | 15 | 0 | 6 | 23 | 3 | 10 | 0 | 1 | 1 |
| medic (Exile) | 0 | 0 | 0 | 0 | 3 | 18 | 0 | 7 | 31 | 2 | 14 | 0 | 0 | 1 |
| spellslinger (Exile) | 0 | 0 | 0 | 0 | 0 | 12 | 0 | 9 | 21 | 3 | 9 | 0 | 5 | 0 |
| stalker (Dominion, draken) | 0 | 0 | 6 | 1 | 0 | 3 | 0 | 0 | 11 | 3 | 4 | 0 | 0 | 0 |
| stalker (Exile) | 0 | 1 | 0 | 0 | 0 | 15 | 0 | 9 | 31 | 2 | 15 | 0 | 7 | 1 |
| warrior (Dominion, mechari) | 0 | 0 | 9 | 1 | 0 | 9 | 3 | 0 | 16 | 3 | 7 | 0 | 1 | 2 |
| warrior (Dominion, mechari) | 0 | 0 | 9 | 0 | 0 | 9 | 6 | 0 | 19 | 2 | 7 | 0 | 0 | 3 |
| warrior (Exile) | 1 | 0 | 0 | 0 | 0 | 15 | 0 | 9 | 33 | 0 | 16 | 0 | 3 | 1 |

