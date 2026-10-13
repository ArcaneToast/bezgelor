# Player bug reports: notes and client test

Design: [docs/design/bug-reports.md](../design/bug-reports.md). Values chosen:
[docs/design/designed-values.md](../design/designed-values.md), "Player bug reports".

## What was built

* `br` (beads_rust 0.7.4) set up in the repository: prefix `bz`, `.beads/issues.jsonl` committed,
  the workflow added to `AGENTS.md` by `br agents --add`.
* Two ways to report in the game: the guided `!bug` chat conversation, and the client's own
  Report a Bug window (`ClientReportBug`, decoded from the client).
* One report = one Postgres row (`bug_reports`) with the captured context; a sync job files a bead
  for it, mirrors the bead's status back and mails the player when staff decide.
* `mix bezgelor.bugs.sync`, `mix bezgelor.bugs.triage` (`tools/triage/triage.sh`).
* Portal: `/admin/bug-reports` (permission `bugs.view`, audited) and "My bug reports" on the
  player's dashboard.

## Findings about the client

* The Report a Bug window is the addon `ErrorDialog` (form `ReportBugDialog`). Its Report button
  calls `GameLib.ReportBug(subcategoryId, unit, questId, text)`; the message is `ClientReportBug`
  (0x0830): subcategory 16 bits, unit 32, quest 32, then a wide string (limit 500 characters).
* The categories are the client tables `BugCategory` (10) and `BugSubcategory` (38). The full list
  is in `BezgelorWorld.BugReport.Categories`.
* `ClientIncidentReport` (0x06C5) is **not** a bug report: it is the Report Player window
  (spam, bot, cheat, AFK). The player's "ignore this player" check box is sent in the same message
  and the client leaves adding the ignore to the server. Decoded; logged and put on the event
  stream (`player.reported`). Acting on the ignore bit is a follow-up.
* Neither message has a server answer in the client's message table: the client closes the window
  by itself. So there is nothing to oracle-test; the readers are tested against the layouts the
  pack functions write, and the chat lines we send are the existing, oracle-checked `ServerChat`.
* Not yet seen on the wire: which of the two 32-bit fields is the unit and which is the quest
  (the handler follows the Lua argument order and swaps them if the "quest" is no quest id).

## Client test (for the project owner)

You play as Exile Warrior "Tester", level 3, Northern Wilds. Nothing here needs a command line
except step 12. Type each line in the chat window of the game and press Enter. The server answers
in the chat window as system lines.

1. Enter the world as Tester. Walk to Commander Durek and accept the quest **Reporting for Duty**
   (so you have a quest to report on).
2. Type `!bug` and press Enter. You should see: "Let's report a problem. Which part of the game is
   it about?" and a list from `1. Quest` to `8. Something else`.
3. Type `!bug 1`. You should see your quest by name: `1. Reporting for Duty` and `0. None of these`.
4. Type `!bug 1`. You should see "What went wrong?" with four choices.
5. Type `!bug 1` ("An objective didn't count"). You should be asked to describe it in your own
   words.
6. Type `!bug I killed a yeti but the tracker did not move`. You should see "Here is your report"
   with the quest name, the problem and your words, and "The developers will read it. Send it?".
7. Type `!bug yes`. You should see "Thank you! Your report (number N) was sent to the developers."
   Write the number down.
8. Type `!bug status`. You should see your report with the quest name and "received" or "with the
   developers".
9. Try the other ways out: type `!bug`, then `!bug cancel`. You should see "Okay, I stopped.
   Nothing was sent." Type `!bug 2` after a new `!bug` to see your recent abilities and your
   target (cast one or two abilities on a target first).
10. Type `!bug there is a wall in the way` straight away (no number). It should say it kept your
    words and ask which part of the game; answer `!bug 8`, then `!bug yes`. Try sending two
    reports within half a minute: the second should be politely refused ("Please wait a little").
11. Open the **Report a Bug** window from the Interface menu (the menu you get from the bottom-right
    or the escape menu; the entry is called "Report a Bug"). Pick category **Quest**, sub-category
    **Cannot complete**, pick **Reporting for Duty** in the quest list, type a sentence, press
    **Report**. You should see "Thank you! Your report (number N) was sent..." in the chat
    window. (If the window shows nothing happening, that is a finding: tell us.) Also try
    clicking a creature before opening the window; the window shows its name next to "Unit".
12. On the server machine, in the repository folder, run `mix bezgelor.bugs.sync` (the dev
    server also does this by itself every five minutes). Then run `br list --label player-report`.
    You should see one bead for each report you sent, titled like
    `[report 12] Quest Reporting for Duty: an objective did not count`.
13. Open the portal (http://localhost:4000), log in, and look at the **Dashboard**: under "My bug
    reports" you should see your reports with "with the developers". As an admin, open
    **Admin, Social, Bug Reports**: click a report to see the quest, its objectives, your recent
    casts, and the server log lines.
14. Close a bead as if you fixed it: `br close <bead id> --reason "Fixed: test"`, then run
    `mix bezgelor.bugs.sync` again. In the game, open a mailbox (or relog): you should have a mail
    from "Game Master" titled "Fixed: thank you". `!bug status` should now say "fixed".

What to tell us: anything in steps 2 to 14 that differs, and for step 11 especially whether the
quest you picked shows up as the report's quest in the portal (that tells us which of two numbers
in the client's message is the quest).

## Open questions and follow-ups

* Which of the two 32-bit fields of `ClientReportBug` is the quest (step 11 settles it).
* `ClientIncidentReport`: acting on the "ignore" bit, a moderation queue, and the reason/source
  numbers (from the Lua enum order, unchecked).
* Beads and the committed JSONL: the dev server's sync changes `.beads/issues.jsonl` while it
  runs; someone has to commit it.
