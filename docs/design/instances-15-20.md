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
