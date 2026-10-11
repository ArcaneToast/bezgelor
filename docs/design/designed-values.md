# Designed values and behaviours

A standing register of every value or behaviour **chosen by us** rather than
taken from the client, its tables or NexusForever (NF). Each entry gives the
choice, why, and where it lives, so it can be tuned or replaced when better
evidence turns up.

**Rule:** whoever chooses a value or behaviour adds it here, under its
functional area, in the same change. Format:

`value or behaviour` — why (basis) — where (module:attribute or config key) —
status

Status is one of: **designed** (our choice, no source), **NF-default** (a value
NF seeds that we keep, listed only where it is a gap-filler), **to tune**
(needs play-testing), **NF deviation** (we do something different from NF, on
purpose), **user decision** (the project owner chose it), or **basis unknown**
(found in code, no source traced; check before relying on it).

Values copied straight from client tables or NF are *not* listed unless we
deviate from them or NF's value was only a placeholder.

Within each area the most gameplay-relevant entries come first.

## How to change a value

* Most values are **module attributes** (`@aggro_range 15.0`): edit the
  attribute named in the entry, recompile, restart the world server. The
  "where" of each entry is `module:attribute` unless it names a config key.
* A few are **config keys** (`config :bezgelor_world, key: value`, set in
  `config/dev.exs` or `config/runtime.exs`): `gm_commands_for_all`,
  `taxi_flight`, `taxi_flight_speed`, `:tradeskills`, `:lockouts`,
  `:mythic_plus`, `:maintenance_mode`, `:motd`. Prefer this route for anything
  that is a tunable rather than a protocol constant: **when you touch a
  "to tune" attribute, move it to config** (read it with
  `Application.get_env(:bezgelor_world, :key, @default)`, as
  `BezgelorWorld.Taxi.flight_speed/0` does) and update the entry's "where".
* Values that come from a data file (`creature_auto_attacks.json` and the other
  extracted JSON) are changed in `tools/tbl_extractor/` and re-extracted, not
  in Elixir.
* Dead code: `BezgelorCore.Experience`, `CharacterStats`, `Chat.range/1`
  and the legacy `Zone.CreatureDeath` carry numbers nothing reads. They are
  noted below so nobody tunes the wrong place.

## Combat: player

- **Auto-attack swing timer: 1000 ms per swing**, on its own global-cooldown
  channel (GlobalCooldownEnum 2), so abilities don't wait for it. Basis: the
  GlobalCooldownEnum tables; the channel split is ours (NF applies only enum 0
  and notes "research GlobalCooldownEnum"). Where: `spell/caster.ex`
  `@gcd_own`, `@gcd_abilities`. Status: designed (value from tables, channel
  split designed).
- **Effect timing:** effects run at the earliest effect `delayTime`, so blows
  land with the animation (Kick 166 ms, Relentless Strikes 266 ms). NF ignores
  delayTime. Later delays are not staggered further. Where: `spell/caster.ex`
  `effect_delay/1`. Status: NF deviation.
- **A cast blocked only by the global cooldown is queued** (one slot per
  channel) rather than rejected. NF rejects. Where: `spell/caster.ex`
  `queue/4`. Status: NF deviation.
- **Proxied casts are not blocked by the global cooldown**; only the cast the
  player started is. NF blocks them. Where: `spell/caster.ex`
  `check_global_cooldown/4`. Status: NF deviation.
- **Caster vital requirements and costs are checked** (Spell4
  `casterInnateRequirement`, innate costs) before the global cooldown, so an
  unaffordable cast is not queued. NF doesn't check them. Where:
  `spell/caster.ex` `check_cast/5`. Status: NF deviation.
- **Heals:** NF's damage formula with 95-102% variance and the healer's crit,
  no mitigation of any kind; only friendly living players, capped at missing
  health. NF has no heal handler. Where: `spell/damage_calculator.ex` `heal/4`,
  `spell/support_effects.ex`. Status: designed.
- **Absorption:** same formula without crit; one pool per player (the largest
  unexpired grant), `durationTime` ms, taken before health. Where:
  `spell/support_effects.ex`. Status: designed.
- **ForcedMove (Gate):** moves the caster `dataBits02` metres (20) along its
  facing, height kept. Where: `spell/support_effects.ex`. Status: designed
  (data value, behaviour ours).
- **ProxyRandomExclusive:** weighted pick, so the Spellslinger auto-attack is
  50/50 Pistol Shot 1 / 2. Where: `spell/support_effects.ex`. Status: designed.
