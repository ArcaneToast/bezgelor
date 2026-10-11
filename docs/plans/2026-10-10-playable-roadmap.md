# Playable roadmap (2026-10-10)

Goal (from the user): get the game basically working — combat, quests, inventory,
travel (taxis, teleports), and so on — mostly unattended. NexusForever (NF) and the
client (tables, decompiled handlers, the client oracle) are the spec. Every
server packet is oracle-tested. A direction stops, with a written open question,
when it can't be settled without an in-client test.

Each workstream ends with a client test checklist in its research doc, collected in
the next summary for the user.

## Status of the surveys (2026-10-10)

Past world entry, almost every client message for these systems used invented
opcode atoms or layouts, so the connection dropped them. What really works today:
login, movement, NPC right-click → ServerDialogStart, ServerQuestInit at login,
player casting/damage/kill (M3/M4), threshold spells, Kinetic Energy.

| Workstream | NF coverage | Owner | State |
|---|---|---|---|
| Combat: auto-attack pacing | client tables (GlobalCooldownEnum) | main | done `818477c` |
| Combat: mobs fight back (threat, aggro, chase, creature casts, player damage) | threat + combat-state packets only; AI is TODO in NF | main | in progress |
| Combat: player death + resurrect (wake here) | ResurrectionShow/Accept, ghost entity | main | next |
| Combat: regen | NF 0.25 s MaxHealth/200 | main | next |
| XP (quest + kill), level up | XpManager, XpPerLevel; kill XP is TODO in NF (no data) | quest agent (quest XP) / main (kill XP, needs a designed formula) | |
| Quests: accept, objectives, kill credit, complete, rewards | QuestManager etc. (good) | quest agent (worktree) | in progress |
| Inventory: login state, move/equip/unequip, split, delete | Inventory.cs (good) | inventory agent (worktree) | in progress |
| Vendors: open, buy, sell, buyback | VendorHandler (good; vendor stock data source?) | inventory agent | in progress |
| Loot | packets only in NF; no drop tables | — | later, needs designed tables |
| Teleport / re-entry (world change) | Player.TeleportTo + full login sequence | — | after inventory merges (both touch login) |
| Taxis (Rapid Transport) | ClientRapidTransport → spell 82922 → teleport | — | after teleport |
| Flight-path taxis | none in NF | — | original work, later |
| Recall (transmat / house), bind points | Teleport effect only | — | after teleport |
| Mounts | SummonMount effect, vehicle packets | — | after teleport |

## Key protocol facts gathered

- Money is sent as ServerCombatReward 0x0919 (Stat 5 bits = currencyId-1, NewValue
  u64, CombatRewardId u32, TargetUnitId u32), plus ServerChannelUpdateLoot on loot.
- No quest-offer packet: after ServerDialogStart the client builds offers/turn-ins
  from Creature2 questIdGiven/questIdReceive.
- Level up has no packet of its own: Stat.Level via ServerEntityStatUpdateInteger.
- XpPerLevel.tbl: MinXpForLevel, BaseQuestXpPerLevel (L2 655/100, L3 1710/152...).
- Creature abilities: not in any client table (server-side data Carbine kept).
  Generic creature auto-attacks exist as Spell4 rows (e.g. 7935 "Yeti Unarmed -
  Auto-Attack #1", Damage effect on the primary target).
- ServerUnitEnteredCombat 0x089A, ServerEntityTargetUnit 0x0908,
  ServerEntityAggroSwitch 0x0876, ServerEntityThreatListUpdate 0x0909.
- Death: ServerEntityDeathState 0x088C; ServerResurrectionShow 0x01B3;
  ClientResurrectAccept 0x015A (UnitId, RezType); ResurrectionType WakeHere 1,
  Holocrypt 2, WakeHereServiceToken 64. NF heals to 50% in place (no graveyard).
- Teleport (NF): ServerChangeWorld then the whole login sequence again, then the
  client's ClientEnteredWorld; our WorldEntryHandler isn't idempotent yet.
