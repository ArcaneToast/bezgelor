# Battlegrounds: Walatiki Temple, 2026-10-12

Wave C. Player-versus-player matches built on the group finder
(`2026-10-11-matching.md`), the instanced maps (`2026-10-11-instances.md`), the
scripting layer (`2026-10-11-scripting.md`) and public events
(`2026-10-11-events-challenges.md`), with the duels' rules for who may hurt whom
(`2026-10-11-duels.md`). **Walatiki Temple** (capture the Moodie Masks, 10v10) is
built end to end. **Halls of the Bloodsworn** (attack and defend) is not built:
what the client tables and Lua say about it is recorded below and the work is
tracked in a follow-up issue.

Every choice that is ours is in `docs/design/designed-values.md`, "Battlegrounds
(Walatiki Temple)". Sources are labelled **derived** (a client table or the
client's Lua says it), **reference** (the public record) or **guess**.

## Evidence

| Source | What it gave |
|---|---|
| NF `Matching/Match/PvpMatch.cs`, `ContentPvpMapInstance`, `EventBasePvpContentMapScript`, `IContentPvpMapScript` | The PvP match shape: states Initialized (10 s or everyone in) -> Preparation (`preparationTimeMS`) -> InProgress (`matchTimeMS`) -> Finished; the two messages `MatchPvpStateInitial` (on entering) and `MatchPvpStateUpdated`; `MatchPvpFinished`; the map script hooks `OnPvpMatchState` and `OnPvpMatchFinish`; players join the map's public event on the team of their match team (Red = `RedTeam_2` 6, Blue = `BlueTeam_2` 7); the temporary faction `Faction.MatchingTeam1/2` (391/392) set on `MatchEnter`; resurrection type Holocrypt. No battleground scripts, no rewards, no deserter rules, teams assigned at random. |
| Client tables | `MatchingGameMap`/`MatchingGameType`: Walatiki Temple is world 797 (`Map\KevinVortexQuarry`), maps 27, 28, 29 (levels 6-14, 15-29, 30-49), 10 per team, 90 s preparation, 30 min, rules WaveRespawn with a 30 s interval; the rated map 38 is level 50 (match type 5). Halls of the Bloodsworn is world 3449, maps 99, 104 (levels 15-29, 30-49) and 105 (rated), 60 s preparation, 10 min, wave 20 s. `PublicEvent` 217 "Collect Five Moodie Masks" (type Vortex), 366 "Complete the Battleground" (sub event); `PublicEventObjective` 775/776 "Red/Blue Team Moodie Masks Collected" (gather resource, count 5, teams 6/7); `PublicEventObjectiveGatherResource` 6 and 7 (the totem, the neutral mask, the stolen masks and the carrier spells); `PublicEventCustomStat` "Masks Placed", "Masks Stolen"; `PublicEventStatDisplay` flags; `Faction2` 391/392 "Matching Team 1/2" and 599-605 "PVP Team 1-5", `Faction2Relationship` 391 vs 392 and 599 vs 600 Reviled; `LuaEvent` 54-60 `PvP_CTF_*`, 62-63 and 74-75 `PvP_HTL_*`, 85 `PvP_Sabotage_BombCarrier`; `Creature2` 3009 Moodie Mask, 3010/3011 Red/Blue Team Moodie Mask, 10459/10416 Red/Blue Team Moodie Totem; `Spell4` 38404 (the 3 s activation), 39857, 1488, 1490 (carrier spells: "You are carrying an objective in PvP. Sprint and Dash are disabled."); `CurrencyType` 5 Prestige (cap 12000), 7 Glory; `WorldLocation2` rows of worlds 797 and 3449; `UnitProperty2` 48/49 PvP Power/Defense (ratings), 113 Prestige multiplier, 114 PvP XP multiplier. |
| Client Lua | `MatchTracker.lua` (the mask HUD: how each `PvP_CTF_*` event moves the icons; Hold the Line's round tracker), `PublicEventStats.lua` (the scoreboard, its team and participant stats, the Leave button, **`OnPVPMatchFinished` draws the winner banner only on an open scoreboard**), `Death.lua` (a `WaveRespawn` match closes the Death window; Holocrypt button), `PvPKillBoard.lua`, `MatchMaker.lua` (the battleground tab, rated types), `Duel.lua`. |
| Decompiled client | `ServerQuestLuaEvent` 0x359 (the LuaEvent message: 14-bit id, then typed arguments; a string is 1+7/15 bits of length and one byte per character), the PvP matching messages 0x5E5-0x5EE (already in `ServerMatching*`, oracle-tested). |
| Public record (Ten Ton Hammer "10 Walatiki Temple Tips", "10 Halls of the Bloodsworn Tips", 2014; a Reddit FAQ; a 2014 hands-on) | Walatiki: each team starts with a mask in its base; the first team to hold five wins; another mask appears at one of four places around the bridge and bowl when the gates open and then "every couple of minutes"; carriers cannot sprint or dash and walk slower; masks can be stolen at the enemy's mask stand; a telegraph interrupts the pickup; two power-ups (Attack Power +25%, Speed Boost) lie about; the level range starts at 6. Halls: three phases, each with a left, a centre and a right point; the attackers must take them to move on, the sides by interacting, the centre by standing on it (faster when outnumbering); the team that does it **quickest** wins; defenders slow them. Battlegrounds scale characters to the top of their bracket; PvP Power later affected healing. Not found: rewards, respawn timing, deserter rules. |

## Architecture

```
 queue (MatchMaker window / !matching) -> Matching.Core / Matcher (two faction teams)
        -> proposal -> accepted -> Matching.Manager: instance owned by {:match, id}, no group
        -> Match.ready: {:zone_pvp, key, {:setup, teams ...}} then each player is teleported to its team's start
 Matching.Pvp  (pure; states, clocks, forfeit, deserters, announcement, rewards)
        |  {:zone_pvp, key, {:state, s} | {:time_expired} | {:finish, winner, reason}}
        v
 Zone.PvpHooks (in the zone: teams, temporary faction, hostility flags, stats, kill notices, respawn waves)
        |  ScriptHooks.pvp_state / pvp_finish  ->  Scripts.WalatikiTemple (map script, world 797)
        v                                              Pvp.Mask (pure rules)  ->  actions: spawn, aura, LuaEvent,
 public event 217 (scoreboard: PublicEvent)                                         public event, {:match, :finish, {:pvp, w, r}}
        |  the zone reports the stats to Matching.Manager.pvp_report -> announcement, Prestige and experience
```

* **`Matching.Pvp`** (pure, called by `Matching.Match`): the match's PvP half.
  `init/3`, `setup/1`, `entered/4`, `advance/4`, `finish/5`, `report/4`, `tick/3`,
  `left/5`. Effects are data: `{:zone_pvp, key, msg}`, `{:send, cid, packet}`,
  `{:pvp_reward, ...}`, telemetry. 27 tests (`test/matching/pvp_test.exs`).
* **Matching changes**: `Matcher.try_pvp/4` builds one team per faction (full, or
  short after the fill timeout, trimmed); `Core.create_proposal` records the sides
  so the popup shows allies and enemies; `Core.force_match/5` puts a GM's players on
  teams in turn and takes overrides; `Match.new` gives each member a `team`;
  `Manager` makes a match-owned instance without a group and teleports each team to
  its own start (`Instances.located/2`, `BezgelorData.Instances.start/2`); `Data.available?`
  admits only unrated battlegrounds whose instance data has a `pvp` block.
* **`Zone.PvpHooks`**: the zone state's `:pvp` and each member's `:pvp_team` and
  `:pvp_active`. Hooks in `zone/instance.ex` are one line each (enter, leave, unit
  fields, hit, death, heal, the wave timer, the `{:pvp, msg}` cast, the info call)
  plus `revive/4` (the wake-here body, shared) and two `script_effect/2` clauses.
* **`Pvp.Combat`** (pure) is the spell pipeline's view: `hostile?/2` (opposite teams
  of a running match; used by `Caster.can_damage?`, `AuraEffects.hostile?`),
  `opposed?/2` (no heals or shields across teams, also in the preparation),
  `damage_factor/2` and `heal_factor/2` (PvP Power/Defense).
