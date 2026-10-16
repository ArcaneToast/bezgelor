# Using a unit: when it counts, how often, and what the player sees

A review of ClientActivateUnitCast found four faults in how a quest unit's use
was credited. This note records the evidence and the rework.

## What was wrong

1. **Credit at the press, not at the success.** `Zone.Instance` credited the
   unit when the packet arrived and also started its activate spell. A cast
   that failed (cooldown, interrupted by moving) still credited, and each
   re-press credited again. Spells carrying QuestAdvanceObjective were not cast
   at all, to avoid a double credit.
2. **Once-per-unit covered only ActivateEntity (5).** VirtualCollect (32), the
   target-group checklists (14, 23), Unknown10 (10), GatherResource (21),
   SucceedCSI (12) and CSI (28) could be completed by pressing one unit N times.
   The record lived in the zone session and was lost on relog.
3. **A hidden unit came back.** `hide_spent_unit` destroyed the unit on the
   client, but the creature view sync re-added any in-range guid it did not
   know, within a second. Talk-to NPCs credited through `{:interact, 5}` were
   hidden too.
4. **The packet's cast id was dropped.** ClientActivateUnitCast carries
   `ClientSpellCastUniqueId` first (NexusForever model; the same field as
   ClientCastSpell), the id of the client's own spell object.

## Evidence from the tables

Every one of 8,658 creature activate spells (Creature2 `spell4IdActivate00..03`):
8,194 have a SpellEffect of type 7 (Activate) on the primary target
(`targetFlags` 2); 464 have none (effects 17, 26, 81 only). 169 of them target
"yourself or an ally" (Spell4TargetMechanic 4), so the selected target is the
caster, not the unit. Spell 42303 (a mine's Disarm) has Activate on the unit and
QuestAdvanceObjective on the caster for the same quest objective the activation
also credits. NexusForever has no handler for either effect.

## The rework

* **Credit on success.** The caster implements Activate (0x07): a player's spell
  landing it on a creature emits `{:unit_activated, player, unit}`, whoever cast
  it (the activate packet, a ClientSideInteraction answered yes, an item's
  ItemSpecial spell). A cast started from ClientActivateUnitCast also credits at
  its first execution when no Activate row named the unit (the 464 and the 169).
  Its QuestAdvanceObjective steps become `{:quest_advance_by_unit, ...}` and count
  the unit once. The activation request is not user-initiated (the global
  cooldown would queue three quick presses); a second press of the same unit
  replaces the cast in flight. The "don't cast quest spells" workaround and the
  `csi_succeeded` action are gone.
* **Once per unit per objective, kept in the quest.** `quest.used_units` holds
  `{objective_id, unit_key}`; the key is the Creature2 and rounded spawn position
  (guids change per instance). It is stored in `quests.progress` JSON, so it
  survives relog and zone change and ends with the quest.
* **Hidden for good.** The zone sends the connection `{:hide_creature, guid}`; it
  keeps a hidden set that `CreatureView.sync` honours. Only activations hide, and
  only when no unfinished objective of the player's log can still use the unit.
* **Cast id.** Passed through, so a refused cast answers the client's own spell
  object (ServerSpellCastResult).

## Open questions for the client

* Does the client expect ServerSpellConfirmCast (as for ClientCastSpell) for a
  successful activation cast, binding its own object to the server cast id? Today
  the player gets ServerSpellStart. A ClientSideInteraction must keep
  ServerSpellStart (it opens the window), so the answer may differ by cast method.
  This is the likely reason the client allows free re-presses.
* After a relog the spent units show again until pressed once more.

## Tests

`test/quest/unit_use_test.exs`, `test/spell/caster_test.exs` (activation casts),
`test/handler/item_use_handler_test.exs` (an item whose spell lands Activate).
