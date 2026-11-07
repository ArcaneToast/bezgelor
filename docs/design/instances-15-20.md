# Instances of levels 15 to 20: Stormtalon's Lair and Infestation

Milestone 16-30, first chunk. The instances whose entry level is in or just above the band: Stormtalon's Lair (dungeon,
world 382, portal levels 17 to 20, finder map 10 needs 20) and the Infestation expedition (world 1232, finder map 74, entry
19 and up). Dated 2026-11-04.

## Stormtalon's Lair

Status: **a five-character over-the-wire clear exists and passes**; the fights are not fought over the wire.

Evidence (all in `apps/bezgelor_world/test/`):

| Test | What it covers |
|---|---|
| `e2e/stormtalons_lair_session_test.exs`, "... enter ... by command and clear it" | five clients (Warrior, Medic, Esper, Stalker, Spellslinger, level 20) log in, group up, `!instance enter 382`, clear Blade-Wind (barrier phase, four Channelers), the miniboss, Aethros (two Air Shifts, Gusts, Tempests), the arena walk, Stormtalon (Static Waves, Eye of the Storm); event 145 ends in success; zero deaths; leader leaves by the exit portal, the others by command |
| the same file, "a group of five of mixed classes queues ..." | the same clear, entered through the group finder: party queue for map 10 (type 1 dungeon), a role check (Warrior tank, Medic healer, three damage), ready check, MatchJoined, ChangeWorld to 382, MatchEntered, then MatchFinished and the Leave button |
| both | every member gets ServerPublicEventEnd and ServerExperienceGained (ExpReason PublicEvent); the event records a medal for each of the five; no lockout is saved (the instance data says period none) |
| `bezgelor_world/script/stormtalons_lair_test.exs` | the map script, bosses and phases, in a zone |
| `encounter_sim/stormtalons_lair_sim_test.exs` (tag `encounter_sim`, on demand) | the real fights, every ability on both sides, five level 20 bots; report `docs/community/test-reports/stormtalons-lair-sim-2026-10-13.md` (Blade-Wind 2:30, Aethros 3:11, Stormtalon 3:37, both optional minibosses about 1:10 to 1:25, all killed 2 of 2) |
| `bezgelor_world/zone/portal_pads_test.exs` | the In and Out portals are walk-in pads (zone level, not over the wire) |

What the over-the-wire clear does **not** cover:

* The bosses are brought down with the GM damage command (`!script damage`); Lightning Strikes on Channelers and the
  Kick that breaks Tempest or Static Wave are triggered on the zone's scripts, not cast by the clients. The abilities are
  fought only in the simulator (which uses bots, not clients, and has not been rerun since 2026-10-13).
* Entry by walking into the In portal (InstancePortal row 13, level range 17 to 20) from the open world is not done over
  the wire; the test enters by command or by the finder. The portal level gate (17) and the finder gate for map 10 (20) are
  not exercised for Stormtalon; the gate itself is exercised for Infestation (below).
* Boss loot, credits and gear from the event reward are not asserted (only the experience packet and the medal record).
* Only one of the two optional minibosses appears per run (random); both are covered by the simulator only.
* Wipes, deaths and resurrection, the timer bonus, the five side challenges, the veteran and prime modes are not run.
* Run length: about 32 s, not the retail 25 to 35 minutes (bosses fall to GM damage).

Gap found and fixed: the dungeon's script never told the group finder the run was over (`on_public_event_finish/3` returned
`:ok`; Evil from the Ether and the other expeditions return `{:match, :finish, result}`). A group that came in by the finder
never received MatchFinished and the match stayed in progress. The script now returns the finish action; the finder test
above is the evidence. A run by command is unaffected.

## Infestation (expedition)

Status: **a five-character finder-to-reward run over the wire exists and passes; the Cyclopean Parasite is not fought.**

Evidence:

| Test | What it covers |
|---|---|
| `e2e/infestation_session_test.exs`, the mission | five mixed-class level 20 clients group up and queue for map 74 (type 8), role check, ready check, MatchJoined, ChangeWorld to 1232, MatchEntered; walk to the airlock and the medical bay (ClientEntityCommand); the vents, breaches, supplies and the Parasite's step are advanced by the GM interface; the Lumbering Parasites (22669), the Lashing Terror pack (53820) and the Cyclopean Parasite (26833) are killed by creature damage; event 95 ends in success; every client gets PublicEventEnd, ExperienceGained and MatchFinished; five medals; no lockout |
| the same file, level gate | a level 18 character queueing for map 74 gets the finder's Level result and is not queued |
| `shiphand/infestation_test.exs` | the same mission in a zone instance (ScriptCase), the packets checked by the client oracle when present, plus the vent contamination aura and the medical-bay waves |
| `shiphand/shiphand_data_test.exs`, `matching/data_test.exs` | data and finder map definitions |

Simulated or missing:

* Simulated steps: closing the vents, the hull breaches, the contaminated shiphands, the medical supplies and the Parasite's
  step 4699 are advanced with `Instance.activity {:advance, ...}`, not by a client interacting with the objects over the wire.
* The Cyclopean Parasite and the Lashing Fiend/Terror are killed, not fought: there is no encounter simulator strategy for
  Infestation (`docs/community/instance-testing.md`: "Not simulated yet", fidelity level 2).
