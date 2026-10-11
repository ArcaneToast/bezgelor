# Playable roadmap (2026-10-10)

Goal (from the user): get the game basically working — combat, quests, inventory,
travel (taxis, teleports), and so on — mostly unattended. NexusForever (NF) and the
client (tables, decompiled handlers, the client oracle) are the spec. Every
server packet is oracle-tested. A direction stops, with a written open question,
when it can't be settled without an in-client test.

Each workstream ends with a client test checklist in its research doc, collected in
the next summary for the user.

## Status (2026-10-10, evening)

Past world entry, almost every client message for these systems used invented
opcode atoms or layouts, so the connection dropped them. What really works today:
login, movement, NPC right-click → ServerDialogStart, ServerQuestInit at login,
player casting/damage/kill (M3/M4), threshold spells, Kinetic Energy.

| Workstream | NF coverage | State |
|---|---|---|
| Combat: auto-attack pacing | client tables (GlobalCooldownEnum) | done `818477c` |
| Creatures owned by zone instances (architecture item 1) | NF per-map ownership | done `bf248c2` |
| Combat: mobs fight back (threat, aggro, chase, creature casts, leash/evade, player damage) | packets + threat semantics; AI designed | done `f99788d`, `20fdd25` |
| Combat: player death + resurrect (ghost, Wake Here) | NF port | done `b1c7d78` |
| Combat: regen (out of combat), kill XP (designed) | NF regen; kill XP designed | done `9a8f699` |
| XP, level up (stat level, properties, health, new abilities) | XpManager, GrantSpells | done (quests merge, `e2f9f87`, `7907f60`, `dfb83af`) |
| Quests: accept, objectives, kill credit, activation (SucceedCSI), complete, rewards incl. items | QuestManager (good) | done (`57f7747`, `75e08db`, `2f392f6`) |
| Inventory: login state, move/equip/unequip, split, delete | Inventory.cs | done (`926695d`) |
| Vendors: open, buy, sell, buyback | VendorHandler; stock only for Mazzu (NF data) | done (`926695d`) |
| Action bar edits saved | ClientRequestActionSetChangesHandler | done `4540ffb` (tiers/AMPs not yet) |
| Teleport / re-entry, taxis (Rapid Transport), recall | Player.TeleportTo etc. | travel agent, in progress |
| Loot | packets only in NF; no drop tables | not started (needs designed tables) |
| Auras/buffs, CC (Kick's stun), Kinetic Energy drain | NF partial | not started; KE drain is an aura condition (stance passive: -1200 KE unless under 59092) |
| Other classes' cast methods (charge, channel, press-hold) | none in NF | not started |
| Chat, mounts, groups, bank, mail | NF ports exist for some | not started |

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
