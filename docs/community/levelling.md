# How we test levelling

Levelling is the first thing a new player does, so it is the first thing we test. The day-one test creates a
new character through the real game protocol and plays it headless from its starting zone towards level 15:
quests, combat with the class's own abilities, loot, equipment, public events and path missions. Every packet
the server sends is checked by the WildStar client's own message parser. The character is a bot on a test
server, so nothing here comes from a real player.

A run has one of two modes:

* **strict**: the bot plays the game as a player would. The only test command it may use is a teleport, to get
  back to a quest giver.
* **fast**: the bot may also raise the level with a test command when content runs out. Fast runs show what
  breaks, but not how long levelling takes, so they are never ranked.

Only strict runs count for the leaderboards and records. Fast runs appear in a class's history, marked "fast".

Runs are grouped in bands of 15 levels: 1 to 15, 15 to 30, 30 to 45 and 45 to 50. A run belongs to the band of
the level it was aiming for. Today only levels 1 to 15 have runs, the levels of the first release; the later
bands are waiting.

Deaths before 19 October 2026 were counted about twice by the test bot. They are shown with a `*` and left out
of death rankings and death totals; newer runs are counted once.

The tables below are rebuilt from the published [test reports](test-reports/README.md) whenever a run is
published, so they always show the newest results. Each report says how far the character got, how long each
level took, what stopped it and what it fought.

<!-- levelling:generated:start -->

## Levels 1–15

### Latest runs

| Rank | Class | Faction | Race | Result | Deaths | Quests completed | Date | Report |
|---:|---|---|---|---|---:|---:|---|---|
| 1 | Medic | Dominion | mechari | reached 15 in 1 h 32 min | 24* | 179 | 2026-10-17 | [report](test-reports/day-one-medic-strict-2026-10-17-dominion-mechari-4h-main.md) |
| 2 | Esper | Dominion | mechari | reached 15 in 2 h 28 min | 12* | 162 | 2026-10-17 | [report](test-reports/day-one-esper-strict-2026-10-17-dominion-mechari-4h-main.md) |
| 3 | Engineer | Exile | human | reached 15 in 2 h 46 min | 78* | 175 | 2026-10-16 | [report](test-reports/day-one-engineer-strict-2026-10-16-exile-4h-main.md) |
| 4 | Stalker | Dominion | human | reached 15 in 2 h 54 min | 154* | 185 | 2026-10-17 | [report](test-reports/day-one-stalker-strict-2026-10-17-dominion-human-4h-main.md) |
| 5 | Esper | Exile | human | reached 15 in 3 h 13 min | 40* | 171 | 2026-10-17 | [report](test-reports/day-one-esper-strict-2026-10-17-exile-4h-main.md) |
| 6 | Medic | Exile | human | stopped at level 14 | 25* | 158 | 2026-10-14 | [report](test-reports/day-one-medic-strict-2026-10-14-exile-rerun-2h-main.md) |
| 7 | Warrior | Dominion | mechari | stopped at level 14 | 126* | 166 | 2026-10-15 | [report](test-reports/day-one-warrior-strict-2026-10-15-dominion-mechari-4h-main.md) |
| 8 | Spellslinger | Dominion | human | stopped at level 14 | 284* | 171 | 2026-10-17 | [report](test-reports/day-one-spellslinger-strict-2026-10-17-dominion-human-4h-main.md) |
| 9 | Spellslinger | Exile | human | stopped at level 13 | 242* | 170 | 2026-10-17 | [report](test-reports/day-one-spellslinger-strict-2026-10-17-exile-human-4h-main.md) |
| 10 | Stalker | Exile | human | stopped at level 13 | 178* | 154 | 2026-10-17 | [report](test-reports/day-one-stalker-strict-2026-10-17-exile-human-4h-main.md) |
| 11 | Warrior | Exile | human | stopped at level 11 | 44* | 112 | 2026-10-15 | [report](test-reports/day-one-warrior-strict-2026-10-15-exile-csi-2h-head.md) |
| 12 | Engineer | Dominion | mechari | stopped at level 11 | 56* | 111 | 2026-10-16 | [report](test-reports/day-one-engineer-strict-2026-10-16-dominion-mechari-4h-main.md) |