- **ModifySpellCooldown** modes: 0 sets remaining cooldown to value x full, 2
  adds value ms. Where: `spell/support_effects.ex`. Status: designed.
- **Spell search margin: 20 units** beyond a telegraph's radius when
  collecting candidate targets. Where: `spell/caster.ex` `@search_margin`.
  Status: designed, to tune.
- **Multi-tap (threshold) spells:** Update is sent with the new stage index (1
  after the first tap); after the last row Update then Clear; taps use the
  normal global cooldown (and queue); the cooldown starts on Clear. NF has
  only the packet models. Where: `spell/caster.ex`, see
  `docs/research/2026-10-10-spell-thresholds.md`. Status: designed, awaiting
  client check.
- **ChargeRelease:** the current stage fires 200 ms after the key is released
  unless pressed again (guards against the client's press/release pairs about
  100 ms apart). NF ignores releases. Where: `spell/caster.ex`
  `@release_grace`. Status: designed.
- **Default attack** follows the client: the Class table's
  `spell4IdAttackPrimary00` with a weapon in slot 16, else
  `spell4IdAttackUnarmed00`. NF reads the packet and does nothing. Where:
  `spell/default_attack.ex`. Status: designed (from client decomp).
- **UnderSpell (15) and Spell221 prerequisites:** 221 is read as "on the
  Limited Action Set" (from the Warrior auto-attack's proxy chain); UnderSpell
  is never true because units track no auras yet. Where:
  `spell/prerequisite.ex`. Status: designed, revisit with the aura framework.
- **InCombat prerequisite (28)** is evaluated (NF has no handler): players are
  "in combat" while on a creature's threat list. Where: `spell/prerequisite.ex`,
  `zone/instance.ex` `update_players_in_combat/1`. Status: designed.
- **Property modifiers end with their aura.** NF never removes them. Where:
  `spell/property_modifiers.ex`. Status: NF deviation.
- **Default hit radius 1.0** for units with none (NF's default). Where:
  `spell/unit.ex`. Status: NF-default.
- **Player max health in ServerEntityCreate is `200 + 50 x level`**, a
  "simple formula for now", while the zone's authoritative value comes from
  `PlayerProperties` (BaseHealth 200 per level plus gear). The two disagree, so
  the client's own health ceiling is not the server's. Where:
  `bezgelor_protocol/packets/world/server_entity_create.ex`. Status: designed
  placeholder, to replace (see inventory research TODO on
  ServerEntityPropertiesUpdate).

## Combat: creatures

- **Aggro range: 15 units** (plus both hit radii), for hostile factions only;
  neutral creatures only fight back. Basis: period feel; no table. Where:
  `zone/creature_combat.ex` `@aggro_range`. Status: to tune.
- **Leash: 40 units** from where combat started; on leash the creature drops
  threat, runs home and heals to full. Where: `@leash_range`. Status: to tune.
- **Minimum attack interval: 2500 ms**, alternating attacks #1 and #2 (the
  "#2" is found by description). Basis: at the auto-attack's 1.5 s global
  cooldown, swings went missing in the client (2026-10-10 test). Where:
  `@min_attack_interval`. Status: designed.
- **Fallbacks when a creature has no auto-attack spell data:** reach 5.0
  units, interval 2000 ms, run speed 7.0. Where: `@default_attack_interval`,
  `@default_run_speed`, `profile/1`. Status: designed.
- **Chase:** run at Creature2ModelInfo runLand speed; re-path when the target
  moves 1.5 units; stop 0.75 inside reach. Where: `@repath_distance`,
  `@reach_margin`. Status: designed.
- **Creature auto-attack per family** (`creature_auto_attacks.json`): matched
  by family, alias or prefix; humanoids use Spell4 5960; objects get none and
  never fight. Where: `tools/tbl_extractor/extract_game_data.py`
  (`HUMANOID_AUTO_ATTACK`). Status: designed.
- **Crowd control on creatures:** Stun, Sleep, Polymorph, Fear, Hold,
  Knockdown, Disable and Subdue stop all action; Root stops movement; Disarm
  and Silence stop attacks. Where: `zone/creature_combat.ex`
  `@cc_incapacitate`, `@cc_root`, `@cc_no_attack`. Status: designed.
- **Combat stance on entering and leaving combat** (StandState and Sheathed)
  as NF's UpdateCombatState does, for creatures only; players are left to the
  client. Status: NF port, pending #62.
