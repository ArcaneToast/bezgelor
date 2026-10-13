# Ground truth: what survives of retail WildStar

The WildStar client tells us what the game looked like and what the client expects from
a server. It does not tell us what the live servers *did*: how long a boss waited between
two abilities, how far a creature chased you, what a vendor sold, how often a boss dropped
a given item. Those rules lived on Carbine's servers, and no Wowhead-style database of
them was ever made. This page lists what still exists, how far each source can be trusted,
what it can settle for Bezgelor, and how you can help. The full inventory, with access
notes, is in [the research note](../research/2026-10-12-ground-truth-sources.md).

Everything here builds on work other people did while the game was live, and on the
[NexusForever](https://github.com/NexusForever/NexusForever) project, whose world
database is the only real server traffic we have. Thank you to all of them.

We store **no copies** of any of it: only citations and the specific facts a source
settles. Our data labels each piece as *reference* (a source says so), *derived*
(computed from client tables) or *guess* ([how that works](../design/provenance.md); what
is a guess is in the [WildStar delta](wildstar-delta.md)).

## The sources, from most to least useful to us

| Source | What it can settle | How far to trust it |
|---|---|---|
| **Jabbithole**, the crowd-sourced database (2014-2017); the site is down, Wayback Machine copies remain | Levels, health, ability lists, **vendor stock**, drop lists, quest and event objectives | Good for lists and numbers an addon could read. Its drop percentages are each item's share of recorded drops, **not** a per-kill rate |
| **The NexusForever world database** (retail captures, later edited) | Where creatures stood and faced, their stats, patrol routes | Strong for placement; says nothing about behaviour |
| **Dulfy's guides** (Wayback copies) | Boss health, interrupt counts, phase thresholds | Good for what it states; rarely gives cooldowns |
| **Official news and patch notes** | Intended rules, changes, "1-2 day" respawns | Authoritative on intent, thin on numbers |
| **The WildStar wikis** (Fandom) | Walkthroughs, ability descriptions | Mixed, written by players |
| **Addons** such as Catalog (boss loot lists, built from Jabbithole and WildHeap) | Which items a boss could drop | A derivative of the above |
| **Developer posts** (forums, Reddit) | Aggro, leash, threat, drop rules, if a developer said them | High if found; we have found none yet |
| **Video** | Cadence, kill times, telegraph durations | The best of all, **if a person reads it** |

We found no combat-log parsing site for WildStar.

## What we have checked so far

| Question | Result |
|---|---|
| Kraggar before Reloaded: level and health | Level 11 and 1,371,100 health with six abilities, per an archived Jabbithole page. Matches our entry |
| Kraggar respawn, group size | "1-2 days", balanced for 20 players (one to two tanks, two to three healers), per the official 2015-11-12 post. Matches |
| Stormtalon's phase thresholds (87%, 61% Static Wave; Eye of the Storm at 55%, 30%, 5% on veteran) | Dulfy's guide says the same ("roughly"). Matches |
| A vendor's stock | Retail Amylee Silverstand sold 16 level 10-11 armor items (Jabbithole); our generated list for her has 100 other items. **our generated vendor stock does not reproduce retail**; we are looking for a way to replace it ([#213](https://github.com/jrimmer/bezgelor/issues/213)) |
| Drop rates | Jabbithole shows which items a boss dropped, not how often a kill drops one. Our rates stay guesses |
| Boss ability cadences (Stormtalon, Blade-Wind, Kraggar) | No archived text gives them. They stay guesses |
| Creature aggro radius and leash | We found no archived statement. They stay guesses |

## What we have harvested

The first harvest turned the archived pages into a fact base the whole project can use: every fact is a number or a list with its
source (an archived page, with the snapshot time), the game version the source records, and the label *reference*. Nothing is copied
from the pages themselves. The facts are in `apps/bezgelor_data/priv/data/ground_truth/` and the tools that make and check them are in
`tools/ground_truth/` (a polite, resumable Wayback harvester, a parser, a reconciler). The pages are kept outside the repository.

[The reconciliation](ground-truth-reconciliation.md) compares our data with those facts, creature by creature, vendor by vendor and
quest by quest, and says for each whether we agree (*confirmed*), disagree (*contradicted*, both values shown), had nothing
(*filled*) or whether the sources are silent (*no source*). Three things it already shows:

* Two independent retail sources agree with each other and not with our health formula. The retail spawn captures in the NexusForever
  world database and the archived Jabbithole pages give the same health for the same creature at the same level, and the figure is
  higher than what the client tables give us for most open-world creatures below level 50.
* The archive keeps what each creature could cast. Ability lists (with spell ids) for creatures that have none in our data are now
  facts we can build on.
* Our vendor stock does not reproduce retail, and Jabbithole holds the real lists.

## How you can help

You do not need to code. A source and a number are enough.

* **Time a boss from your own footage.** Pick an ability in the
  [delta document](wildstar-delta.md) (for example Stormtalon's Lightning Strike or
  Kraggar's Pulverize), find it in a video, and note the video id (or your own capture), the
  mm:ss of two consecutive casts, the group size and the difficulty. Open an issue titled
  with the boss and ability and paste those. "About 20 seconds, from here at 12:41 to
  13:01" is enough. See [#219](https://github.com/jrimmer/bezgelor/issues/219) for the shortlist.
* **Answer a question from memory.** "How far could you stand from a level 20 creature
  before it noticed you?" "Did Kraggar's earthquake last about 8 seconds?" "What did this
  vendor sell?" Say how sure you are and whether you remember it or have a screenshot.
* **Share a capture or a screenshot** of a vendor window, a loot window, a boss health bar or
  a combat log, with the date and zone. We keep the fact, not the image, unless you say we may.
* **Point us at an archived page** (a forum thread with a developer reply, a guide, a patch
  note) that states a rule. A Wayback Machine link is perfect.
* **Tell us when we are wrong.** A correct citation that contradicts a guess is more
  valuable than agreement.

How to cite: give the source (URL or video id with a time), what it says, and the date if
you know it. We record it in the `basis` of the affected data and, where it clearly settles
the value, move that piece from *guess* to *reference*. Agents on this project cannot watch
video, so a person's reading of a timer is something we cannot get any other way.

## What we will do with it

Issues are open for deeper, polite harvests of each source:
[Jabbithole vendors](https://github.com/jrimmer/bezgelor/issues/213),
[the NexusForever world database](https://github.com/jrimmer/bezgelor/issues/214),
[Dulfy's guides](https://github.com/jrimmer/bezgelor/issues/215),
[official news and patch notes](https://github.com/jrimmer/bezgelor/issues/216),
[the Catalog addon](https://github.com/jrimmer/bezgelor/issues/217),
[developer statements](https://github.com/jrimmer/bezgelor/issues/218) and
[video timing questions](https://github.com/jrimmer/bezgelor/issues/219).
We use the Wayback Machine's public endpoints with pauses and single requests, respect
robots files and site terms, and do not copy third-party tables into the repository.
