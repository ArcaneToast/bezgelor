# Triage helper for player bug reports

`tools/triage/triage.sh` (or `mix bezgelor.bugs.triage`) lists the player-report beads that nobody
has looked at yet:

* each bead with its report: area, quest and the objective it is stuck at, what the player wrote,
  how much log and event context was captured, and the portal link to all of it;
* **likely duplicates grouped**: the same quest and stuck objective, the same ability, the same
  target creature;
* a **GUESS** flag where the report mentions something that `docs/community/wildstar-delta.md`
  lists as a guess (the quest's title, an objective id, the target's name, the ability). That is
  evidence, not a verdict: read the guess's basis, then decide whether the data or the
  expectation is wrong.

It decides nothing and runs no loop. The steps to follow (reproduce, then confirm, fix or
close with a reason, optionally a `Reply to player:` comment) are in
[docs/design/bug-reports.md](../../docs/design/bug-reports.md), "What staff do with a bead".

```
mix bezgelor.bugs.sync      # file beads for new reports, mirror statuses, mail the players
tools/triage/triage.sh      # what is waiting
tools/triage/triage.sh --all
```

The logic is `BezgelorWorld.BugReport.Triage` (tested in
`apps/bezgelor_world/test/bug_report/`).
