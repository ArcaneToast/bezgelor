# Creature max health: the eras of the sources and the missing Stamina term (#229, #230)

Bezgelor targets the final live game (after Reloaded and free-to-play), which is the build of our client. This note covers
three things: the era of each retail source, why our creature health was about 20% low, and what changed as a result.

## Eras

* **NexusForever world database (retail captures): final live era.** Every starting zone has a Protostar Store
  Consultant (Creature2 73334), and every levelling zone has a zone envoy (75298-75314). Algoroc and Deradune have a Redmoon
  Recruiter, and Thayd has an Arcterra Emissary (75993). The highest captured ids are at the top of the final
  Creature2 range (75999). There are no dungeon or raid captures.
* **Jabbithole:** before Reloaded. Each fact keeps the page's version tag: Drop 5 (1,972 facts), Drop 4 (110),
  launch (26), Drop 3 (14), open beta (6) and "live" (8).
* **Dulfy:** July 2014 (launch). **Fandom wiki boss pages:** mostly launch.

The captures (final era) and Jabbithole (Drop 5) agreed with each other and not with us. Under the rule (late-era
evidence that agrees with older evidence means our formula is wrong), the formula was at fault.

## The formula

`max health = BaseHealth' + 14 x Stamina'`, where `X'` is the creature's Creature2OverrideProperties value. The
value is used as it stands, with no multipliers. Without an override, `X'` is CreatureLevel[level] x archetype x difficulty x tier.

* Against the captures, it matches 8,616 of 8,734 (creature, level) pairs, 8,598 of them to the integer. The old
  formula matched 60. The remaining 118 are creatures captured hurt or scripted below full health.
* Solving for the per-point factor over 9,058 captures gives 14.00 at every level from 1 to 60. GameFormula has no 14.0.
* The client never computes a creature's max health. `GetProperty` (0x140466a70) is never called with BaseHealth (7)
  as a constant, and it is called with Stamina (40) only by the effect-value stat part. The client shows the BaseHealth
  property that the server sends, so there is no client function to run a differential against.
* Overrides replace the default rather than being multiplied: 132 of 155 captured overridden creatures match that
  way, and 38 match when the override is multiplied.
* Against the archive:
  * all Jabbithole open-world pages but 4 match;
  * 45 of the 53 raid figures match exactly;
  * the normal health of Stormtalon (225,000), Blade-Wind (117,590) and Aethros (137,250) matches;
  * the wiki's launch figures for Thunderfoot, Octog and Mordechai match.
* Where older instance pages differ, the final build's override rows are higher. Blade-Wind's Drop 5 veteran page
  reads 1,000,014, which is a 1,000,000 override plus 14 x a Stamina override of 1. The final row is 1,150,000.

## What changed

* `BezgelorWorld.CreatureProperties` adds the Stamina term and reads `Creature2OverrideProperties.json`
  (Store `:creature_overrides`). Only properties 7 and 40 are honoured so far; #240 covers the others.
* Kel Voreth, Skullcano and Sanctuary of the Swordmaiden lose their guessed health tunings, so the formula applies.
  Stormtalon's Lair veteran does the same. Stormtalon's Lair normal stays sim-tuned.
* Raid and world-boss `est_max_health` values are refreshed (`tools/ground_truth/apply_facts.py`). Archived figures
  that disagree are kept as `older_era_health`.
* The reconciliation now confirms 2,240 of 2,255 captured creatures (25 before), and 224 of 330 archive health
  facts (19 before).
* Semantic registry: `apps/bezgelor_data/priv/semantics/creature_properties.json`.

## Balance

* **Stormtalon's Lair simulator** (`docs/community/test-reports/stormtalons-lair-sim-2026-10-13-health.md`):
  * The normal bosses are tuned, and the adds in their fights keep their health, so the correction does not move
    them. Kill times: Blade-Wind 2:23 and 2:19, Stormtalon 2:53 and 5:04, minibosses 1:08 to 1:44. No tuning change.
  * Aethros stalls at 25% after a wipe (#253).
* **Kraggar:** his health rises from 14,264,587 to 16,781,287 (+17.6%). The simulator has not been rerun at the new
  health (#254).
* **Day-one levelling:** open-world creatures now have more health. At the same damage, kills take about 1.37 times as
  long at levels 1-10, about 1.25 times at 11-20 and about 1.18 times at 21-30. Combat is only part of a quest's time,
  so the levelling pace slows by less than that. The spell-effect value fixes changed player damage as well, so the next
  day-one run will show the combined effect. It has not been run for this change.

## Client test checklist

As Exile Warrior "Tester", level 3, Northern Wilds:

1. Target any hostile creature near the starting camp. Its maximum health should be about 37% higher than before
   the change.
2. `!teleport location` to Algoroc and target Amylee Silverstand (312, level 8). Her max health should be 2,372, the
   retail capture (it was 1,859 before).
3. `!character level 20`, enter Stormtalon's Lair (normal) and target Blade-Wind before the pull. He shows 117,600 (his
   tuning). Do the same with Stormtalon: 650,000 (tuning).
4. `!creature attack` a creature and check that kills still feel reasonable at level 3 (they take somewhat longer than
   before).