- **Creature AI tick: 250 ms** for combat and player regeneration; idle
  movement every 4th tick (1 s). Where: `zone/instance.ex`
  `@creature_tick_ms`, `@idle_ticks`. Status: designed.
- **Idle behaviour:** creatures with no spline stand still (as NF spawns without
  an entity_spline); wandering is opt-in per spawn. When on: radius 10, speed
  2.0, at least 5 s between wanders, a 50% chance per tick once the cooldown
  has passed ("higher chance makes creatures more active for testing").
  Waypoint patrols default to 3.0 u/s (2.0 in the AI's own default). Where:
  `bezgelor_core/ai.ex` `new/2`, `should_wander?/2`; `zone/creatures.ex`
  `patrol_opts/3`. Status: designed, to tune.
- **Auto-spline guess:** a spawn with `auto_spline: true` takes the nearest
  spline within 15 units. Where: `zone/creatures.ex` `find_auto_spline`.
  Status: designed, opt-in.
- **Spawn faction:** Faction1 from the spawn, Faction2 as fallback;
  `:hostile` for creatures built from raw data. Where: `zone/creatures.ex`.
  Status: designed.
- **Creature template fallbacks** (only when a spawn lacks its own): respawn
  60 s, level random within the tier's band (tier 1: 1-10, 2: 10-20, 3: 20-35,
  4: 35-50), health `(50 + 20 x level)` x tier x difficulty multipliers, damage
  `(5 + level) .. (10 + 2 x level)`, aggro 15 and leash 40 for aggressive AI.
  The real health and level come from CreatureLevel/properties and the
  spawn's level stat; only the respawn time and the unused damage numbers are
  live. Where: `zone/creatures.ex` `build_template_from_data/3`,
  `tier_to_level/1`, `calculate_max_health/3`, `calculate_damage/2`. Status:
  designed placeholders.
- **Legacy template XP (`level x 10`)** in `Zone.CreatureDeath` is not the
  XP players get; `KillExperience` is. Status: designed, dead path.

## Death, corpses, respawn

- **Corpse despawn:** min(30 s, respawn / 2), so a corpse never visibly stands
  up. Where: `zone/creatures.ex` `@corpse_ms`, `corpse_ms/1`. Status: designed.
- **Respawn re-introduction:** the creature is shown again to players within
  200 units. Where: `zone/instance.ex` `@view_range`. Status: designed.
- **Resurrection: Wake Here at 50% health**, in place, free (NF). No
  graveyard, no resurrection sickness, no durability loss. Where:
  `zone/instance.ex` `resurrect_player/3`. Status: NF-default.
- **Out-of-combat health regeneration: MaxHealth / 200 every 0.25 s tick
  (0.5% per tick, about 2% per second), only while out of combat.** NF's
  `UnitEntity.HandleStatUpdate` heals the same amount but in combat too; we
  stop it in combat because a level 3 Warrior would out-heal a same-level
  creature. Creatures heal fully when they evade instead. Where:
  `zone/instance.ex` `regenerate_players/1`. Status: NF deviation (rate from
  NF, in-combat suppression ours). *Corrected from the seed: the 2% is NF's
  formula, not our own, and the combat gate was missing.*
- **Dead players can't teleport** ("You can't teleport while dead."); NF would
  keep them dead across the teleport, here the ghost lives in the zone
  being left. Where: `bezgelor_protocol/teleport.ex`. Status: NF deviation.

## Experience and progression

