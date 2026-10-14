# Prerequisite type 120 and casts with unused channel columns (#312, #293)

Two combat-fidelity questions, both settled from the client (WildStar64.exe 1.7.8.16042).

## #312: prerequisite type 120 is "the player's team in an active public event"

Gargantua's Lethargic (Spell4 82929) persists while prerequisite 38825 holds: type 120 (event 852,
Equal, value 1) and type 28 (in combat). The server had no rule for type 120, so the aura went
about a second after each application.

**Evidence.**

* The evaluator's per-type function for 120 (`FUN_1404a0760`) looks the event up by `objectId`
  (`FUN_140498a40` on the public event manager at `0x140c65980`), requires event vtable `+0x68`
  to be non-zero, then holds when `value` is 0 or event vtable `+0x170` equals `value`. Equal
  returns that, NotEqual its negation, any other comparison 0.
* The client's Lua binding `PublicEvent:GetJoinedTeam` (`0x140689f20`, method table
  `0x140c5caa0`) looks the event up with the same function on the same manager and returns the
  same slot `+0x170`. `PublicEvent:IsActive` (`0x1406899b0`) returns slot `+0x68`.
* Every `value` in the 42 conditions is a PublicEventTeam id: 1 Public Team, 2 Red Team, 3 Blue
  Team, 4 Exiles, 5 Dominion, 8 Attacker, 9 Defender.
* The one message that tells the client its team is ServerPublicEventStart (`PublicEventTeamId`,
  its second field; the handler at `0x1403ef3d5` passes the message to the event object). The
  store into the slot was not traced; using the team we send there is designed (high confidence).

**Implementation.** `Spell.Prerequisite` evaluates 120 from `:public_event_teams` (event id =>
joined team, active events the player is in), which `Zone.PublicEvents.unit_view/2` now provides.
The player's casts and the aura persistence checks get that view (and "in combat") through one
helper, `Instance.spell_unit/3`; before, the persistence check saw neither, so a type 28
persistence condition failed too.

**Client differential.** `tools/semantics/prereq_oracle.py` models type 120 (the event lookup
replaced by fake event objects with the two slots); the regenerated fixture has 92 cases over 23
prerequisites with type 120 (event unknown, inactive, or active on the tested team or another).
The client and our evaluator agree on all 6,000 cases.

**Who uses type 120.** 39 prerequisites, 46 with those reaching them through type 11:

| Use | Prerequisites | What changes now |
|---|---|---|
| Spell4 `prerequisiteIdAoeTarget` of world bosses (Gargantua, Grendelus, King Honeygrave, Zoetic, Kraggar, Metal Maw, Metal Maw Prime, Mechathorn) | 38753, 38760, 38806, 38825, 38827, 38914, 38943, 38953, 38972, 38983, 38986, 38987 | nothing yet: the server does not evaluate AoE target prerequisites |
| Aura persistence | 38825 (Lethargic), 19199 (Camera Shake 45786, event 398) | the auras persist while the player is in the event (and, for 38825, in combat) |
| Creature2 anim states (Malgrave), Path Scientist scan 661 | 20027, 20041, 20047, 19888 | nothing yet (not evaluated by the server) |
| unused by any table | the rest | none |

## #293: a Normal or Multiphase cast with channel columns does not channel

Fatal Shot (63677: Normal, 3 s, channel 1/6/1 s) and Shred (41850: Multiphase, 2.5 s, channel
1/3/1 s): the scripts kept their interrupt windows to 9.3 s and 5.6 s, past the pipeline's cast.

**Evidence.** When the client loads its spells (`0x14055e1a4`) it sorts every Spell4 by its
Spell4Base `castMethod` (`0x14055eb0a`): only Channeled (1) and ChanneledField (3) spells go on
the list from which it builds channel data `{initial delay, max time, pulse time, channel
flags}` (`0x14055f661`); Multiphase (8) spells go on the phase list. The cast start
(`0x14053d1f0`) uses the channel data for the cast bar (channelMaxTime) and the expected number
of ServerSpellGo; a spell without it has a bar of its cast time and one execution (a Multiphase
spell without a cast time: its phases). So the channel columns of the other methods are never
read: Fatal Shot is a 3 s cast and Shred its three phases. The guides' "3 s cast, then a
channel" does not match what the client runs.

**Pipeline.** `Spell.CastMethod.schedule/2` already ran these spells by their cast method, so no
spell's executions change. What changes:

* `CastMethod.duration/1`: the client's cast bar. Creatures stand for it while casting a
  scripted spell (`ScriptHooks.spell_busy_ms`), instead of cast time plus channelMaxTime for every
  spell. 5,286 Spell4 rows get another stand-still time: 2,212 Normal, 639 Multiphase with a cast
  time, 295 Aura, 25 others (all had channel columns added), 274 Channeled with a cast time (the
  bar is channelMaxTime, the cast time was added), 1,841 Multiphase without a cast time (now their
  phases). 3,562 Spell4 rows of non-channel methods carry channel columns.
* `tools/research/dungeons/gen_spells.py` prints "chan" only for channels.

**Scripts.** Gruh'ar's Fatal Shot now kills on `on_cast_completed` (3 s), Octog's Shred window
closes there (2.5 s), and Tugga's Into the Stew and Devour Flesh act there too (their fixed timers
were 0.1 s longer than the casts; an interrupted Devour Flesh used to eat the meat anyway). Each
keeps a safety net only for a cast that never started.

**The other boss scripts.** A heuristic sweep (a `{:cast, :self, spell}` next to a
`{:timer, _, ms}` whose `ms` exceeds the pipeline's cast) and a read of the 22 scripts with
`on_interrupted` found no other window that outlasts its cast by more than 0.3 s. Effect timers
0.1 to 0.3 s behind the cast bar remain (Kraggar's `armor_off` at cast + 0.2 s, Maelstrom
Authority's Accelerate and Shatter, Limbo Infomatrix's Desiccate, Volatility Lattice, Kuralak's
DNA Siphon, System Daemons' Disconnect and Memory Wipe, Calidor's safety net): harmless for
interrupts (nothing is pending then, and an interrupt during the cast cancels them) but the effect
lands a little after the bar. Kraggar's earthquakes have the opposite shape: the script lowers
the armor 3.2 s in while the Channeled quake stays pending to 7 s. Filed as #387 (the tails) and #388 (Kraggar).

## Client test checklist

1. Gargantua (Blighthaven, the Defile): stand in the Contaminated Containment bubble. Lethargic
   (snare and damage reduction) should stay on while you fight in the bubble and wear off about
   10 s after you leave it, not flicker every second.
2. Skullcano veteran, Quartermaster Gruh'ar: Fatal Shot's cast bar should be 3 s. Interrupt it
   (three Kicks for his armor, a fourth to interrupt) before the bar ends: nobody dies. Let it
   finish: its target dies when the bar ends, not 6 s later.
3. Skullcano, Bosun Octog: after Hookshot, Shred (2.5 s) can be interrupted only while its bar
   runs; the Moment of Opportunity follows an interrupt.
4. Skullcano, Stew-Shaman Tugga: interrupt Devour Flesh: the piece of meat stays on the floor.