* **`Pvp.Mask`** (pure) is Walatiki's rules; **`Scripts.WalatikiTemple`** turns its
  events into creatures, auras, LuaEvents, public event progress and the finish.
* **New script actions** (`Script.Actions`): `{:lua_event, who, id, args}`,
  `{:remove_aura, who, spell4_id}`, `{:pvp, :stat | :objective, ...}`, `{:hurt, who,
  amount, source}`, `{:match, :finish, {:pvp, winner, reason}}`.
* **Invented code removed**: `battlegrounds.json` and its `Store` accessors
  (`get_battleground/1`, ...): they described a map 1001 that the client does not have.

## The match

States, from NexusForever's `PvpGameState` and the tables:

| State | Lasts | What happens |
|---|---|---|
| initialized | until everyone is in, at most 10 s (NF) | the zone is set up (`{:setup, ...}`) before anyone is sent in; each entrant gets MatchEntered and `PvpStateInitial` (team, state, elapsed); the map's public event 217 starts |
| preparation | `preparationTimeMS` (90 s) | nobody can hurt anybody; members of opposite teams see each other as enemies (temporary factions); masks are not out |
| in progress | `matchTimeMS` (30 min) | the first neutral mask appears; the respawn wave timer runs; hostility is on |
| finished | the close timer (GameFormula 656, 300 s) | the result is announced after the scoreboard; the dead are revived; rewards are paid |

