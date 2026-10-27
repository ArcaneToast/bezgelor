# Roadmap

Bezgelor is a fan-made server for WildStar. This page says what has been validated, what is being tested now and what comes next. Each milestone is a band of levels or a track of content. Select a milestone to read its progress, its checklist, the challenges it faces and how it is tested.

The checklist items have one of three states. **Validated** means the item has been tested to the level the project can check. **In progress** means part of it has been tested. **Untested** means no test has been run yet. The states are derived from the test reports and the fidelity map each time the page is built, so the page cannot run ahead of the evidence.

The release that is being prepared is version 1.0. Its milestone is reached when the release bar on the [testing status](testing-status.md) page is met. Until then it is shown as a release candidate in final verification.

Level 15 is not a cap. Everything in the game is open to play. The validated level is a statement about how far the game has been tested, to the best of the project's understanding, and it moves up as lanes and drills reach higher levels.

## How we test

Testing is done in layers. Each layer checks something the layers above it cannot.

### Classes and factions by level band

Levels 1 to 15 are tested in twelve lanes: each of the six classes on each of the two factions. A lane is a scripted character that starts at level 3 and plays toward level 15.

From level 15 upward the lanes vary class and faction only. Race does not change how a level is played once the start zones are left, so race is not varied above level 15. A race is drilled again only when a bug points at it.

### Races

Races are covered in levels 1 to 15 by the race lanes.

### Automated runs and drills

Levelling runs are played by a test character that sends the game's messages to a test server. Each run takes quests, fights, loots, equips upgrades and hands quests in, and each quest it cannot finish is recorded with its cause. A drill runs one level transition on its own, or several lanes at once, to check a specific change quickly. The method and results are on the [levelling tests](levelling.md) page.

Dungeons, adventures, expeditions, raids and world bosses are tested headless: a group of test characters enters the content over the wire, and the encounter simulator measures fights. Their levels are on the [instance testing](instance-testing.md) page.

### Human play

Automation cannot judge feel, readability, graphics or sound. Those are checked by people playing the real client on a test server. Reports from players are how the project learns what automation misses; see [how to help test](testing-status.md#help-us-test).

## Release and maintenance

Production updates are applied in announced maintenance windows, and the windows are announced in advance. The testing server is updated whenever convenient, without a window.

PvE comes first. PvP is developed in parallel, on its own track of the roadmap.
