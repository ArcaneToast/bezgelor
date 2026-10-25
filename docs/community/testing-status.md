# Testing status

Release 1.0 is intended to be a solid levels 1 to 15 experience for both factions and all six classes.
This page states how far that has been tested, the bar the release must meet, and how to help. The figures are rebuilt
from the published test reports each time they change.

<!-- testing-status:generated:start -->

Strict runs of the current bot, one per lane. The latest round used a time budget of 4 h per lane. The newest run is dated 24 October 2026.

**State:** the latest round is a regression check (not counted toward the bar): its budget of 4 h per lane is shorter than the 8 h the bar requires. 0 of 12 lanes reached level 15 in it. No published round has a budget of at least 8 h, so the release bar is not yet met.

### The release bar for 1.0

**Levelling.** Every one of the 12 levelling lanes (6 classes on 2 factions) reaches level 15 in the strict automated run with a time budget of 8 h per lane. A lane that does not is acceptable only when each miss is attributed, with evidence, to the test bot, the test hosts or the time budget rather than the game. Runs with a shorter budget, such as the 4 h regression check, do not count toward the bar.

**Where it stands:** 0 of 12 lanes reached level 15 in the latest round, a regression check that does not count. Not met. No published round has a budget of at least 8 h.

**Open priority-one bugs.** No open priority-one server bug.

**Where it stands:** not yet recorded on this page.

**Manual retest.** The project owner's manual client retest of quests, combat and travel is clean.

**Where it stands:** not yet recorded on this page.

### Published rounds

A round is one bot revision, with its newest run of each lane. Only a round with a time budget of at least 8 h counts toward the bar; a shorter round is a regression check for comparing builds.

| Bot revision | Dates | Lanes run | Time budget | Lanes at level 15 | Counts toward the bar |
|---:|---|---:|---|---:|---|
| 9 | 24 October 2026 | 12 | 4 h | 0 | no, regression check |
| 6 | 23 October 2026 | 12 | 4 h | 8 | no, regression check |
| 5 | 22 October 2026 | 12 | 4 h | 9 | no, regression check |
| 3 | 20 October 2026 to 22 October 2026 | 8 | 4 h | 2 | no, regression check |
| 2 | 20 October 2026 | 12 | 4 h | 8 | no, regression check |
| 1 | 19 October 2026 | 11 | 4 h | 7 | no, regression check |

### Lanes in the latest round

Time budget 4 h per lane, regression check.

| Class | Faction | Result | Time to 15 | Blockers recorded | Report |
|---|---|---|---:|---:|---|
| Warrior | Exile | stopped at level 10 | — | 21 | [report](test-reports/day-one-warrior-strict-2026-10-24-exile-human-4h-bot9b.md) |
| Warrior | Dominion | stopped at level 11 | — | 7 | [report](test-reports/day-one-warrior-strict-2026-10-24-dominion-human-4h-bot9b.md) |
| Engineer | Exile | stopped at level 11 | — | 14 | [report](test-reports/day-one-engineer-strict-2026-10-24-exile-human-4h-bot9b.md) |
| Engineer | Dominion | stopped at level 12 | — | 7 | [report](test-reports/day-one-engineer-strict-2026-10-24-dominion-human-4h-bot9b.md) |
| Esper | Exile | stopped at level 11 | — | 24 | [report](test-reports/day-one-esper-strict-2026-10-24-exile-human-4h-bot9.md) |
| Esper | Dominion | stopped at level 12 | — | 11 | [report](test-reports/day-one-esper-strict-2026-10-24-dominion-human-4h-bot9.md) |
| Medic | Exile | stopped at level 12 | — | 22 | [report](test-reports/day-one-medic-strict-2026-10-24-exile-human-4h-bot9b.md) |
| Medic | Dominion | stopped at level 12 | — | 4 | [report](test-reports/day-one-medic-strict-2026-10-24-dominion-human-4h-bot9b.md) |
| Spellslinger | Exile | stopped at level 9 | — | 19 | [report](test-reports/day-one-spellslinger-strict-2026-10-24-exile-human-4h-bot9b.md) |
| Spellslinger | Dominion | stopped at level 10 | — | 9 | [report](test-reports/day-one-spellslinger-strict-2026-10-24-dominion-human-4h-bot9b.md) |
| Stalker | Exile | stopped at level 11 | — | 17 | [report](test-reports/day-one-stalker-strict-2026-10-24-exile-human-4h-bot9.md) |
| Stalker | Dominion | stopped at level 12 | — | 6 | [report](test-reports/day-one-stalker-strict-2026-10-24-dominion-human-4h-bot9b.md) |

