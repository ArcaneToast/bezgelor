# Designed values and behaviours

A standing register of every value or behaviour **chosen by us** rather than
taken from the client, its tables or NexusForever. Each entry gives the
choice, why, and where it lives, so it can be tuned or replaced when better
evidence turns up.

**Rule:** whoever chooses a value or behaviour adds it here, under its
functional area, in the same change. Format:

`value or behaviour` — why (basis) — where (module or config) — status
(designed / NF-default / to tune / replaced by evidence)

Values copied straight from client tables or NF are *not* listed unless we
deviate from them.

## Combat: player

- **Auto-attack swing timer: 1000 ms per swing**, on its own global-cooldown
  channel (GlobalCooldownEnum 2), so abilities don't wait for it. Basis:
  the GlobalCooldownEnum tables. Where: `spell/caster.ex`. Status: derived
  from tables, with the channel split designed.
- **Effect timing:** effects run at the earliest effect `delayTime`, so blows
  land with the animation. NF ignores delayTime. Where: `spell/caster.ex`.
  Status: designed.

## Combat: creatures

- **Aggro range: 15 units** (plus both hit radii), for hostile factions only.
  Neutral creatures only fight back. Basis: period feel; no table. Where:
  `zone/creature_combat.ex` `@aggro_range`. Status: to tune.
- **Leash: 40 units** from where combat started. On leash the creature drops
  threat, runs home and heals to full. Where: `@leash_range`. Status: to tune.
- **Minimum attack interval: 2500 ms**, alternating attacks #1 and #2. Basis:
  at the auto-attack's 1.5 s global cooldown, swings went missing in the
  client (2026-10-10 test). Where: `@min_attack_interval`. Status: designed.
- **Chase:** run at Creature2ModelInfo runLand speed (default 7.0). Re-path
  when the target moves 1.5 units; stop 0.75 inside reach. Where:
  `zone/creature_combat.ex`. Status: designed.
- **Creature auto-attack per family** (`creature_auto_attacks.json`): matched
  by family, alias or prefix; humanoids use 5960; objects get none and never
  fight. Where: `tools/tbl_extractor/extract_game_data.py`. Status: designed.
- **Combat stance on entering and leaving combat** (StandState and
  Sheathed), as NF's UpdateCombatState does, for creatures only. Players are
  left to the client. Status: NF port, pending #62.

## Death, corpses, respawn

- **Corpse despawn:** min(30 s, respawn ÷ 2), so a corpse never visibly
  stands up. Where: `zone/creatures.ex` `corpse_ms`. Status: designed.
- **Respawn re-introduction:** the creature is shown again to players within
  200 units. Status: designed.
- **Resurrection: Wake Here at 50% health**, in place, free (NF). No
  graveyard. Status: NF.

## Experience and progression

- **Kill XP** = BaseQuestXpPerLevel × 0.2 × difficulty
  clusterContributionValue × level modifier. Basis: no kill-XP data exists
  (NF TODO). Where: `kill_experience.ex`. Status: designed, to tune.
- **Rested XP:** 5% of the current level's span per hour offline, after the
  first 15 minutes, capped at 1.5 levels. Kills take a 50% bonus out of the
  pool; quest XP doesn't use it. Where: `bezgelor_protocol/rested_xp.ex`.
  Status: designed.
- **Out-of-combat health regeneration: about 2% per second.** Status:
  NF-derived; check its source.

## Loot

- **Kill credits:** 2 + level^1.6 × 2 × weight. Where: `kill_loot.ex`.
  Status: designed, to be replaced by the F5 loot tables.
- **Family junk item 50% of the time**, straight into the bag. Status:
  designed, to be replaced by F5.

## Classes and resources

- **Focus pool: 1000** for Esper, Medic and Spellslinger, regenerating 1.1%
  per second (the UnitProperty2 default). Basis: no starting item gives
  BaseFocusPool and NF seeds none. Where: `zone/player_resources.ex`.
  Status: designed.
- **Spell Power** (Spellslinger) regenerates **5% per second** and starts
  full. Basis: NF has no rate. Where: `zone/player_resources.ex`. Status:
  designed, to tune.
- **Suit Power** (Stalker) regenerates 3.5% per second and starts full.
  Basis: NF's seed. Status: NF-default.
- **Pulse Blast casts "Add 15 Volatility" (Spell4 42148).** The tooltip names
  it but no table links it. Where: `spell/designed_links.ex`. Status:
  designed.
- **ChargeRelease:** the current stage fires 200 ms after the key is
  released unless it's pressed again. Status: designed.

## Quests

- **Area objectives** (EnterArea, marker-only ActivateEntity) complete inside
  the WorldLocation2 marker, with a horizontal radius of at least 15 and
  vertical tolerance. Basis: the real trigger volumes are in map files we
  don't have. Status: designed, ask for client feedback.
