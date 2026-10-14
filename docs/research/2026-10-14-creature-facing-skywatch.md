# Creature facing (Thayd) and the Stormwing Striker in Skywatch

Two findings from the 2026-10-14 client test.

## 1. "All the NPCs in Thayd are facing the same way, north"

**Cause.** The retail captures (NexusForever's world database, `creature_spawns.json`)
carry each spawn's rotation (yaw, pitch, roll in radians, yaw first): 15,683 of
20,389 spawns in world 22 and 17,634 of 22,905 in world 51 have a non-zero one.
`ServerEntityCreate.from_creature/1` sends the creature entity's `rotation` in
its SetRotation command, as NexusForever does. The loader
(`Zone.Creatures.spawn_creature_from_def/2`) never put the spawn's rotation on
the entity, so every static creature was built with `{0, 0, 0}` and sent that:
all north. Only `spawn_dynamic/2` (script spawns) copied a rotation, and only
when it was a tuple. Designed spawns, instance spawns and housing props already
carry a rotation in their spawn definitions and were affected the same way
(housing props set it on the packet themselves).

**Fix.**
* `spawn_creature_from_def/2` sets `entity.rotation` from the spawn definition
  (a list in the static data, a tuple from scripts, north if absent), so
  captured, designed, instance and script spawns all arrive facing their
  direction. `spawn_dynamic/2` no longer needs its own copy.
* A creature that stands where it was put turns back to its captured facing
  when it gets home from a fight (`CreatureCombat.arrive/2`, a blended
  SetRotation after the stop commands) and when it respawns
  (`Creatures.respawn/2`). Before, it kept facing the last player it had fought
  (SetRotationFaceUnit). Patrolling and wandering creatures face where they walk
  and are not turned (`CreatureCombat.facing_commands/2`).
* New `CreatureMovement.face_commands/2`.

**Tests** (`apps/bezgelor_world/test/bezgelor_world/zone/creature_facing_test.exs`,
`:client_oracle`): six Thayd NPCs by capture id (Thayd Guardsman 322, Thayd
Warbot Guard 931, two Pilgrims 1765 and 1777, Apprentice Chronicler 1758,
Protostar Housing Representative 1048): the rotation read back from the
ServerEntityCreate bytes equals the capture, and the client's parser accepts the
packet; every creature spawn within 120 units of Thayd's Transmat Terminal does
the same, and they face more than 20 different directions; a script spawn keeps
its yaw; the turn-back command and its encoding.

**Not changed.** The server-side rotation stays the spawn's while the client
turns the creature to face its target (a creature's telegraph direction still
isn't its facing at the target; that was already the case with every creature
at north).

## 2. A hostile creature attacks the player in Skywatch

**What spawns there.** World 51, around (5778, -868, -2556), 45 m from the
Transmat Terminal. Within 150 m exactly one creature is hostile to Exile
(`Faction.disposition(f, 167)`): spawn 4019, **Stormwing Striker** (Creature2
23679, faction 278 Stormwing, level 21, 300 s respawn) at (5744, -866, -2526),
two metres from the **Holographic Data Transmitter** (23682, the "teleporter
looking thing") and the **XAS Researcher** (23681, Exile), with Supplier
Merribell (19596, faction 480, not hostile) ten metres off. The other two
hostile creatures (faction 574, spawns 110 and 119 m away) are the Falkrin of
the outpost's edge and are not near the NPCs. Our creature AI aggroed on any
hostile-faction creature in range, so the Striker attacked.

**What the data says about it.**
* Faction 278 is hostile to Exile in the faction tables, and the capture has
  it with that faction, so this is not a wrong faction in our data.
* Creature2 gives it `prerequisiteIdVisibility` 26701 = quest 4733 "Skywatch
  Must Hold" in state 0 (not taken), the same gate as the XAS Researcher. The
  client shows both only while the quest is not taken; the quest text is the
  Falkrin attack on Skywatch.
* Scale 0.55 (other Stormwings 0.7 to 1.4), no aggressive flag (0x4 is set on
  16388 Falkrin such as the neighbours), nothing in any script or public event
  (`grep` for 23679 finds only the tables).
* No public event, scripted event or dungeon covers Skywatch town (the Siege of
  Tempest Refuge's Skywatch is its own instanced map).

**Reading.** A quest scene next to a researcher, not an ambient attacker, and
the server has no scene to run. What retail's scene did to a passing player is
not in any table or source we have (no capture of the unit's behaviour, only
its spawn), so this is a designed rule, labelled guess.

**Fix (designed).** A creature with a visibility prerequisite (a quest-scene
creature) never starts a fight; it fights back when hit and can still be a
quest's kill target (`CreatureCombat.scene_creature?/1`, `aggro_target/3`).
This also covers every other phased creature (1,713 captured spawns, 416
creatures, mostly captives and wounded NPCs): none of them attacks a passer-by.
A unit with script flags keeps the plain rules.

**Tests** (`creature_combat_test.exs`, `aggro_target/3`): the Striker next to an
Exile player three units away does not aggro, while the same creature as a
scripted unit does (the control); the XAS Researcher shares the gate; the Thayd
Guardsman and Supplier Merribell are not scene creatures.

**Open question for the client test.** Does the Striker stand there as a
hologram (it should not move or attack)? If it is meant to be killed, it is
level 21 against a level 3 tester: it will be red and fightable. Retail may hide
it or its researcher once quest 4733 is taken.

## Client test checklist

Tester: Exile, level 3.

1. `!teleport transmat Thayd`. Look around the terminal: the Thayd Guardsman,
   the Warbot Guards, the Pilgrims and the Chroniclers should face different
   ways, towards each other and the terminal rather than all north.
2. Pick a creature in the open world that stands still (a vendor, a trooper),
   fight it (or a neighbour) and let it reset: it should turn back to where it
   faced before. Report whether it turns smoothly or snaps.
3. `!teleport transmat Skywatch`. Stand near the XAS Researcher and Supplier
   Merribell for two minutes. Nothing hostile should attack you. A Stormwing
   Striker (red) stands beside the Holographic Data Transmitter: report whether
   it moves, whether it stays put, and whether it looks like a hologram.
4. Attack the Striker with a low-level character only if you want to: it should
   fight back and be killable; guards do not help (no creature versus creature
   combat).
