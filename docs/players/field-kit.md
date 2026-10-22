# The Bezgelor Field Kit

The Field Kit is a small add-on for your game client. It puts bug reporting in a window: a few
clicks instead of typed questions. Testers also get a panel to set up quests for testing.

You don't need it to play or to report bugs. Everything it does, you can also do by typing
commands in chat ([typing commands](typing-commands.md)). It is just quicker.

## Install it

1. **Download** the Field Kit: [BezgelorFieldKit.zip](/downloads/field-kit.zip).
2. **Find your add-ons folder.** Press the Windows key and R together, type
   `%APPDATA%\NCSOFT\WildStar` and press Enter. A folder opens. If there is no folder called
   `Addons` in it, make one (right-click, New, Folder, and name it `Addons`).
3. **Unzip** the download into that `Addons` folder. You should end up with
   `Addons\BezgelorFieldKit`, with a file called `toc.xml` inside it. (If you see
   `BezgelorFieldKit\BezgelorFieldKit`, move the inner folder up one level.)
4. **Start the game.** On the character select screen, open **Addons** and check that
   *BezgelorFieldKit* is ticked. If the game lists it as out of date, tick **Load out of date
   addons**.
5. **Log in** with a character.

To remove it, delete the `BezgelorFieldKit` folder.

## Open it

Any of these:

- the **Interface Menu** (the button at the bottom of your screen): *Bezgelor Field Kit*;
- type `/fk` in chat and press Enter (`/fk bug` goes straight to the bug report);
- press **Ctrl+Shift+F**. To use another letter, type `/fk key` and the letter, for example
  `/fk key j`.

The line at the bottom of the window says whether the Field Kit is connected to the server.

## Report a bug

The **Report a bug** page asks four short things:

1. **What it is about**: a quest, combat, an item, a character in the world, and so on.
2. **The details.** For a quest, your tracked quest is already picked; check it and say what
   went wrong. For combat, pick the ability from the ones you used last. For a creature or
   character, the Field Kit takes your target, or press **Pick in the world** and click on it.
3. **What happened**, in your own words (up to 500 characters).
4. **A last look** at what will be sent. Press **Send**.

The window shows your report's number. **My reports** lists your recent reports and what became
of them, and when a report's status changes while you are playing, the Field Kit tells you.

It is the same report as `/c bug` ([reporting a bug](reporting-bugs.md)): the server adds where
you are, your quest, your target and what you did last, and the same limits apply (a short wait
between reports, and a limit per hour).

If the Field Kit can't reach the server, the bottom line says so, and your report goes through the
game's own Report a Bug message instead. It still reaches us.

## For testers

Testers (accounts the server lets use test commands) also see a **Tester** page. Other players
don't see it, and the server refuses its requests from them anyway.

- **Quest:** type a quest id and press **Look up**, or press **From my log** and pick one. The
  card shows its title, level, the level it needs, its zone and who gives it.
- **Steps:** tick what you need: reset it first, raise your level (empty box: the level the quest
  needs), complete the quests before it, give you the quest, and go to its giver or its next step.
  Press **Set it up**: the steps run in that order, and each one reports how it went. A step that
  fails stops the rest.
- **Recent setups** remembers your last few setups on your own computer. Click one to fill the
  page in again. Nothing is stored on the server.
- **Quick actions:** ask *why* about your target, kill your target, revive yourself, go to the next
  step, go to a creature by its id, set your level.

Each of these is a command you can type too:

| In the Field Kit | Typed |
|---|---|
| Look up | `/c quest info 3480` |
| Set it up | `/c quest setup 3480 reset level add go` (any of `reset`, `level` or `level 12`, `prep` or `add`, `go` or `next`) |
| Why? | `/c why <name>` |
| Kill target | `/c loot pinata kill` |
| Revive me | `/c death revive` |
| Next step | `/c tp next` |
| Go to NPC | `/c tp npc <creature id>` |
| Set level | `/c character level <level>` |
| My reports | `/c bug status` |

## Something wrong?

- **The window doesn't open:** check that the add-on is ticked at character select, and that the
  folder is `Addons\BezgelorFieldKit` with `toc.xml` in it.
- **"Not connected":** press **Retry**, or type `/fk retry`. The server may be restarting.
- **"Needs an update":** download the Field Kit again from this page.
