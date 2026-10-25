# How far along is it?

Bezgelor is rebuilt from what survives of WildStar, and some parts are closer to the original than
others. Type `/c progress` to see how far along the place you are standing in is, and what we had to
guess about the creature you are looking at.

For what has been tested, what has not, and how to help test, see the [testing status](../community/testing-status.md) page.

## What it tells you

```
You:  /c progress
Game: You are in Northern Wilds: playable, and partly checked against the original.
      Target a boss or a creature to see what we guessed about it.
      Remember something different? /c remember <what you remember>
```

Target a boss, or fight one, and it adds the guesses behind it:

```
You:  (target Blade-Wind the Invoker)  /c progress
Game: You are in Stormtalon's Lair: checked against the original game.
      Blade-Wind the Invoker (your target): 4 things we guessed, and where it stands is a guess.
      - Lightning Strike: the circle follows a player about 2 s; cadence guess
      - Thunder Cross: rotation: 2 Lightning Strikes then 1 Thunder Cross in phase 2; cadence guess
      - Electrostatic Pulse: replaces Thunder Cross after the last Channeler; cadence guess
      - and 1 more.
      Remember something different? /c remember <what you remember>
```

### What the words mean

| What it says | What it means |
|---|---|
| Not built yet | The place is not there yet |
| Built, not yet played through | The creatures and quests are in, but no character has played it through yet |
| Playable from start to finish | A character can play it through, but we have not checked the details against the original |
| Playable, and partly checked against the original | A character can play it through, and some of it agrees with the original game |
| Faithful: every rule we could document is in | Every rule we could find is implemented, and the guesses are labelled |
| Faithful, and partly checked against the original | Every rule we could find is in, and some of it agrees with the original game |
| Checked against the original game | The parts we could check agree with the original game |

Where the words fall between two of these, they say the lower one. The full picture,
with the reasons behind every rating, is on the fidelity map
([docs/community/fidelity-map.md](../community/fidelity-map.md)).

### A guess is not a mistake

"We guessed" means the original game's number or place is not in anything we have, so we chose
one and wrote down why. It is the part of Bezgelor we most want your help with.

## If you remember it differently

That is what `/c remember` is for. Stand near it, say what you remember and the game records the
place, your target and the nearest boss ([how](remembering-the-original.md)).

## Everything you can type

| Type | What it does |
|---|---|
| `/c progress` | How far along this place is, and the guesses behind your target or the fight you are in |
| `/c progress help` | A short reminder |
