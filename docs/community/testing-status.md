# Testing status

Release 1.0 is intended to be a solid levels 1 to 15 experience for both factions and all six classes.
This page states how far that has been tested, the bar the release must meet, and how to help. The figures are rebuilt
from the published test reports each time they change.

<!-- testing-status:generated:start -->

Strict runs of the current bot, one per lane, with a time budget of 4 h per lane. The newest run is dated 24 October 2026.

**State:** 0 of 12 lanes reached level 15 in the latest round, dated 24 October 2026. The release bar is not yet met.

### The release bar for 1.0

**Levelling.** Every one of the 12 levelling lanes (6 classes on 2 factions) reaches level 15 in the strict 4 h automated run. A lane that does not is acceptable only when each miss is attributed, with evidence, to the test bot, the test hosts or the time budget rather than the game.

**Where it stands:** 0 of 12 lanes reached level 15. Not met. The published reports do not yet attribute the 12 lanes that stopped below level 15 to the test bot, the test hosts or the time budget.

**Open priority-one bugs.** No open priority-one server bug.

**Where it stands:** not yet recorded on this page.

**Manual retest.** The project owner's manual client retest of quests, combat and travel is clean.

**Where it stands:** not yet recorded on this page.

### Lanes in the latest round

| Class | Faction | Result | Time to 15 | Blockers recorded | Report |
|---|---|---|---:|---:|---|
| Warrior | Exile | stopped at level 11 | — | 11 | [report](test-reports/day-one-warrior-strict-2026-10-24-exile-human-4h-bot9.md) |
| Warrior | Dominion | stopped at level 11 | — | 5 | [report](test-reports/day-one-warrior-strict-2026-10-24-dominion-human-4h-bot9.md) |
| Engineer | Exile | stopped at level 10 | — | 18 | [report](test-reports/day-one-engineer-strict-2026-10-24-exile-human-4h-bot9.md) |
| Engineer | Dominion | stopped at level 12 | — | 8 | [report](test-reports/day-one-engineer-strict-2026-10-24-dominion-human-4h-bot9.md) |
| Esper | Exile | stopped at level 11 | — | 24 | [report](test-reports/day-one-esper-strict-2026-10-24-exile-human-4h-bot9.md) |
| Esper | Dominion | stopped at level 12 | — | 11 | [report](test-reports/day-one-esper-strict-2026-10-24-dominion-human-4h-bot9.md) |
| Medic | Exile | stopped at level 12 | — | 24 | [report](test-reports/day-one-medic-strict-2026-10-24-exile-human-4h-bot9.md) |
| Medic | Dominion | stopped at level 12 | — | 9 | [report](test-reports/day-one-medic-strict-2026-10-24-dominion-human-4h-bot9.md) |
| Spellslinger | Exile | stopped at level 10 | — | 24 | [report](test-reports/day-one-spellslinger-strict-2026-10-24-exile-human-4h-bot9.md) |
| Spellslinger | Dominion | stopped at level 10 | — | 14 | [report](test-reports/day-one-spellslinger-strict-2026-10-24-dominion-human-4h-bot9.md) |
| Stalker | Exile | stopped at level 11 | — | 17 | [report](test-reports/day-one-stalker-strict-2026-10-24-exile-human-4h-bot9.md) |
| Stalker | Dominion | stopped at level 12 | — | 6 | [report](test-reports/day-one-stalker-strict-2026-10-24-dominion-human-4h-bot9b.md) |

<!-- testing-status:generated:end -->

## How the game is tested

Three kinds of testing feed this page.

**Automated levelling runs.** A scripted character for each class and faction starts at level 3 and plays toward
level 15: it takes quests, fights, loots, equips upgrades and hands quests in. Each quest it cannot finish, and each
place it gets stuck, is recorded with its cause. A round is twelve runs, one per lane, with a four-hour budget each.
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
| Windows | Supported | [Download page](/download#platform-windows) | Not yet recorded |
| Linux | In testing: tested on Arch Linux with Intel graphics | [Linux client guide](linux-client.md) | Not yet recorded |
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
