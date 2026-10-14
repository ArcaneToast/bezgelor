# Why can't I?

Can't take a quest? Can't hand one in? Can't hit that creature, or use that object, that ability,
that helmet? Type `!why`. It works out what you are asking about and tells you what the game knows.

The names in the examples below are only examples.

## With something targeted

Click the creature or character first, then type `!why`.

```
You:  (target a quest giver)  !why
Game: About Commander Durek (level 8):
      - 'Gearing Up': needs level 6 (you are level 4)
      - 'Back to Basics': finish 'Reporting for Duty' first
```

What it can tell you about a target:

- **A quest giver:** which of its quests you cannot take yet, and why. And any quest of yours that
  it receives but that you cannot hand in yet, with what is still to do.
- **A creature you cannot attack:** because it is friendly to your faction, or because it is running
  back to where it started (it is "evading") and cannot be hurt until it arrives.
- **Something you cannot use:** what the game is waiting for, such as a quest step.
- **A creature that dropped nothing for you:** whether the loot went to someone else because they hit
  it first. (The first player to hit a tough creature tags it, and only their group loots it.)

## With nothing targeted

Type `!why` on its own.

```
You:  !why
Game: Quests nearby you cannot take yet:
      1. 'Gearing Up': needs level 6 (you are level 4)
      2. 'Back to Basics': finish 'Reporting for Duty' first
      Quests you cannot hand in yet:
      3. 'Reporting for Duty': Kill 3 Yetis (1 of 3)
      Type !why <number> for more detail, or !why <quest name>.
```

`!why 3` then gives the whole answer for the third one.

## With a name

`!why` and the name of a quest, an ability, or an item you are carrying.

```
You:  !why Gearing Up
Game: You cannot take 'Gearing Up' because:
      - needs level 6 (you are level 4)

You:  !why Rapid Strike
Game: You cannot use Rapid Strike because:
      - it is not on your action bar; put it there in the abilities window

You:  !why Gauntlets of the Wilds
Game: You cannot use Gauntlets of the Wilds because:
      - needs level 12 (you are level 4)
```

It looks for a quest name first, then an ability of your class, then an item you carry. If
several match, it lists them and you pick with `!why 2`.

## "A condition we don't fully understand yet"

Quests, objects and abilities can have many kinds of requirements, and for some of them we do not
yet know what the original game meant. When that is the reason, `!why` says so instead of guessing:

> a condition we don't fully understand yet

If you know what it is, or you can do the thing in the original game, please tell us with
`!remember` ([how](remembering-the-original.md)).

## When nothing is wrong

If the game cannot see anything in your way, `!why` says that and suggests `!bug`:

```
Game: Nothing stops you from taking 'Gearing Up'. Talk to Commander Durek.
      If it still does not work, type !bug and tell us what you did.
```

That is exactly the kind of thing we want to hear about: [how to report a bug](reporting-bugs.md).

## Everything you can type

| Type | What it does |
|---|---|
| `!why` | Explains your target, or lists what is blocked nearby |
| `!why 2` | More about number 2 from the last answer |
| `!why` and a name | A quest, an ability of your class, or an item you carry |
| `!why help` | A short reminder |
