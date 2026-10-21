# Quest abilities: where a SpellSuccess objective's spell comes from

The strict day-one runs reported four quests whose spell objective could not be tried because the
objective's spell "is never granted" (blocker `spell_not_known`, issue #178, bez-wts): Moodoo Voodoo (6667,
Spell4 46291), Unnatural Selection (6918, Spell4 38224), A Freebot Puzzle (3915, Spell4 25306) and Composing
a Toxoid (6624, Spell4 34435). This note says what the client tables link to each of these spells, how many
level 1-15 quests share each link, and why the four were reported.

## The links in the client tables

A SpellSuccess objective (QuestObjective type 11, 13, 35 or 36) names the Spell4 the player must cast in
`data`. Quest2 has no spell column. The links looked for, per objective spell: an Item2 whose ItemSpecial
(`itemSpecialId00`) casts it on use (`spell4IdOnActivate`); a Creature2 activate spell
(`spell4IdActivate00..03`); an ActionBarShortcutSet entry (`objectId00..11`) and the spells whose ActionBarSet
effect (Spell4Effects type 0x17) applies that set; an AddSpell effect (0x39); a Proxy-family effect (0x13,
0x19, 0x1A, 0x5E, 0x60) that casts it from another spell; and a class ability (SpellLevel). The quests are
the 1-15 scope of the coverage sweep (`BezgelorWorld.Sweep.Scope`, the quest list of
`coverage-audit-2026-10-17.json`): 22 quests with 28 SpellSuccess objectives.

| Link | Objectives (quests) | Examples | Provenance |
|---|---|---|---|
| None: no table names the spell, nor a spell that casts it | 19 (14) | 6660's four steps, 6667 "Construct the Moodie Fear Fetish" (34608), 6918's three feedings (38224, 38222, 38223), 6624 "Inject ... with the Bloodbane Toxoid" (34435), 6674, 6805 | reference (absence) |
| The child of a Proxy whose parent nothing grants | 3 (3) | 6667 10488: 46291 "Moodie Fear Proxy Effect" is cast by 34610 "Fear Fetish Mojo" (Spell4Effects 108390, Proxy); 6904 12798: 39992 by 39991; 6975 12855: 69964 by 36528 | reference |
| A quest item: Item2 with `quest2IdActivationRequired` = the quest, whose ItemSpecial casts the spell | 2 (2) | 3915 5197: Item2 7117, 7118, 7119, 7331, 12052 (ItemSpecial 4099, 4100, 4101, 4152, 4168, all "Rebuild Helix", `spell4IdOnActivate` 25306; 7118, 7119 and 7331 also `questObjectiveActivationRequired` 3, the index of 5197); 3651 4718: Item2 6883 (ItemSpecial 3907, 23229) | reference |
| An ActionBarShortcutSet applied by a spell's ActionBarSet effect | 3 (3) | 6903 12847: 36328 in set 327, applied by 36487; 7023 12879: 36715 in set 333, by 36424; 7618 13884: 40471 in set 355, by 40446, 40467 and 40526 | reference |
| An item not gated to the quest | 1 (1) | 6334 9698: 30193 is cast by Item2 13385 (ItemSpecial 4572) | reference |

