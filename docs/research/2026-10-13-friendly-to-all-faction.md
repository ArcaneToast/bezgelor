# The tutorial's Sim-Turret, and how the client reads factions

The New Player Experience stalled at "Interrupt the Sim-Turret, then destroy it"
(The Face of the Enemy: Exile 10518 objective 21288, Dominion 10524 objective
21316). The turret could not be hurt. This note gives the cause, the evidence
and the rule we now follow.

## Cause

Two separate checks refused every hit.

1. **Faction.** The Sim-Turret (Creature2 73494 Exile lane, 74862 Dominion
   lane) is faction 219, "Friendly To All". Its creature row says 219, and so do
   NexusForever's retail captures (`New Player Experience.sql`, Faction1 and
   Faction2 219). Faction2Relationship gives 219 a Beloved (10) row towards 165
   (Player, the parent of 166 Dominion and 167 Exiles) and 164 (NPC). We had
   ported NexusForever's `GetDispositionTo`, which reads the *target's* rows
   first. A player hitting the turret therefore came out "friendly", and the
   hit was refused. The tutorial's boss, the Virtual Eldan Defense Construct
   (73499), is faction 219 as well.
2. **Entity type.** The Exile lane's turrets spawn as EntityType 13 (AiTurret,
   from the capture). `Spell.Unit.attackable?/1` took only NonPlayer (0) and
   Player (20), following NexusForever, whose `AiTurretEntity` is not a unit.

The NPE end-to-end test passed only because it killed with
`Instance.damage_creature`, which skips both checks. The earlier fix "a creature
spawned without a faction takes its Creature2 faction" (`9129fec9`) is what made
the Dominion lane's turrets (research spawns without a faction) take 219. Before
that they fell back to the template's faction, which happened to be hostile.
The Exile lane's turrets, which carry 219 from the capture, were never
attackable.

## Evidence: the client's own rule

From the decompiled client (WildStar64.exe; addresses are VAs):

* `CFactionData::AddRelationship` (0x1407171f0) accepts only a row whose
  `factionId0` is the faction's own id, and keys the row by `factionId1`.
* `CFactionData::GetRelationshipRecord` (0x140717560) looks the key up in the
  faction's own rows, then in its parent's, and so on up.
* `CFactionTable::GetFactionLevel` (vtable 0x140b77da0 + 0x28, 0x140787760)
  first asks the player's reputation callback, if there is one. It then loops
  over the *other* faction and its ancestors, and for each asks
  GetRelationshipRecord on the unit's *own* faction, returning the row's
  `factionLevel` (+0xC). With no row it returns 10 when the other faction is the
  unit's own, and 5 otherwise.
* `CFactionTable::GetDisposition` (+0x30, 0x140787830): levels 0-2 are hostile,
  3-7 neutral and 8-10 friendly.
* `Unit::GetDispositionTo` (0x14045a950) asks the unit's faction table about
  the other unit's faction.
* The Lua `Unit:GetDispositionTo` (0x140654830) swaps the two units when the
  argument is the player. What the UI shows is therefore always the player's
  own view.

The players' factions (165, 166, 167) have rows only towards each other, their
own side's NPCs (170/171) and two outlaw factions (684, 709). So a player sees
219 as **neutral**: attackable. 219's own rows keep a Friendly To All unit from
ever attacking first. Quest2 has other kill objectives on faction 219
creatures: the "Exact Change 4.0" vending machine, the Silverscale Dreadnaught,
Firewalker Jarrok, Cubig Squared and Arsenax Severus.

## The rule now

* `Faction.client_level/3` and `client_disposition/3` port the client's
  function, the player's reputation included. The client's callback
  (0x1403cac00) looks the faction up in the reputation overrides, then in the
  reputation list the server sent; the first of the target and its ancestors
  with an amount gives the level on the ladder (0x1407a2a00). There is no
  default-standing table: with no amount the rows decide, and a new entry
  starts from the row level (0x140787690). The zones read each online
  character's amounts from `Progress.ReputationCache`, kept current by the
  character's tracker.
