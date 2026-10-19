# How we test levelling

Before anyone plays a new build, test bots play it first. Each bot is a new character, made the way you would
make one. It levels from its starting zone towards level 15, playing as a person would: it takes quests, fights,
loots, equips upgrades, repairs and hands quests in. A round is twelve runs, every class on both factions, four
hours each. It's how we find out what works before people spend their evenings on it.

This page explains how the bots play and how to read their results. At the end, the classes go head to head:
a leaderboard of the latest round, some awards and a page for each class, rebuilt every time a run is
published.

## Why bots

A bot doesn't get bored and doesn't skip the dull quest. Run after run, it plays the same content the same way,
so when a result changes, something in the game changed. Twelve runs a round cover every class and both
factions. That's about two days of play per round, more than we could ever test by hand.

The bots also play honestly. They use no shortcuts: no level-ups, no spawned items, no god mode. The one
exception is teleporting between distant places, which saves walking time and changes nothing else. They talk
to the server with the real game protocol, the same messages your client sends, and every message the server
sends back is checked by the WildStar client's own message reader. A message the real client would reject is
counted as a failure, even if the bot could have coped with it.

## Fifteen levels at a time

We test in bands of fifteen levels: 1–15, 15–30, 30–45 and 45–50. A band is a stretch of the game a new player
can get through in an evening or two, and it is also how we plan the work. The first release is 1–15, on both
factions, for every class and path, so that's the band the bots play today. When 1–15 is solid we move on to
15–30, and the leaderboards below get a new section.

## How a bot plays

One bot plays every class. It doesn't know which class is "supposed" to be strong: it reads its abilities from
the game data and uses them as written. So when a class does worse, that says something real about the class
as we have built it, or about the content it ran into.

**The day.** The bot creates a character (Human, Soldier path) at the faction's level 3 start. It plays the
starting zone and then the faction's levelling zones: on Alizar for the Exiles, on Olyssia for the Dominion.
Over and over, it does whichever comes first:

1. hands in a quest that is done;
2. works on a quest it has, lowest level first;
3. accepts the nearest quest it is offered, lowest level first;
4. tries a public event or a path mission nearby;
5. moves on to the next zone when this one has nothing left.

**Quests.** Each objective has a plan: kill these creatures, use this item on that one, press F on these objects,
talk to someone, go to a place, collect things. The plan comes from the quest's own data, never from a list we
wrote by hand. If an objective makes no progress after three tries, the bot gives up on it, writes down why,
and moves on, as a frustrated player would.

**Fights.** The bot picks lone creatures before packs and nearest before far. If something is already attacking
it, it fights that instead. It stands close, faces its target and uses its abilities as they come off cooldown:
a heal below half health, a shield below three quarters, damage the rest of the time. Before a fight it rests if
it is below 70% health. When it has a heal, it uses it to rest faster. A creature that has killed it twice is
left alone from then on.

**Dying.** The bot waits until the creatures that killed it have gone, then wakes where it fell with half its
health. If something hostile is still standing over the body after 40 seconds, it uses the Holo-Crypt instead
and walks back.

**Gear.** It loots everything, wears any upgrade its class can use, picks quest rewards for its class, repairs
at a vendor when its gear wears down and throws away junk when its bags fill up.

**What a bot doesn't do.** It's a fair test of the content and the server, but not of skill:

* It knows more than you do. It reads the server's state directly: where the creatures are, its exact health,
  what is in its quest log.
* It walks in straight lines and doesn't use taxis.
* It doesn't dodge telegraphs, interrupt or use crowd control on purpose.
* It spends its points crudely: every tier point in one ability, the cheapest AMPs first.
* Mini-game windows (keypads, rescues) are answered as if won, not played.
* It skips gathering, crafting, dailies and contracts, and tries each public event and path mission only once.

A person who dodges and interrupts will do better than the bots, so read their deaths as an upper bound.

## Reading the results

A run ends one of two ways:

* **Reached 15:** the character got to level 15 inside its four hours. The time it took is the headline
  number: faster is smoother content.
* **Stopped:** the time ran out, or the bot had nothing left it could do. The report says where it stopped and
  why.

Each place the bot got stuck is a **blocker**: a quest item that never arrived, an objective that wouldn't
count, a path mission that wouldn't finish, a teleport that failed. Every blocker gets looked at:

* most are bugs in the game, and become fixes;
* some are things the bot can't do yet, and become work on the bot;
* a few turn out to be quests that work exactly as the retail game did and were simply hard.

That's why a stopped run is useful: it points at the next thing to fix.

Numbers to keep in mind:

* **Deaths** count each time the bot died. Before 19 October 2026 the bot counted each death about twice;
  those older numbers are marked in the class histories.
* **Quests** count those handed in, not just accepted.
* A run's **commit** says which version of Bezgelor it played. The bot has versions too: when we change how it
  plays, older runs are no longer comparable, so the leaderboard only ever shows the latest round of the current
  bot. Older runs stay in each class's history.

Every run's full report is published, with its command, so anyone can run it again and check us. The method in
more detail, the report format and the commands are in the [test reports](test-reports/README.md).

## The runs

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