* Counted about twice before 19 October 2026: an old counting error in the test bot. Those runs are left out of death rankings and death totals.

### All runs

| Rank | Class | Faction | Runs | Reached the target | Best time to the target | Quests completed | Kills | Hours played | Deaths |
|---:|---|---|---:|---:|---|---:|---:|---:|---:|
| 1 | Medic | Dominion | 1 | 1 | 1 h 32 min on 2026-10-17 | 179 | 364 | 1.5 h | — |
| 2 | Esper | Dominion | 1 | 1 | 2 h 28 min on 2026-10-17 | 162 | 375 | 2.5 h | — |
| 3 | Medic | Exile | 2 | 1 | 1 h 39 min on 2026-10-13 | 319 | 564 | 3.7 h | — |
| 4 | Stalker | Dominion | 2 | 1 | 2 h 54 min on 2026-10-17 | 244 | 545 | 3.7 h | — |
| 5 | Stalker | Exile | 3 | 1 | 1 h 52 min on 2026-10-13 | 436 | 811 | 7.9 h | — |
| 6 | Engineer | Exile | 3 | 1 | 2 h 46 min on 2026-10-16 | 459 | 787 | 6.8 h | — |
| 7 | Esper | Exile | 8 | 2 | 1 h 49 min on 2026-10-13 | 838 | 1701 | 14.4 h | — |
| 8 | Engineer | Dominion | 3 | 0 | — | 339 | 784 | 8.0 h | — |
| 9 | Spellslinger | Dominion | 1 | 0 | — | 171 | 336 | 4.0 h | — |
| 10 | Spellslinger | Exile | 3 | 0 | — | 378 | 582 | 8.0 h | — |
| 11 | Warrior | Dominion | 4 | 0 | — | 484 | 1077 | 10.0 h | — |
| 12 | Warrior | Exile | 5 | 0 | — | 502 | 918 | 10.5 h | — |

* Counted about twice before 19 October 2026: an old counting error in the test bot. Those runs are left out of death rankings and death totals.

### Records

* **Fastest to 15:** Medic (Dominion) on 2026-10-17, in 1 h 32 min. [report](test-reports/day-one-medic-strict-2026-10-17-dominion-mechari-4h-main.md)
* **Fewest deaths on a run that reached 15:** no counted run has reached it yet.
* **Most quests completed on a run:** Stalker (Dominion) on 2026-10-17, 185 quests. [report](test-reports/day-one-stalker-strict-2026-10-17-dominion-human-4h-main.md)
* **Longest single fight:** Warrior (Dominion) on 2026-10-15, 1 min. [report](test-reports/day-one-warrior-strict-2026-10-15-dominion-mechari-4h-main.md)

### Fun facts from the latest runs

The ability that hit the most times was Spellslinger - Ignite - Normal - DoT - Tier 1, with 8455 hits.
The ability that did the most damage in total was Esper - Mind Burst - Tier 1, with 705096 damage.
The best critical-hit rate was Warrior, at 9% of 9520 hits.
Wildwood Protector won the most fights against the bots, 30 of them.
The quest that took longest was Swallowed Supplies, at 44 min (Warrior, Dominion).
The fastest level-up was Engineer (Dominion), from level 2 to 3 in 57 s.
Across these runs: 1914 quests completed, 3865 creatures killed, 37.0 h played.

## Levels 15–30

No runs yet: this band comes after the first release.

## Levels 30–45

No runs yet: this band comes after the first release.

## Levels 45–50

No runs yet: this band comes after the first release.

## The classes

* [Warrior](levelling/warrior.md)
* [Engineer](levelling/engineer.md)
* [Esper](levelling/esper.md)
* [Medic](levelling/medic.md)
* [Spellslinger](levelling/spellslinger.md)
* [Stalker](levelling/stalker.md)

<!-- levelling:generated:end -->
