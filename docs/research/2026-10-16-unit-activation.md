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

## The player's animation: the unit's overrides (2026-10-20)

Owner report: arming the New Player Experience's Explosive Sim-Mines showed no
character animation. The mine's activate spell, Dismantle Explosive Mine (85452,
2 s), has no visual group of its own; the animation is the unit's: Creature2
73463/73667/73668 `spell4VisualGroupIdActivateSpell` 25146, whose primary caster
visual effect 2929 plays Emote_UseKneeling_Start / Loop / End (ModelSequence
1214/1215/5567). The client takes it only from a cast built with the unit's
overrides (WildStar64.exe):

* **The right-click** (0x14039c430) builds the activate spell with "use creature
  overrides" = 1 (+0x54 of the cast parameters), user initiated = 1 and the unit as
  primary target, casts it through the press path (0x1403988d0, which keeps the
  object pending with server id 0, as for ClientCastSpell, #393) and sends
  ClientActivateUnitCast {that object's id, the unit}.
* **The spell's set-up** (0x14053d1f0): when the primary target is a creature and
  the overrides bit is set, the cast time is 0x14054e340's - the unit's
  `activateSpellCastTime` when not 0 and the spell is one of its four activate
  spells, else the spell's - the cast bar text is the unit's activate text, and the
  visual group (+0x348, played by 0x140540c10) is the unit's
  `spell4VisualGroupIdActivateSpell` (the per-creature record of 0x1407a1680, built
  at 0x140561040 from Creature2: id, the four spells, cast time, text, the ranges,
  the visual group). Otherwise it is the spell's own (0 for 85452).
* **ServerSpellStart** carries the same bit last (unpack 0x140095110: +0x48 user
  initiated, +0x4C use creature overrides); its handler (0x1405a51a0) passes it and
  the primary target to the same set-up.

The server sent the player ServerSpellStart with the player as primary target and
the bit clear, so the player's object (its own stayed pending) had no visual. Of
the 8,463 Creature2 rows with an activate spell, 5,145 set an activate visual group
and 5,352 an activate cast time other than their spell's (most quest objects:
the instant 1817 with 2000 ms).

**Fix.** The cast of a unit's activate spell (`activate_unit` in the request):
ServerSpellConfirmCast to the player (the ClientActivateUnitCast's id, the unit as
primary target), binding and starting the client's own object; ServerSpellStart to
everyone else with the unit as primary target and the overrides bit set; the
server's cast takes the unit's `activateSpellCastTime` when set
(`Zone.ClientSideInteractions.activate_cast_time/3`). A ClientSideInteraction keeps
ServerSpellStart to the player (it opens the window; it now carries the bit too).
Oracle: the Start with the unit and the bit, read back at +0x18 and +0x4C
(`test/client_oracle/spell_packets_test.exs`); zone:
`test/bezgelor_world/tutorial/npe_mine_test.exs`.

## Open questions for the client

* Does a re-press of a unit in mid-cast still replace the cast now that the
  player's object is confirmed? (The client allowed free re-presses while its
  object stayed pending.)
* After a relog the spent units show again until pressed once more.

## Tests

`test/quest/unit_use_test.exs`, `test/spell/caster_test.exs` (activation casts),
`test/handler/item_use_handler_test.exs` (an item whose spell lands Activate).