* The Blue Sparrow transport portal (open world 22, InstancePortal 31) entry is not walked over the wire.
* Loot, credits and the gold-medal optional objectives are not asserted over the wire (the zone test asserts medal tier 3).
* Veteran mode is not run.

## Not covered by this chunk

The class abilities and AMPs of levels 15 to 20 are separate chunks of the milestone and were not examined here.

## Coverage pass (2026-11-06, branch `instances-15-20-gaps`)

Over the wire, `e2e/instances_15_20_session_test.exs` (10 tests). The fixes it found are listed at the end.

### Closed by this pass

| Gap in the lists above | What now covers it |
|---|---|
| Walking into the Stormtalon In portal (creature 23700, Galeras, InstancePortal 13, 17 to 20, type 0) | a level 17 clicks the door, answers the game mode dialog, and arrives in world 382 |
| The level 17 gate on that portal | a level 16 is refused with the wrong-level error; no dialog; no instance created |
| The finder gate for map 10 (level 20) | a level 19 queued as a dungeon (type 1) gets the finder's level result; nothing queued |
| Infestation by portal, Exile door in Galeras (creature 22988, InstancePortal 7, 17 to 24, no dialog) | a level 17 arrives in world 1232; a level 16 is refused |
| Infestation by portal, Dominion door in world 22 (creature 36831, InstancePortal 31, 17 to 24) | a level 17 Dominion character arrives in world 1232 |
| The expedition finder's level gate (map 74, 19 and up) | a level 18 gets the level result; a level 19 queues (the join, not a refusal) |
| A wipe of Stormtalon's Lair (by command) | five level 20 characters are all killed (`!death kill`), revived (`!death revive`), and leave by `!instance leave`; afterwards no occupant, no queue entry and no lockout |
| A member who drops the connection mid-run | the place is gone from the run at once (no ghost); on login it is back in the run; `!instance enter` again stays in the run (fixed, below); all five leave cleanly |

### Reward packets (what the server sends, and what is asserted)

The by-command clear of Stormtalon's Lair (`stormtalons_lair_session_test.exs`, "... enter ... by command and clear it")
asserts ServerPublicEventEnd for every member, ServerExperienceGained (ExpReason PublicEvent) for every member, and a
medal for each of the five. Over the wire, the leader's inbox over the whole run also holds ServerItemAdd, ServerLootNotify
and ServerCombatReward (seen in a run of 2026-11-06; the counts are of the whole run, so they include the fights, and
the reward alone was not isolated). **Not asserted:** which items or credits a boss grants, and whether the final boss's
loot arrives. Pinning them needs a fixed loot seed or a per-boss loot table check; left uncovered (owner choice, below).

### Still uncovered

* The finder path of the wipe: a group that queued, entered, wiped and left by the finder (MatchFinished, no match left
  open). The by-command wipe has no matching state, so the "no stuck match" check of the finder is not done here.
* A member who logs out mid-run **by the finder** (the finder's state after the drop). Only the by-command drop is covered.
* Infestation's wipe and its leave (only the Stormtalon wipe is over the wire).
* The Stormtalon fights and the boss mechanics (unchanged: GM damage, see above).

### Owner choices (not changed; written here)

1. **The portal's maximum level is not enforced.** `Rules.level_ok?/2` checks only the minimum: InstancePortal 13 (17 to 20)
   admits a level 25 character, and so do the Infestation doors (17 to 24). Retail's intent for "levels 17 to 20" is
   not in the data. Options: (a) keep admitting any level at or above the minimum (current); (b) refuse above the
   maximum with the wrong-level error; (c) admit above, but scale the instance to the portal's range (the instance's
   normal creature level is already 20). Our lean: (c), since refusing a level 25 at a level 20 dungeon's door is a
   retail-unlike wall, and the scaling is what the instance data already says.
2. **Infestation admits 17 and up by its doors, but the expedition finder needs 19.** A level 17 or 18 enters Infestation
   by walking through a door (portal 7 or 31) that the finder would refuse. Options: (a) raise both doors to 19 (the
   portal rows are the client's; this is a data change); (b) keep the doors at 17 and treat the finder's 19 as the
   queue's rule only (current); (c) refuse the door below 19 in the server's entry check. Our lean: (b), since the
   expedition's own "19 and up" is in the matching data and the door is the older rule. Owner to confirm.
3. **Rewards.** Whether a dungeon's reward packets should be asserted item by item (needs a loot seed) is a test-depth
   choice, not a server fix.

### Server fixes found by this pass (each with its test first)

* **`!instance enter <world>` by a character who is already in that instance was refused** (`instance_invalid_destination`,
  no move). The same-instance branch of `Instances.destination/2` kept the entrance position unresolved. Fix: resolve the
  entrance to the instance's start (`enter/3` with the current instance id). Test: the re-entry step of the ghost test.
* **Re-entering the same instance cleared the place it had just reserved.** `Teleport.teleport_to/2` tells the instance
  manager to leave the zone the player is in; when the destination is that same instance, the leave cleared the
  reservation the destination had made, and the player came in as nobody's. Fix: `leave_map/2` skips the leave when the
  target key is the session's zone key. Test: the same ghost test.