<!-- testing-status:generated:end -->

## How the game is tested

Three kinds of testing feed this page.

**Automated levelling runs.** A scripted character for each class and faction starts at level 3 and plays toward
level 15: it takes quests, fights, loots, equips upgrades and hands quests in. Each quest it cannot finish, and each
place it gets stuck, is recorded with its cause. A round is twelve runs, one per lane. The release bar uses rounds with an eight-hour budget per
lane; rounds with a four-hour budget are regression checks for comparing builds and do not count toward the bar.
The runs play the Soldier path. The method and the results are on the [levelling tests](levelling.md) page, and each
run has a [report](test-reports/README.md).

**Automated test suites.** The server's test suites run against every change. A separate data check reads every quest
of the release zones and confirms that the server has everything each quest needs. A play-through then starts a test
character, takes it to each quest and plays the quest to the hand-in. The results are on the
[where we stand](status.md) page.

**Manual play.** The project owner plays the game in the real WildStar client on a test server to check quests, combat
and travel.

### What automation does not cover

The automated player sends the game's messages to the server directly. It skips the checks the real client makes before
it sends them: whether a character may talk to someone, click an object or use an ability. Automation also cannot judge
the client's behaviour, graphics, sound or how the game feels. Those are checked by people playing. A quest that a
scripted character finishes can still be blocked for a player, so please report anything that does not respond.

## Open known issues

Known issues are listed by kind. The counts for each kind are on the [where we stand](status.md) page.

* **Quests the automated player cannot finish.** Some are limits of the test player and some are faults in the game.
  A few quests in the early zones are in this group. See the [levelling tests](levelling.md) and
  [where we stand](status.md).
* **Quest content not yet placed in the world.** A character, creature or object that a quest needs is missing from the
  world. See [where we stand](status.md).
* **Objectives and spell effects the server does not run yet.** See [where we stand](status.md) and the
  [semantic registry](semantic-registry.md).
* **Behaviour of the real client.** Anything only the client shows is not yet covered by automation. See above.
* **Platforms not yet tested.** Steam Deck and Mac, as listed below.

## Platform status

| Platform | Status | Guide | Last verified |
|---|---|---|---|
| Windows | Supported | [Download page](/download#platform-windows) | 24 October 2026 |
| Linux | In testing: tested on Arch Linux with Intel graphics | [Linux client guide](linux-client.md) | 24 October 2026 |
| Steam Deck | Untested | [Steam Deck guide](steam-deck.md) | Not yet run |
| macOS | Untested | [macOS guide](macos.md) | Not yet run |

**Supported** means fully tested. **In testing** means the platform works on the configurations listed, and more reports
are wanted. **Untested** means the platform has not yet been run.

## Help us test

1. **Play, and report what you find.** In the game, use the Field Kit's Report a problem, or type `/c bug` in chat and
   follow the questions ([how reporting works](/help/reporting-bugs)). You can also open a
   [GitHub issue](https://github.com/jrimmer/bezgelor/issues).
2. **Test a platform.** If you have a Steam Deck, a Mac, or a Linux system other than Arch, follow its guide in the
   table above and report the result, including the steps that did not work.
3. **Retest.** A retest list for testers is not yet published.

A useful report says:

* where you were: the zone, and the quest or area name;
* what you did, step by step, and what you expected to happen;
* what happened instead, including any message the game showed;
* your faction, class and path, and your platform;
* whether it happens every time.