- **Kill XP** = BaseQuestXpPerLevel (of the creature's level) x 0.2 x
  Creature2Difficulty `clusterContributionValueDifficulty` x level modifier,
  where the modifier is +10% per level the creature is above the player, -10%
  per level below, clamped to 50-150%, and **creatures 6 or more levels below
  give nothing** ("grey"). A standard level 3 creature gives 24 XP to a level
  3 player. Basis: no kill-XP data exists (NF TODO). Where:
  `kill_experience.ex` `@kill_fraction`, `@grey_levels`, `level_modifier/1`.
  Status: designed, to tune. *Corrected from the seed: it omitted the level
  modifier and grey cut-off.*
- **Rested XP:** 5% of the current level's span per hour offline, after the
  first 15 minutes, capped at 1.5 levels' worth. Kills take NF's 50% bonus out
  of the pool (NF gives the bonus unconditionally); quest XP doesn't use it.
  Rest areas (cities, housing) aren't distinguished. Where:
  `bezgelor_protocol/rested_xp.ex` `@per_hour`, `@grace_seconds`,
  `@cap_levels`; `quest/experience.ex`. Status: designed.
- **Level cap 50** (XpPerLevel); no signature (subscriber) XP bonus. Where:
  `quest/experience.ex` `@max_level`. Status: NF-default.
- **`!character level N` grants the XP the level needs** instead of setting the
  level directly (NF), so the level-up path runs. Where:
  `handler/client_chat_handler.ex`. Status: NF deviation.
- **Persistence of XP is immediate** (quest log writes go through at once); NF
  saves on a timer. Status: NF deviation.
- **Dead code:** `BezgelorCore.Experience` (100 x level^2 curve, cap 60,
  level-difference table), `CharacterStats`, `Chat.range/1` (30 / 100 units)
  are unused and contradict the live values. Status: basis unknown, candidates
  for deletion.

## Loot

- **Kill credits:** 2 + level^1.6 x 2 x difficulty weight (copper); about 11
  for a standard level 3 creature. Where: `kill_loot.ex` `roll/3`. Status:
  designed, to be replaced by the F5 loot tables.
- **Family junk item 50% of the time**, straight into the bag: a junk item
  (Item2 family 25, category 94) named after the creature's model family, with
  the power level nearest the creature's level. Humanoids and unmatched
  families drop credits only. Where: `kill_loot.ex` `@junk_chance`,
  `@junk_family`, `@junk_category`. Status: designed, to be replaced by F5.
- **Loot goes straight to the killer's bag and purse** (no corpse loot window,
  no group loot rules; the loot-rules UI changes a setting nothing reads).
  Where: `kill_loot.ex`, `group/zone_hooks.ex`. Status: designed.
- **Need/greed priorities 100 / 50, roll 1-100, luck bonus 1% per 10 luck,
  "all classes wear specific armor types"** in the older loot-rules module.
  Where: `loot/loot_rules.ex`. Status: basis unknown (pre-NF scaffolding).
- **Equipment drop quality tiers** (Good 3 .. Legendary 6) and families.
  Where: `equipment_drops.ex`. Status: basis unknown (scaffolding).

## Classes and resources

- **Focus pool: 1000** for Esper, Medic and Spellslinger, regenerating 1.1%
  of the pool per second in and out of combat (UnitProperty2 default 0.011 for
  properties 107/108). Basis: no starting item gives BaseFocusPool and NF seeds
  none; costs at levels 1-6 run 16 to 152. Where:
  `spell/player_properties.ex` `@focus`. Status: designed.
- **Spell Power** (Spellslinger) regenerates **5% of the cap per second** and
  starts full. Basis: NF has no rate (ResourceRegenMultiplier_4 is unseeded).
  Where: `spell/player_properties.ex` `@class` (property 20). Status: designed,
  to tune.
- **Suit Power** (Stalker) regenerates 3.5% per second (NF's seed, property
  19). **Starting full** for Suit Power, Spell Power and Focus is ours; NF has
  no vitals. Where: `spell/vital.ex` `@regenerating`, `initial/1`. Status:
  NF-default (rate), designed (start full).
- **Kinetic Energy, Volatility, Psi Points, Actuators start at 0 and never
  regenerate**; NF's "Warrior kinetic regen 1.0" seed (property 17) is ignored.
  Where: `spell/vital.ex`. Status: designed.
- **Resource decay out of combat** (Kinetic Energy / Volatility / Psi) is not
  implemented. Status: designed gap.
- **Pulse Blast casts "Add 15 Volatility" (Spell4 42148)** when its last phase
  executes. The tooltip names it but no table links it. Where:
  `spell/designed_links.ex` `@links`. Status: designed.
- **`!character resource <vital> <amount>`** (GM) edits a class resource. Not
  in NF. Where: `handler/client_chat_handler.ex`. Status: designed.

## Quests

- **Area objectives** (EnterArea, marker-only ActivateEntity) complete when the
  player is inside a `worldLocationsIdIndicator` WorldLocation2 marker:
  horizontal distance <= max(radius, **15**), vertical <= `maxVerticalDistance`
  or max(radius, **20**) when that is 0. Basis: the real trigger volumes are in
  map files we don't have. Where: `quest/objective_rules.ex` `@min_radius`,
  `@min_height`. Status: designed, ask for client feedback.
- **Trigger volumes from WorldLocation2:** radius <= 1.0 is widened to 3.0.
  Where: `trigger_manager.ex` `@default_radius`. Status: designed.
- **CollectItem drops:** each kill of a creature in the objective's target
  group drops 1 quest item while the objective is short. Basis: no drop data.
  Where: `zone/player_quests.ex` `quest_drops/2`. Status: designed.