The end: the script (a team with five masks, or the clock) or the finder (a forfeit)
names the winner (`0` Red, `1` Blue, `:draw`) and the reason. The finder tells the
zone (`{:finish, ...}`), whose script ends the public event; the zone reports the
stats; **then** the finder sends `PvpStateUpdated(finished)`, `MatchPvpFinished` and
`MatchFinished` and pays. This order is the client's: `PublicEventStats.lua` draws
the banner in `OnPVPMatchFinished` only if the scoreboard (opened by
`PublicEventEnd`) is already shown.

**Forfeit, deserters**: a side with nobody left loses at once; one with nobody
inside for 60 s forfeits. Leaving a match under way is desertion: 15 minutes out of
the battleground queue, told with `ServerMatchingPenaltyUpdated`. Logging out is not.
No vote to kick, replacements or surrender (the scoreboard's Surrender button is for
warplots).

**Respawn**: `WaveRespawn` (derived): every `matchingRulesData00` (30 s) all the dead
come back at their team's start with full health (the client closes its Death window
by itself). The respawn teleports within the instance, so the client reloads the map
(ServerChangeWorld, then ClientEnteredWorld), as for any teleport between positions.

## Walatiki Temple

The data (`priv/data/instances/walatiki-temple.json`, with a label per entry): the
two team starts, the two totems, the four neutral mask places, the carrier spells.
Positions are from `WorldLocation2` rows of world 797 (the map is symmetric about
z=127); which row is which is a **guess**.