- **CollectItem drops:** killing a creature in the objective's target group
  drops 1 item while the objective is short. Collected items are taken at
  turn-in. Basis: no drop data. Status: designed.
- **A 3-kill objective completes on the third kill.** NF stops at 999‰.
  Status: NF deviation.
- **Hidden objectives with nothing to drive them** complete along with the
  quest's other objectives. Status: designed.

## Paths

- **Mission reward:** one fifth of the current path level's XP span, at least
  25 XP (GameFormula 378). Status: designed.
- **Episodes:** all of the episode's missions for the player's faction unlock
  on arrival in its zone. Status: designed.
- **Checklist missions** count each distinct unit once (one bit per unit).
  Status: designed.

## Travel

- **Taxi flight:** the player's own unit flies the route's spline at
  **30 u/s** (from the "Settler Mini-Taxi - Speed 30" creature's name). The
  server position updates once a second. `taxi_flight: :teleport` is the
  fallback. Status: designed.
- **Taxi vendor range: 30 units.** Status: designed.

## Groups

- **Group kill credit:** everyone on the threat list, plus their group
  members in the same zone instance who are alive and within **100 units**,
  get full kill XP (no split) and quest credit. Status: designed.
- **A one-member group disbands** when its only invite is declined or
  expires. NF keeps it. Status: NF deviation.
- **Groups live in memory:** they survive logout but not a server restart.
  Status: designed.

## Mounts

- **Dismount when hit by a creature** (stands in for retail's Daze CC).
  Status: designed.
- **Mount ability items at Ability slots 256 and up.** Status: designed.
- **Riding speed modifiers last only while mounted.** NF never removes them.
  Status: NF deviation.

## Economy

- **Storefront mode toggle**, defaulting to **paid**, with currency granted
  by GM command (`:storefront_mode`). Service tokens work the same way.
  Status: user decision.

## Instances, dungeons and raids

The per-instance choices live in `docs/dungeons/`, `docs/raids/` and
`docs/world-bosses/`, where every fact is labelled reference, derived or
guess. Cross-cutting choices are listed here.

- **Bosses and objective objects spawn on their objective's WorldLocation2
  anchor** (the `worldLocation2Id` of the PublicEventObjective that kills or
  uses them), facing the anchor's yaw. Basis: the anchors sit where the
  objective marker shows; the client has no spawn list. Where:
  `docs/dungeons/*.md`, `priv/data/instances/*.json` (spawns with
  `source: guess`). Status: to tune in the client.
- **Trash pack layout: members evenly spaced on a circle of radius 3-4 units
  (0 for a single mob) around a guessed pack centre**, all facing yaw 0. Basis:
  placeholder until each pack is placed from video. Where: `PACKS` in the
  instance JSON (spawns with a `pack` field). Status: to tune.
- **Instance start position** when no `map_entrance` row exists: a pair of
  coincident, otherwise unreferenced WorldLocation2 rows (NF's two-team
  pattern), else a quest-receiver or "gather" anchor at the start of the map.
  Basis: NF `map_entrance` rows for expeditions point at such anchors. Where:
  `entrances` in the instance JSON. Status: to tune.
- **Yaw convention: WorldLocation2 yaw 180 faces +z.** Basis: the four
  Thundercall Channeler anchors around Blade-Wind (WL28625-28628) all face him
  under this reading. Where: `docs/dungeons/stormtalons-lair.md`; the JSON keeps
  the raw quaternion yaw. Status: to confirm in the client.
- **Interrupt armor: the client's InterruptArmorThreshold value is the number of
  interrupts needed, i.e. the guides' "IA" plus 1** (Stormtalon's Static Wave:
  client 3 normal / 5 veteran, guides 2 / 4). Basis: the one case where both
  are known. Where: encounter `interrupt_armor` notes. Status: to confirm with
  F2 interrupt armor.
- **Source precedence when sources disagree: client tables, then the 2015
  Reloaded patch notes, then the 2014 guides; for thresholds, the normal-mode
  wiki for normal and Dulfy for veteran.** Basis: the client is the last live
  build; Reloaded retuned most dungeons. Where: every dungeon doc. Status:
  designed.
- **Boss ability cadence where no source gives one** (the Spell4 rows have no
  cooldown; the AI schedules them): filler abilities every ~8 s, signature
  abilities every ~20 s, phase abilities only on their trigger. Basis:
  placeholder in line with guide videos' feel. Where: encounter `phases`
  rotations marked guess. Status: to tune per boss.

## Logging, testing and tooling

- **The headless client oracle-checks each received batch in parallel**
  (one emulator process per packet). Status: designed.