* `Faction.units_hostile?/2` decides whether one unit may hurt another. Between
  a player (or a player's pet) and a creature, in either direction, it uses the
  player's view: hostile means a hit lands, friendly means it doesn't, and
  neutral means it lands unless the creature is a service NPC (a quest giver or
  receiver, or a vendor). That last part is designed: the client would let the
  player try, but nothing says retail let quest givers of neutral local
  factions (Protostar, Lopp) be killed. Between creatures it keeps
  NexusForever's `target.CanAttack(caster)`. Creature aggression
  (`Zone.CreatureCombat`) keeps NexusForever's rule too, so a 219 unit still
  never starts a fight.
* Used by the damage check (`Spell.Caster`), hostile aura targets
  (`Spell.AuraEffects`), forced moves (`Spell.SupportEffects`), a pet's choice
  of target (`Zone.Pets`) and `!why` on a target (`Why.Target`). Heals keep
  NexusForever's rule (`SupportEffects.healable?/2`), so a neutral 219 unit can
  still be healed.
* AI turrets (EntityType 13) can be attacked, and once fighting they stay where
  they stand.

## Every NPE objective that needs a kill

| Objective | Creature | Faction | Exile player | Dominion player |
|---|---|---|---|---|
| 21286 / 21312 kill five | 73464 Virtual Battle Beast / 73465 Virtual Defense Dagun | 1441 / 1442 | neutral, attackable | neutral, attackable |
| 21288 / 21316 the turret | 73494 / 74862 Sim-Turret (type 13 in the Exile capture) | 219 | neutral (was friendly) | neutral (was friendly) |
| 21290 / 21317 kill three | 73492 Virtual Legionnaire / 73473 Virtual Elite Exile | 170 / 171 | hostile | hostile |
| 21296 / 21310 the construct | 73499 Virtual Eldan Defense Construct | 219 | neutral (was friendly) | neutral (was friendly) |

The mines (21287 and the rest) are activated, not attacked.

## Tests

* `test/faction_test.exs`: the client rule, `units_hostile?/2` both ways, pets,
  and creature against creature.
* `test/combat/friendly_to_all_test.exs`: a Warrior's real cast damages the
  Sim-Turret (EntityType 13, faction 219) and the construct, for both factions;
  a creature of the player's own side still takes nothing; a Protostar quest
  giver (13646) takes nothing at default reputation and can be hit at Reviled.
* `test/bezgelor_world/tutorial/npe_flow_test.exs`: every kill is the player's
  own cast. The Dominion run now plays its lane (Daguns, mines, turrets, Elite
  Exiles).
* `test/e2e/npe_session_test.exs`: over the wire, every kill is a
  ClientCastSpell. A new Dominion Novice run covers the opening and The Face of
  the Enemy.

## Open questions

* **Default reputation.** With no reputation amount, the client sees the "X
  Friendly" local factions (Lopp Friendly 363, Protostar 255, Naturalists 615
  and others) as neutral, nameplates included. Owner decision (2026-10-14):
  they start at peace. A player with no reputation with such a faction can't
  hurt its creatures (quest givers, vendors and the rest, a Protostar Bot
  included) and they can't hurt the player, until the reputation turns hostile.
  Every quest kill target stays fightable (`Faction.at_peace?/3`). Whether
  retail sent starting reputations for these factions is unknown; nothing in
  the client's tables gives one.
* **Ambient Friendly To All units (2026-10-22, report 26).** A Medic's Discharge
  at a yeti in Northern Wilds hit the Crash Survivor (11172, 219) beside it,
  which fought back; the owner reports the survivor as friendly and not
  attackable. 219 now counts as a local faction: only a 219 creature some
  content asks the player to kill (a quest, challenge or public event kill, a
  holdout's attackers: `Faction.kill_target?/1`) can be fought, which keeps every
  unit in the table above fightable. Still to check in the client: the Crash
  Survivor's nameplate colour, and whether the client lets a hostile ability
  target it.
* **The turret's mechanic is not built.** It should cast "Charging" (85469, an
  8 s cast) while immune to damage ("Turret Immune" 85474, SpellEffectImmunity
  to Damage). An interrupt applies "Moment of Opportunity" (85472), which
  removes the immunity for 15 s. Today the turret simply takes damage (#341).

## Client test checklist (#340)

1. As an Exile Novice in the tutorial, reach The Face of the Enemy. At the
   Sim-Turrets, target one: its nameplate should be neutral (the client's own
   rule), and Relentless Strikes should hit it and kill it. Both turrets
   complete objective 21288, then the legionnaires follow.
2. Do the same as a Dominion Novice (Artemis Zin's lane): Daguns, mines, the
   two Sim-Turrets (objective 21316), the Elite Exiles.
3. At the end of the simulation, fight the Virtual Eldan Defense Construct.
   Your hits land, and its telegraphs now hurt you.
4. Check that friendly NPCs stay unharmed: Dorian Walker and Artemis Zin
   (171/170) take no damage from your abilities.