* **Masks**: each team's totem (Creature2 10459 Red, 10416 Blue) holds the team's
  mask. A neutral mask (3009) appears at one of four places. Activating it picks it up; activating the
  *other* team's totem steals its mask; activating the team's *own* totem with a mask
  places it (+1 for the team; a stolen mask sends the owner's mask home). Five wins.
* **Carrying**: the carrier gets Spell4 39857 (neutral) or 1490/1488 (the Red/Blue
  mask stolen): Sprint and Dash disabled. Dying, leaving or logging out drops the mask
  where the player was (a creature: 3009 neutral, 3010/3011 a stolen mask). A neutral mask goes back
  to a spawn point after 60 s; a dropped stolen mask goes home after 30 s, at once if its owner's
  team activates it; the thief's team can take it up again.
* **The client's HUD** (`MatchTracker.lua`) is driven by LuaEvents 54-60 with the
  arguments the Lua reads (`Pvp.Mask.lua_events/1`, `lua_drop/1`; documented there).
* **Scoreboard**: public event 217 (objectives 775 and 776, five each); per player
  damage, kills, deaths, healing, damage and healing received, assists, kill streak,
  Masks Placed and Masks Stolen (the table's custom stats).
* **Rewards**: Prestige (100 win / 60 draw / 40 loss, +2 per kill, +1 per assist, +10 per mask),
  experience and credits as a quest of difficulty 4 (win) or 3. Designed; the tables
  give no figures.
* **PvP Power and Defense**: `Pvp.Rules.power_factor/3` (designed).

## Halls of the Bloodsworn (not built): what is known

World 3449 (`Map\BattlegroundHallsoftheBloodsworn`), maps 99/104/105, 10 per side,
60 s preparation, 10 min, wave 20 s. Event 877 "Halls of the Bloodsworn" (type
Hold the Line, teams 6/7) with sub event 876 "Complete the Battleground". Objectives of 877: "Capture Control
Points" (a timed win, 3 000 000 ms), Center, East and West Control Point (script
objectives, 30 000 each), "Red/Blue Team Points" (victory pool, 1000), "Round"; of 876: "Prepare for
Battle" (60 s and, between rounds, 30 s), "Fight for control!", "Rounds 1/2/3". Custom stat
"Secondary Control Points Captured". LuaEvents `PvP_HTL_TimeToBeat(int, bool)`,
`PvP_HTL_Respawn`, `PvP_HTL_CaptureModifier(int, int)`, `PvP_HTL_PrepPhase(bool)`, and
the Lua event `PVP_BG_HALLS_ROUND_WINNER`. The public record: three phases of three points;
the attackers must take all three phases; the team that does it quickest wins, so
the teams swap roles (round 1, round 2 and a third). What is missing: the control point
creatures and their activation spells, the gates, the phase positions
(the `WorldLocation2` rows 51426-52752 are unlabelled), the capture rates and the
meaning of the victory pool. The mask machinery (map script, public event, LuaEvents,
stats, rewards) carries over; a `Pvp.Hold` module and a map script are the new work.

## Differences from NexusForever

NexusForever built the infrastructure and thought of the rest as scripts to come. We
keep its states, messages and temporary factions. We differ, in the open: the result
waits for the scoreboard (the client's order); the clock names a winner by score (NF:
always a draw); the teams are the factions, not random; a side that leaves forfeits; a
deserter penalty; rewards; mask rules and data (NF has none); the wave respawn the
table asks for (NF returns Holocrypt for PvP maps and builds none of it); the match
owns its instance and no group is made (NF forms groups per team).

## Packets (all oracle-tested)

`apps/bezgelor_protocol/test/client_oracle/pvp_packets_test.exs`: **ServerQuestLuaEvent
0x359** (new: id 14 bits, count, typed arguments; our string is one byte per
character, NF writes UTF-16: the oracle rejected NF's width), PvpStateInitial 0x5E8,
PvpStateUpdated 0x5EA, PvpFinished 0x5E9, the kill notice 0x5E7, the inactivity alert
0x5E6, ServerEntityFaction 0x934 with 391 and 392, the penalty list 0x5D9.
`matching_packets_test.exs` has the rest of the family. Not sent: the pool update
(arenas), team info (names), ratings, `ClientPvpToggleFlags`.

## Admin surface

`/admin/matching` ("Group Finder"): a battleground match shows its state and the time
left in it, the winner and reason once over, each member's team (Red/Blue badge),
and the live numbers from its zone (masks placed per team, kills, deaths). Close match
works for it (audited `matching.close_match`); **Force match** takes any online
characters and puts them on opposite teams for a battleground. Tests:
`matching_live_test.exs` (3 new). No player view (the client's scoreboard is that).

GM chat: `!matching force <mapId> [fast] [name ...]` (see below).

## Events and logging

Stream types (Taxonomy, catalogue in `2026-10-11-event-stream.md`): `pvp.state`,
`pvp.finished`, `pvp.kill`, `pvp.objective` (mask picked up, stolen, dropped, placed),
`pvp.reward`, `pvp.deserter`. Telemetry `[:bezgelor, :pvp, ...]`
(`docs/observability.md`). Logs carry `[Pvp]` (zone) and `[Matching]` (finder).

## Tests

* `test/pvp/mask_test.exs` (20): the mask rules, timers, scoring, drops, LuaEvent arguments.
* `test/pvp/rules_test.exs` (14): teams, the table values, availability, rewards, PvP Power and Defense, who may hurt whom.
* `test/matching/pvp_test.exs` (27): queue (full, short, trimmed, below minimum, real random queue and brackets), the match's states and clocks, the end and the report, rewards, deserters, forfeits (explicit and by disconnect), refusals, GM matches.
* `test/pvp/walatiki_zone_test.exs` (20, a real zone, every packet oracle-checked): joining, the public event, totems, masks picked up, carried, stolen, dropped, placed, the aura, LuaEvents, win, time limit, the end, kills and stats, the wave, revival at the end.
* `test/e2e/battleground_session_test.exs` (2, two headless clients, oracle on): a GM 1v1 `!matching force`, teams, preparation and match states, five captures, scoreboard before result, Prestige paid, Leave and close; and a fight: no damage in the preparation, damage in the match, a kill with its notice and stats, the wave and the reload.
* `pvp_packets_test.exs` (protocol, 11) and `matching_live_test.exs` (portal, 3 new).

## Open questions (need the client)

1. **Hostility display**: do the temporary factions 391/392 make the other team red
   and attackable with hostile abilities? (It is what NF does and what the faction table implies.)
2. **Team start, totems, mask places** are guesses from unlabelled `WorldLocation2` rows. Where do
   players actually appear; are the totems at the bases; do the masks show in the right bowls?
3. **The timer label**: `PvpStateInitial/Updated` carry `TimeElapsed`; we send the time since the
   state began. Does the HUD's countdown (preparation, then match) read right, or is it reversed (as NF's code suggests)?
4. **Mask HUD**: do the icons follow each event (pick up, steal, drop, recover, place)? The argument
   mapping is read from the Lua, which is inconsistent between events (see `Pvp.Mask.lua_events/1`).
5. **The scoreboard** (`Tab`/`U`?): columns, team names (no `ServerMatchingPvpTeamInfoUpdate` is sent), the
   Leave button, the winner banner after the match.
6. **The respawn reload**: the wave teleports within the instance, so the client reloads the map. Is a
   loading screen on every respawn acceptable (retail had none)? A smoother way (a position set without
   a world change) is a follow-up.
7. **Carrier movement**: the spell disables Sprint and Dash; the public record also says slower.
8. **Rewards** (Prestige amounts) and whether the currency shows (cap 12000).
9. Level 50 players cannot queue (only rated maps exist at 50).

## Leftovers (GitHub issues)

* #122 Halls of the Bloodsworn (Hold the Line).
* #123 Rated battlegrounds, PvP ratings, level 50 play (the unrated brackets stop at 49).
* #124 Walatiki details: interrupts, power-ups, carrier speed, gates, bracket scaling, respawn without a map reload, AFK removal, team names, pets, visuals, positions.
* #125 PvP progression: achievements (types 61, 87, 88, 96), Prestige use, match history, PvP multipliers.
* #126 Values to confirm: rewards, PvP Power/Defense, deserter, timers, `TimeElapsed`.
* #117 (matching follow-ups): its PvP-messages item is done for battlegrounds (state, result, kill notice, penalty); the pool, rating, team info and inactivity messages still wait for arenas, ratings and AFK removal.

## Client test checklist

Needs two clients (two accounts, both Exile Warriors work: a GM match puts them on opposite
teams). Dev server with GM commands on. (1) is one client alone for the queue window.

**A. The queue window (1)**

1. `!character level 10`. Open the Group Finder (`H`), PvP tab, Battlegrounds. Expected: Walatiki Temple
   listed (the Halls and rated entries refused when queued). Queue. Expected: the queue window; nothing
   else happens alone (a battleground needs both factions). Leave the queue.
2. `!matching maps 0`: Walatiki Temple (27, 28, 29) "available", the rated and Halls "not available".

**B. A GM match (2 clients)**

3. Both: `!character level 10`, stand anywhere in Northern Wilds. Client 1: `!matching force 27 fast <name of 2>`.
   Expected for both: a loading screen into Walatiki Temple; the PvP HUD (match tracker) with a 10 s
   preparation countdown; **client 1 is Red, client 2 is Blue** (the tracker's colours); the two stand at
   opposite bases.
4. During the preparation: target each other and attack. Expected: no damage. Check the other player's name
   plate and cursor: **enemy**.
5. The match begins: the tracker shows a neutral mask icon. Walk to the middle (four bowls around the centre) and
   click the **Moodie Mask** (3 s cast). Expected: the carrier buff "You are carrying an objective in PvP.
   Sprint and Dash are disabled." (try sprinting), the tracker's neutral icon goes to your team.
6. Carry it to **your** totem and click it. Expected: the buff goes, "Red/Blue Team Moodie Masks Collected 1/5"
   on the event tracker, the tracker icon clears. The next neutral mask comes about 2 minutes later.
7. Go to the **other** team's totem and click it (3 s, "Detaching Moodie Mask"). Expected: you carry their mask
   (stolen buff), their tracker icon changes; carry it home and click your totem: +1 for you.
8. Steal, then let the other client kill you (or `!character ...` the carrier dead): the mask drops where you
   died; your side can click it to send it home; the other side can pick it up again. Leave it alone for
   30 s: it goes home.
9. Fight: attack each other. Expected: damage, a **kill notice** in the PvP kill board, the dead player has no
   Death window and comes back at its base with the next wave (every 10 s with `fast`, 30 s otherwise), loading
   screen on the way (open question 6).
10. Score five (steal and place five times). Expected: the scoreboard opens by itself, then
    the Victory/Defeat banner; Prestige (currency) goes up (winner 100 + 10 per mask, loser 40); the match
    window's Leave button works.
11. The scoreboard (key as for public events): per player damage, kills, deaths, healed, Masks Placed/Stolen.
12. Leave mid-match with the Leave button: you are out and cannot queue for 15 minutes (the penalty shows in the
    group finder).
13. Time limit: run `!matching force 27 fast ...` with the config `:pvp_match_ms` short (or wait 10 minutes): the
    team with more masks wins; level is a draw.

**C. Portal**

14. `/admin/matching`: the match with Red/Blue badges, the state and the time left, masks 2/5 - 1/5, kills; Close
    match sends everyone out; Force match with two online characters starts a battleground.
