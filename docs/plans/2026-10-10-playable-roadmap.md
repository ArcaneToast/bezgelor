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
| Action bar edits saved | ClientRequestActionSetChangesHandler | done `4540ffb`; tiers, AMPs, action sets, stance, shortcuts and respec built (docs/research/2026-10-11-amps.md), client test pending |
| Teleport / re-entry, taxis (Rapid Transport), recall | Player.TeleportTo etc. | travel agent, in progress |
| Loot (F5): generated tables, pinatas, tagging, group rules (need/greed, round robin, master), overflow mail, portal | packets only in NF; no drop tables anywhere | built (docs/research/2026-10-11-loot.md); client test pending |
| Auras/buffs, CC (Kick's knockdown), property modifiers, damage over time | NF packets only | done (aura/CC, property modifiers, DoT); interrupt armor and Kinetic Energy drain (an aura condition on the stance passive) not yet |
| Corpse despawn, respawn re-introduction | designed | done |
| Effect delayTime (blows land with the animation) | NF ignores it | done |
| Rested experience (#28) | designed | done |
| Say/Yell/Emote/Zone chat, emotes | NF GlobalChatManager, ClientEmoteHandler | done |
| GM commands (level, xp, item, credits, teleport, creature attack) | NF command categories | done |
| Headless end-to-end client (real protocol + oracle) | — | done; covers login, combat, death, quests, inventory, teleport, GM commands |
| Hot paths: PacketRegistry, sessions, single encrypted send path | review items | done |
| Other classes' cast methods and resources | none in NF | done: channels, multiphase, ChargeRelease, ability charges, resources/costs/Focus, heals/absorbs/Gate; all 40 level 1-6 abilities of the five classes cast over the wire (docs/research/2026-10-10-other-classes.md); PressHold not yet |
| Spell effects and auras (F2): stacking, HoTs, periodic proxies, procs, dispels, interrupt armor, stealth, Spell Surge, pets, shields, knockback, threat, resource decay | NF enum and packet models only | built: 95% of the level 1-15 kits' effect rows handled (82% before); level 15 kits cast over the wire (docs/research/2026-10-10-spell-effects.md); PersonalDmgHealMod, aura cast method, creature CC immunities not yet |
| Paths: path log, XP/levels/rewards, change/unlock, episodes, kill/activate missions | NF PathManager (partial); missions designed | done (`docs/research/2026-10-10-paths.md`); holdouts, scans, vistas, settler builds need their systems |
| Quests: more objective types, communicator | NF partial | agent in progress |
| Flight-path taxis | none in NF (client RE) | agent in progress |
| Groups (#34), quest sharing (#36) | NF (partly in internal servers) | agent in progress |
| Mounts: unlock (effect, !mount), summon, ride, dismount | NF MountEntity/VehicleEntity; dismount on hit designed | done (docs/research/2026-10-10-mounts.md); mount items need item use |
| Bank (open, deposit/withdraw, bag slots), durability (death and use), repair, client sell price, bind points and recall (10 s cast, 20 min cooldown) | none in NF; client decompile + tables | built (docs/research/2026-10-11-services.md); client test pending |
| Guilds, circles, communities, war parties, arena teams (data), guild bank, perks, guild achievements, repair by guild, portal | NF `Game/Guild` (19 of 35 operations); the rest designed from the client | built (docs/research/2026-10-11-guilds.md); client test pending; perk buffs and taxes not applied |
| Crafting, housing | NF ports exist for some | not started |
| F1: remove invented subsystems (dead handlers, processes, packets, 49 tables); F10 portal audit, real announcements | — | done (docs/research/2026-10-10-portal-audit.md); boot 6.9 s → 5.7 s |
| Creature attack animations (#62) | needs client evidence | open issue |
| Duels: challenge, countdown, area, 1 HP, forfeits, ignore setting, history, portal | messages only in NF; designed from the client | built (docs/research/2026-10-11-duels.md); client test pending |
| F3 zone scripting: behaviours, registry, actions, encounter data format, NF map scripts and cinematics, Kraggar world boss, portal | NF Script design and map scripts; cinematics from NF captures | built (docs/research/2026-10-11-scripting.md); client test pending |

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