- **Turn-in takes the collected items** (NF doesn't). Where:
  `quest/quest_log.ex` `complete/5`. Status: NF deviation.
- **CollectItem progress is the bag count** and can fall while the quest is
  active. Status: designed.
- **A 3-kill objective completes on the third kill** (progress
  `floor(kills x 1000 / count)`, exactly 1000 on the last). NF stops at 999
  per mille. Where: `quest/quest_log.ex`. Status: NF deviation.
- **A quest without objectives is Achieved on accept** (NF: on the next
  objective event). Status: NF deviation.
- **Hidden objectives nothing can drive** (hidden flag, no data, no target
  group, no marker) complete along with the quest's other objectives.
  Status: designed.
- **Kill credit goes to everyone on the threat list** (NF), plus group members
  (see Groups). Status: NF-default.
- **VirtualCollect** advances on activating or killing a creature of its
  TargetGroup; TargetGroup type 11 (a group of groups) is expanded recursively;
  EnterZone also credits a zone's parents. Where: `quest/relations.ex`,
  `quest/objective_rules.ex`. Status: designed (NF caches only type 1).
- **SpellSuccess, QuestAdvanceObjective (spell effect 0x2A, advances by
  `dataBits02`), CompleteQuest** objectives are handled although NF has no
  handlers. Where: `spell/caster.ex`, `quest/objective_rules.ex`. Status:
  designed.
- **Communicator:** server-started calls (Flags & 1) are sent only when they
  deliver a quest, on ClientZoneChange into the row's WorldZone; message-only
  calls are not sent (they would repeat at every zone entry). Where:
  `quest/communicator.ex`. Status: designed.
- **Quest writes go through immediately** (not on a timer). Status: NF
  deviation (see Experience).
- **Quest sharing:** the offer goes to the sharer's group members in the same
  zone instance (or the named player if ungrouped) who don't have the quest
  active or completed; valid **5 minutes**; accepting needs no giver in sight,
  prerequisites still apply. NF checks shareability and stops at a TODO. Where:
  `group/quest_share.ex` `@offer_ms`. Status: designed.
- **Quest view range 200 units** for givers/receivers and interactions. Where:
  `zone/instance.ex` `@quest_view_range`. Status: designed.

## Paths

- **Mission reward:** one fifth of the XP from the current path level to the
  next, at least 25 XP (GameFormula 378). "About five missions per path
  level", chosen so doing most of a zone's missions reaches path level 30
  around the level cap. Where: `path/missions.ex` `reward_xp/2`. Status:
  designed, to tune.
- **Episodes:** every mission of the player's faction in the current episode
  unlocks on arrival in its zone (live unlocked them by proximity or contact);
  the episode is the active path's whose `worldZoneId` is the player's zone or
  a parent. Where: `zone/player_paths.ex`. Status: designed.
- **Checklist missions** count each distinct unit once (one bit per unit
  guid), because some rows name one creature with count 5. Status: designed.
- **Mission progress** (Soldier kills / activations, Explorer checklists) is
  designed from the client's `GetNumCompleted` / `GetNumNeeded` /
  `GetMissionState`; NF has no path missions. Where: `path/missions.ex`.
  Status: designed.
- **Episode reward:** PathReward type 2 items on the last mission; type 1 is
  not understood and is not granted; titles are not granted (no title
  system). Where: `zone/player_paths.ex`. Status: designed.
- **Changing path leaves the old path's abilities in the client's book until
  relog** (no removal packet known). Status: designed gap.
- **Never-activated path age -365 days** in the path packets. Where:
  `bezgelor_protocol/path_packets.ex` `@never_activated_days`. Status: basis
  unknown.

## Travel and taxis

- **Taxi flight:** the player's own unit flies the route's spline at
  **30 u/s** (from the "Generic Speeder - Settler Mini-Taxi - Exile - Speed
  30" creature's name; the tables have no speed). Server position updates once
  a second. Where: `taxi.ex` `@flight_speed`; config
  `taxi_flight_speed`; `bezgelor_protocol/taxi_flight.ex` `@tick_ms`. Status:
  designed (already configurable).
- **Taxi fallback:** `config :bezgelor_world, taxi_flight: :teleport`
  teleports to the node at once after charging. Default `:spline`. Where:
  `handler/taxi_handler.ex`. Status: designed.
- **Fly the player's own unit, not a taxi vehicle** (retail seated the player
  on a vehicle creature that isn't in any table); ClientEntityCommand is
  ignored and teleports refused while flying; logout mid-flight lands the
  player at the destination. Where: `bezgelor_protocol/taxi_flight.ex`.
  Status: designed.
- **Price: what the client shows**, not `TaxiRoute.price`. Where:
  `handler/taxi_handler.ex`. Status: designed.
- **Taxi vendor range: 30 units** (VendorTooFar). NF has the error code and no
  check. Where: `handler/taxi_handler.ex` `@vendor_range`. Status: designed.
- **Cross-world taxis refused.** Status: designed gap.
- **Rapid Transport:** the price (`monCostRapidTransport`) isn't charged (NF
  has the same TODO); a GCD-blocked cast is queued; facing uses the entry's
  quaternion (NF always yaw 0); the Teleport effect runs after ServerSpellGo.
  Where: `bezgelor_world/handler/rapid_transport_handler.ex`,
  `spell/caster.ex`. Status: NF deviation.
- **Teleport destination bound:** 512 x 128 / 2 units from the origin (NF's map
  grid). Where: `bezgelor_protocol/teleport.ex` `@map_radius`. Status:
  NF-default.
- **ClientZoneChange drives zone bookkeeping** (NF ignores it and reads map
  files): session WorldZone, trigger volumes, EnterZone. Not sent: the "New
  Zone" chat line and zone tutorial. Where: `handler/zone_change_handler.ex`.
  Status: designed.
- **Recall / Stuck requests are decoded and logged only.** Status: designed gap.

## Groups

- **Group kill credit:** everyone on the threat list, plus their group
  members in the same zone instance who are alive and within **100 units** of
  the creature, get full kill XP (no split) and quest credit. Loot still goes
  to the killer. Where: `group/zone_hooks.ex` `@credit_range`. Status:
  designed, to tune.
- **A one-member group disbands** when its only invite is declined or
  expires (NF keeps it). Where: `group/core.ex`. Status: NF deviation.
- **Groups live in memory:** they survive logout (member flagged
  Disconnected) but not a server restart (NF uses a database). Status: NF
  deviation.
- **Only online players can be invited**, by name, case-insensitive. Status:
  designed.
- **Positions are sent on change** and when someone joins or logs in (NF:
  every member every second); housekeeping tick is 1 s. Where:
  `group/manager.ex` `@tick_ms`. Status: NF deviation.
- **Invites last 30 s; group size 5, raid 20** (NF). Where: `group/core.ex`
  `@invite_seconds`, `max_size/1`. Status: NF-default.
- **`ServerGroupMemberFlagsChanged.MemberIndex` is 0**, as in NF ("not sure").
  Status: NF-default, open question.

## Mounts

- **Dismount when hit by a creature** (stands in for retail's Daze CC; creature
  abilities aren't in any table), with a CombatLogMount "dismounted" entry.
  Where: `zone/instance.ex` `dismount_player(..., dismounted_by_damage: true)`.
  Status: designed.
- **Mount ability items at Ability slots 256 and up**, so class abilities keep
  the lower slots (ours are computed, not stored). Where:
  `bezgelor_protocol/ability_packets.ex` `@mount_slot_base`. Status: designed.
- **Riding speed modifiers last only while mounted.** NF never removes them.
  Where: `zone/mounts.ex` `@riding_spells`, `@mount_speed_multiplier`. Status:
  NF deviation.
- **Unlocked mounts are stored as a character collection** keyed by Spell4 id
  (NF stores them as character spells). Where: `BezgelorDb.Collections`.
  Status: NF deviation.
- **Mount entity stats Health 800, Level 3** are NF's placeholders ("temp").
  Where: `server_entity_create.ex` `mount/1`. Status: NF-default.
- **No riding skill or level requirement, no mount cooldowns, no passengers**;
  `!mount unlock` stands in for item use. Status: designed gap.
- **Pet XP share 25%** of the enemy's XP goes to a pet. Where:
  `bezgelor_protocol/handler/pet_handler.ex` `@pet_xp_share`. Status: basis
  unknown (pre-NF scaffolding).

## Inventory and vendors

- **Container sizes:** equipped 30, inventory 16, bank 32; bag slots 17-20,
  bank bags 21-30. Where: `inventory.ex` `@default_slots`. Status: NF-default.
- **CanMoveItem has no `IsInventoryFull(destination)` check**; an empty
  destination always has room. Status: NF deviation.
- **The displaced item must fit too** when a swap moves it into an Equipped
  slot; bag-for-bag swaps resize by the bag that ends up equipped. Where:
  `inventory.ex`. Status: NF deviation.
- **Purchases check room before charging** (NF charges, then fails and keeps
  the money). Where: `inventory.ex` `create/4`. Status: NF deviation.
- **Sell price is credited once** (NF pays an explicit price twice); **selling
  part of a stack reduces the stack** (NF deletes it all). Where: `vendor.ex`.
  Status: NF deviation.
- **Buyback list lives with the connection**, 30 minutes (as NF), checked when
  used, not on a tick; a full inventory on buyback sends ItemInventoryFull
  (NF: ServerGenericError). Where: `vendor.ex` `@buyback_lifetime_ms`. Status:
  NF deviation.
- **Vendors are keyed by creature id**, not NF entity id; stock comes from the
  single published NF vendor; the older generated `npc_vendors.json` only
  decides which creatures get the interaction flag. Where: `vendor.ex`,
  `entity_vendors.json`. Status: designed.
- **Prices:** buy `floor(7.5 x PL^2 x quality x multipliers)`, sell x 0.15,
  credits x `ceil(BuyPriceMultiplier)` (NF ItemInfo / GameFormula 1078, 1026).
  Status: NF-default.
- **ServerEntityVisualUpdate on every equipment change** (NF only on a visual
  slot change); visual slots 0-5 and 16. Where: `inventory.ex`
  `@visual_slots`. Status: NF deviation (harmless).
- **ServerItemError.ErrorCode is u32** (NF writes 64 bits). Status: NF
  deviation (the client reads 32).
- **Loot and quest additions don't merge stacks** (callers pass no
  `max_stack`) and send no ServerItemAdd yet. Status: designed gap.
- **Account currencies (vendor ExtraCost type 3) aren't modelled**; those
  purchases are refused. Status: designed gap.

## Chat and GM commands

- **`gm_commands_for_all: true` in `config/dev.exs`**: every account can run
  every `!` command in development. Without it, **one permission,
  `characters.teleport`, gates all commands** (teleport, character, item,
  currency, mount, creature, path), not just teleport as in NF's per-command
  RBAC. Where: `handler/client_chat_handler.ex` `allowed?/1`; `config/dev.exs`.
  Status: designed (prod stays closed by default).
- **Command set beyond NF:** `!character resource`, `!mount unlock|summon|
  dismount`, `!creature attack <spell4Id>` (retargets the targeted creature's
  attack), `!path mission complete|xp|activate|unlock`, `!item add <id>
  [qty]` (ignores level, class and race requirements), `!currency character
  add credits`, `!help`. Where: `handler/client_chat_handler.ex`. Status:
  designed, dev-only in practice.
- **`!character xp`** grants with ExpReason Cheat; **`!character level`** takes
  2-50. Status: NF-default / NF deviation (see Experience).
- **Non-command chat:** Say, Yell and Emote reach players within **155 units**
  (NF GlobalChatManager); Zone chat reaches the zone; other channels are not
  ported. Where: `zone/instance.ex` `@local_chat_distance`. Status:
  NF-default.
- **Chat limits:** 1024 characters per line, 4096 per string, 64 per name.
  Where: `bezgelor_protocol/validation.ex`. Status: basis unknown (hardening
  limits, not from the client).

## Network and session

- **Creature visibility: send at 200 units, forget at 220**, re-check after
  moving 8 units or 1 s. Where: `bezgelor_protocol/creature_view.ex`
  `@view_range`, `@forget_range`, `@sync_distance`, `@sync_interval_ms`.
  Status: designed, to tune (retail's view range isn't known).
- **Player position saved at most every 5 s.** Where:
  `handler/movement_handler.ex` `@position_save_interval_ms`. Status:
  designed.
- **Speed anti-cheat:** mounted limit 25, absolute 35 units/s, flag after 3
  violations in 60 s. Where: `handler/movement_speed_update_handler.ex`.
  Status: basis unknown (checked against no client data).
- **Auth rate limit: 5 attempts per minute per IP.** Where:
  `handler/auth_handler.ex`. Status: designed.
- **Character creation limits:** names 3-24 characters, letters first, up to
  100 customisations, 200 bones in [-10, 10]. Where:
  `handler/character_create_handler.ex`. Status: designed (name rules are not
  the client's).
- **Expected client build 16042**; realm id 1, group 21; the realm list is
  always this one realm. Where: `connection.ex`, `handler/auth_handler.ex`.
  Status: NF-default.
- **Zone call timeout 10 s; at most 20-50 zones start concurrently** (4-8+
  cores). Where: `zone/instance.ex` `@call_timeout`; `zone/manager.ex`
  `@max_concurrent_zone_starts`. Status: designed.
- **Tutorial arkship worlds (1634 Gambler's Ruin, 1537 Destiny) are always
  started** even with no spawn data. Where: `zone/manager.ex`
  `@tutorial_worlds`. Status: designed.
- **One instance per zone** for the open world, instance 1. Where:
  `bezgelor_protocol/handler/world_entry_handler.ex`. Status: designed.
- **Buff manager shards: 8.** Where: config `:buff_manager_shards`. Status:
  designed.

## Economy

- **Storefront mode toggle**, defaulting to **paid**, with currency granted
  by GM command; service tokens work the same way. Status: user decision.
  *Basis unknown in code: no `:storefront_mode` key or reference exists
  anywhere in `apps/` or `config/` at the time of this sweep, so it is
  recorded intent, not an implemented toggle.*
- **Respec gold cost 10_00 (10 silver), crafting limits 2 / gathering 3,
  strict stations, character-scoped discovery, first-tap nodes with a 5 s
  shared window.** Where: `config/config.exs` `:tradeskills`,
  `tradeskill_config.ex`. Status: designed (feature toggles, user-tunable).
- **Gathering node tap duration 10 s; crafting overcharge up to 3.** Where:
  `gathering/gathering_node.ex`, `crafting/crafting_session.ex`. Status: basis
  unknown.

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
- **Lockout daily reset 10:00 server time**, weekly reset Tuesday (config).
  Where: `instance/lockout_manager.ex`, config `:lockouts`. Status: designed.
- **Mythic+ keystones and affixes are our own invention** (WildStar had
  Challenge dungeons): Fortified +30% trash health / +20% damage, Tyrannical
  +40% boss health / +15% damage, a 5 s death penalty, season 1. Where:
  `mythic_plus/affix.ex`, `mythic_run.ex` `@death_penalty`, `mythic_manager.ex`
  `@current_season`, config `:mythic_plus`. Status: designed, to tune.
- **Boss ability check every 100 ms.** Where: `instance/boss_encounter.ex`
  `@ability_tick_interval`. Status: designed.
- **Group finder: match every 5 s, 30 s to confirm.** Where:
  `group_finder/group_finder.ex`. Status: designed.

## PvP

All of this is pre-NF scaffolding from the phase 11 plan
(`docs/plans/phase11_pvp_fj_design.md`), not from client tables. Status for
every item: designed, to tune.

- **Rating:** start 1500, bounds 0-5000, K-factor 40 (new), 24 (established),
  16 (veteran). Where: `pvp/rating.ex`.
- **Rating decay:** 50 points per week of inactivity above 2000, floor 2000,
  checked daily (Tuesday). Where: `pvp/rating_decay.ex`,
  `pvp/season_scheduler.ex`.
- **Seasons last 12 weeks.** Where: `pvp/season.ex`.
- **Deserter:** 15 minutes, doubling per stack to a 1 h cap, 5 stacks. Where:
  `pvp/deserter.ex`.
- **Queues:** arena rating window 100 widening by 50 every 30 s up to 500, max
  wait 10 min (battlegrounds 30 min, 4-10 per team), pop check every 5 s.
  Where: `pvp/arena_queue.ex`, `pvp/battleground_queue.ex`.
- **Matches:** arena 30 s prep, 10 min rounds, dampening from 5 min; battleground
  60 s prep, 20 min, score limit 1600; warplot 2 min prep, 40 min, 5000 to win.
  Where: `pvp/arena_instance.ex`, `battleground_instance.ex`,
  `warplot_instance.ex`.
- **Duels:** 30 s to accept, 5 s countdown, 40-unit boundary with 5 s grace,
  10 min cap. Where: `pvp/duel_manager.ex`.
- **PvP respawn:** 30 s base, 15 s waves, 3 s graveyard protection. Where:
  `pvp/respawn.ex`.

## Logging, testing and tooling

- **The headless client oracle-checks each received batch in parallel**
  (one emulator process per packet). Status: designed.
- **Event scheduler checks every 60 s** and "simulates with a random check" for
  some conditions. Where: `event_scheduler.ex`. Status: basis unknown
  (scaffolding).
- **`docs/protocol_deviations.md`** lists where we differ from NF on the wire
  (for example 4-bit versus 64-bit enums); those are bugs in NF, not designed
  values, and are not repeated here.