Six of the objectives also have a virtual item that their quest pushes, flagged for that objective
(Quest2 `virtualItemIdPushed0N`, with `virtualItemPushedObjectiveFlagsEnum0N` a bit mask of objective indexes:
6667's 0xFFFFFF88 has bit 3 set, objective 10488): 6667 10488 "Fear Fetish" (840), 6624 10297 "Bloodbane
Toxoid" (911), 6903 12847 (250), 6904 12798 (837), 6975 12855 (238), 8825 15851 (832). The three Proxy
children are among them. Reading the mask as objective indexes is derived (the set bits match the
objectives the item's name describes); what the client does with the item was not read.

Across every quest (not only 1-15) there are 140 SpellSuccess objectives with 120 distinct spells: 93 have
no link, 31 are cast by an item (5 of them gated to the quest itself), 6 are Proxy children, 6 are in an
ActionBarShortcutSet and 4 are a unit's activate spell.

The client's own link is the quest tracker: ServerQuestSpellShortcut (0x0176), whose handler (0x1403b9fb0)
files the spell under (spell, reason, source) and draws the "Use quest ability" button
(`BezgelorWorld.Quest.Abilities`). We put every unfinished SpellSuccess objective's spell there, whatever
its link (a design, `docs/design/designed-values.md`, "Quest abilities"), so all 28 are granted. One
inference is acted on and one is not:

* For a Proxy child the retail button was the parent (34610 "Fear Fetish Mojo", whose Spell4Base
  20580 has `targetGroupIdAoeGroup` 9131, objective 10488's own TargetGroup): derived. The parent holds the
  caster's visual (Spell4VisualGroup 9688: an EyeGlow on the caster, cast time 0, Spell4Telegraph 11182 a 5 m
  circle round the caster) and its Proxy (Spell4Effects 108390, `dataBits04` 5, the objective's count) casts the
  child (46291: the Moodie's fear, 10 s) on each target hit. Casting the child by itself showed nothing on the
  caster, which the owner reported ("nothing visually occurs ... my character's not doing anything"). So when
  the objective's spell is the child of a Proxy and no ItemSpecial casts the parent, the tracker carries the
  parent (`BezgelorWorld.Quest.Abilities.tracked_spell/1`, from the Spell4Effects rows, not from ids); the
  child's SpellSuccess, cast through the Proxy for each target, still credits one per target. This is
  the case for 6 objectives of 6 quests: 6667 10488, 6904 12798, 6975 12855 (this section), and 6585 10231
  (34169 by 34168), 7829 14174 and 7830 14201 (40941 by 40940).
* For a quest item the retail way was the item (it is given on accept here when nothing else supplies it,
  `BezgelorData.Store.quest_activation_items/1`); the tracker button is an extra.

## Why the four were reported

The server put all four on the tracker. The blockers came from the bot:

* **Moodoo Voodoo (6667), still on main.** In round 3 (commit 9aae214e) every Exile run reported 10488
  ("Use the Fear Fetish") as never granted. "Construct the Moodie Fear Fetish" (34608) is a
  ClientSideInteraction cast (Spell4Base 20578 castMethod 5): the server credits it only when the client
  answers the window. The bot answered while handling the packets of its last pump, so the credit, and the
  ServerQuestSpellShortcut for 46291 sent in the same burst, came after that pump. The bot reads its quest
  log from the store, which already showed 10487 done, and its tracker from packets, which it had not read:
  three tries at 10488 without a pump between them, three `spell_not_known`, the objective given up. The bot
  now pumps (up to 3 s) for the shortcut before calling a spell unknown.
* **Unnatural Selection (6918), not on main.** In round 1 (spellslinger and warrior Dominion) "Collect
  Spotted Splorg" (13074) stuck at 7 of 10 and was given up; "Feed Chick Veggie Mash" (13076) is sequential
  (flags 0x02), so it never became workable and its shortcut was never sent, which is right. The bot now
  leaves a quest whose next step waits on a given-up one, with a note, instead of reporting an ability never
  granted. Rounds 2 and 3 completed the quest in every Dominion run.
* **A Freebot Puzzle (3915) and Composing a Toxoid (6624).** Neither was `spell_not_known`: both are
  `objective_stuck` (the cast was made and did not count) in some runs (3915: round 1 engineer, round 2 esper,
  round 3 medic; 6624: stalker in rounds 1 and 2, medic in round 3) and completed in the others. That is not
  a grant problem.

## Tests

`apps/bezgelor_world/test/quest/quest_ability_links_test.exs`: per link, with the quests above, the shortcut
appears when the objective opens, a cast credits it, and it goes when the objective is done or the quest is
abandoned; in a zone, the answer to the Fetish's window credits the step and sends the Fear Fetish shortcut
after the objective update (checked by the client's parser when the oracle is present); and
`BezgelorWorld.DayOne.Knowledge.waits_on/3` names the step a sequential objective waits for.

## Checking it in game

An Exile character: `/c character level 8`, then in Celestion `/c teleport transmat Woodhaven` (the nearest
terminal, about 700 m away) or `/c teleport location 23947` (Darkloam Hollow, the collections' marker), and
take Moodoo Voodoo (6667) from Laveka (30526). Collect the bones and the shadowroot, use "Construct the
Moodie Fear Fetish" from the tracker and answer its window: the tracker should then show the "Use quest
ability" button for "Use the Fear Fetish", and casting it near the Moodies should count. A Dominion character
at level 10 in Ellevar (`/c teleport location 26656`, the collections' marker) can take Unnatural Selection
(6918) to see the feeding steps' buttons appear one at a time, after the talk.
