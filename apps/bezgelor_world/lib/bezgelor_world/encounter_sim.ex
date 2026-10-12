defmodule BezgelorWorld.EncounterSim do
  @moduledoc """
  The encounter simulator (Wave E, Level 3 tooling): a scripted headless
  group of five bot players with simple role logic (a tank, a healer and three
  damage dealers) fights one encounter **in a real zone instance**: the
  instance's own spawns, map script and encounter scripts, the real spell
  pipeline for every ability on both sides, the real AI, threat, interrupt
  armor and Moments of Opportunity. It reports time to kill, damage taken,
  deaths and wipes, the phases reached and which mechanics hit whom.

      report = BezgelorWorld.EncounterSim.run(world_id: 382, encounter: "blade_wind")

  Options (`run/1`):

    * `:world_id`, `:encounter` - the instance (its `BezgelorData.Instances`
      document) and the encounter id in it (required);
    * `:difficulty` - `:normal` (default) or `:veteran`;
    * `:level` - the bots' level (default the instance's normal creature
      level); `:group` - `[%{role, class}]` (default `default_group/0`);
    * `:attempts` - pulls before giving up (default 3); `:time_limit_ms` per
      pull (default 600 s);
    * `:dodge` - the chance a bot steps out of a telegraph it stands in
      (default 0.7); `:tick_ms` - the bots' decision interval (default 400);
    * `:strategy` - the `EncounterSim.Strategy` module (default by world:
      `Strategies.StormtalonsLair` for 382, else the plain default);
    * `:map_args` - the map script's args (Stormtalon's Lair: `%{miniboss:
      :drift_catcher}`); `:seed` - the bots' dodge rolls;
    * `:boss_health`, `:boss_damage_scale` - what-if tuning on top of the
      encounter's own (and short tests).

  The bots have unlimited resources (their output is paced by the global
  cooldown, ability cooldowns and cast times) and wear level-appropriate quest
  gear (`EncounterSim.Kit`). Everything they do goes through the zone's public
  API (`Zone.Instance.cast_spell/3`, `player_moved/4`): nothing is faked on
  the zone's side. Its numbers come from `:telemetry`: the creature-spell
  event of the scripting layer, the event stream's combat events and the
  encounter events.

  The report is a map (see `EncounterSim.Report` for the published JSON and
  Markdown). Time is real: a pull lasts as long as it would in the game.
  """

  require Logger

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorData.Instances
  alias BezgelorWorld.EncounterSim.{Bot, Kit}
  alias BezgelorWorld.Script.Registry
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @telemetry [
    [:bezgelor, :script, :creature_spell],
    [:bezgelor, :combat, :damage_taken],
    [:bezgelor, :combat, :damage_dealt],
    [:bezgelor, :combat, :healing],
    [:bezgelor, :combat, :death],
    [:bezgelor, :combat, :moment_of_opportunity],
    [:bezgelor, :encounter, :phase],
    [:bezgelor, :encounter, :mechanic],
    [:bezgelor, :encounter, :reset],
    [:bezgelor, :encounter, :defeated],
    [:bezgelor, :encounter, :engaged]
  ]
  @resources [{6, 1_000}, {8, 100}, {9, 100}, {15, 1_000}]
  @ranges %{1 => 3.5, 5 => 3.5, 4 => 12.0, 2 => 20.0, 3 => 20.0, 7 => 20.0}
  @class_names %{1 => "Warrior", 2 => "Engineer", 3 => "Esper", 4 => "Medic", 5 => "Stalker", 7 => "Spellslinger"}

  @doc "Tank Warrior, healer Medic, damage Stalker, Spellslinger and Engineer (melee, ranged, ranged)."
  def default_group do
    [
      %{role: :tank, class: 1},
      %{role: :healer, class: 4},
      %{role: :dps, class: 5},
      %{role: :dps, class: 7},
      %{role: :dps, class: 2}
    ]
  end

  @doc "Run the simulation (see the moduledoc); returns the report."
  @spec run(keyword() | map()) :: map()
  def run(opts) do
    opts = Map.new(opts)
    world_id = Map.fetch!(opts, :world_id)
    encounter_id = Map.fetch!(opts, :encounter)
    doc = Instances.for_world(world_id) || raise ArgumentError, "no instance data for world #{world_id}"
    encounter = Enum.find(doc["encounters"] || [], &(&1["id"] == encounter_id)) || raise ArgumentError, "no encounter #{encounter_id}"
    difficulty = Map.get(opts, :difficulty, :normal)
    level = Map.get(opts, :level) || level_of(doc, difficulty)
    strategy = Map.get(opts, :strategy) || default_strategy(world_id)

    sim = %{
      world_id: world_id,
      encounter_id: encounter_id,
      encounter: encounter,
      boss_ids: boss_ids(encounter),
      boss_id: boss_id(encounter, difficulty),
      difficulty: difficulty,
      level: level,
      strategy: strategy,
      tick_ms: Map.get(opts, :tick_ms, 400),
      dodge: Map.get(opts, :dodge, 0.7),
      seed: Map.get(opts, :seed, 1),
      attempts: Map.get(opts, :attempts, 3),
      time_limit_ms: Map.get(opts, :time_limit_ms, 600_000),
      engage_delay_ms: Map.get(opts, :engage_delay_ms, 2_000),
      anchor: anchor(doc, encounter_id)
    }

    zone = start_zone(sim, Map.get(opts, :map_args))
    handler = "encounter-sim-#{System.unique_integer([:positive])}"
    me = self()
    {_, instance_id} = zone

    :telemetry.attach_many(handler, @telemetry, &__MODULE__.handle_telemetry/4, %{pid: me, instance_id: instance_id})

    try do
      bots = enter_bots(zone, sim, Map.get(opts, :group, default_group()))
      sim = Map.merge(sim, %{zone: zone, bots: bots, starts: starts(sim.anchor, bots)})
      strategy.prepare(zone, encounter_id, bots)
      Process.sleep(300)
      override_boss(sim, opts)
      attempts = attempt_loop(sim, 1, [])
      report(sim, attempts)
    after
      :telemetry.detach(handler)
      {world, instance} = zone
      InstanceSupervisor.stop_instance(world, instance)
    end
  end

  @doc false
  # Telemetry handler (runs in the emitting process): forward this instance's events.
  def handle_telemetry(event, measurements, meta, %{pid: pid, instance_id: instance_id}) do
    case Map.get(meta, :instance_id) do
      id when id in [nil, instance_id] -> send(pid, {:sim_telemetry, event, measurements, meta})
      _ -> :ok
    end
  end

  defp default_strategy(382), do: BezgelorWorld.EncounterSim.Strategies.StormtalonsLair
  defp default_strategy(_), do: BezgelorWorld.EncounterSim.Strategies.Default

  defp level_of(doc, :veteran), do: get_in(doc, ["level", "veteran_creature_level"]) || 50
  defp level_of(doc, _), do: get_in(doc, ["level", "normal_creature_level"]) || 20

  defp boss_ids(%{"creature_id" => %{} = ids}), do: ids |> Map.values() |> Enum.filter(&is_integer/1)
  defp boss_ids(%{"creature_id" => id}) when is_integer(id), do: [id]

  defp boss_id(%{"creature_id" => %{} = ids}, difficulty), do: ids[Atom.to_string(difficulty)] || ids["normal"]
  defp boss_id(%{"creature_id" => id}, _), do: id

  # The boss's spawn (or, for a boss summoned by its map script, its encounter's first spawn).
  defp anchor(doc, encounter_id) do
    spawn =
      Enum.find(doc["spawns"] || [], &(&1["encounter"] == encounter_id and &1["role"] in ["boss", "miniboss"])) ||
        Enum.find(doc["spawns"] || [], &(&1["encounter"] == encounter_id))

    case spawn do
      %{"position" => [x, y, z]} -> {x / 1, y / 1, z / 1}
      _ -> {0.0, 0.0, 0.0}
    end
  end

  # -- the zone -------------------------------------------------------------------------

  # A real instance of the world, with the registry's scripts (the map script
  # may take `map_args`, e.g. which miniboss spawns).
  defp start_zone(sim, map_args) do
    instance_id = 800_000 + System.unique_integer([:positive])

    scripts =
      for b <- Registry.all(), b.type in [:creature, :map], b.type == :creature or b.id == sim.world_id do
        args = if b.type == :map and map_args, do: map_args, else: b.args
        {b.type, [b.id], b.module, args}
      end

    zone_data = %{
      id: sim.world_id,
      name: "Encounter simulator",
      instance: %{kind: :dungeon, difficulty: if(sim.difficulty == :veteran, do: 1, else: 0), owner: {:solo, 0}},
      scripts: scripts
    }

    {:ok, _pid} = InstanceSupervisor.start_instance(sim.world_id, instance_id, zone_data)
    zone = {sim.world_id, instance_id}
    _ = Instance.info(zone)
    zone
  end

  defp enter_bots(zone, sim, group) do
    group
    |> Enum.with_index()
    |> Enum.map(fn {%{role: role, class: class}, index} ->
      id = 9_400_000 + System.unique_integer([:positive])
      guid = EntityId.player(id)
      start = start_for(sim.anchor, index)

      entity = %Entity{
        guid: guid,
        type: :player,
        name: "Sim#{index}",
        level: sim.level,
        position: start,
        rotation: {0.0, 0.0, 0.0},
        health: 1,
        max_health: 1
      }

      character = %{
        id: id,
        name: "Sim#{role}#{index}",
        race: 1,
        sex: 0,
        flags: 0,
        class: class,
        level: sim.level,
        faction_id: 167,
        login: false,
        equipped: Kit.gear(class, sim.level)
      }

      me = self()
      conn = spawn(fn -> sink(me, guid) end)
      :ok = Instance.enter(zone, entity, character, conn)

      %{
        guid: guid,
        character_id: id,
        role: role,
        class: class,
        index: index,
        kit: Kit.abilities(class, sim.level),
        range: Map.get(@ranges, class, 15.0),
        connection: conn
      }
    end)
  end

  # A connection that drops what the zone sends (the sim reads the zone's
  # state), except refused casts, which it reports (`cast_failures`).
  defp sink(sim, guid) do
    receive do
      :stop ->
        :ok

      {:"$gen_cast", {:send_packet, :server_spell_cast_result, data}} ->
        r = BezgelorProtocol.PacketReader.new(data)

        with {:ok, _id, r} <- BezgelorProtocol.PacketReader.read_uint32(r),
             {:ok, spell4, r} <- BezgelorProtocol.PacketReader.read_bits(r, 18),
             {:ok, result, _} <- BezgelorProtocol.PacketReader.read_bits(r, 9) do
          send(sim, {:sim_cast_failed, guid, spell4, result})
        end

        sink(sim, guid)

      _ ->
        sink(sim, guid)
    end
  end

  defp start_for({x, y, z}, index), do: {x + 28.0, y, z + (index - 2) * 2.0}

  defp starts(anchor, bots), do: Map.new(bots, &{&1.guid, start_for(anchor, &1.index)})

  # What-if tuning (and short tests): `boss_health`, `boss_damage_scale` on the
  # boss as it stands, through the same actions its encounter's `tuning` uses.
  defp override_boss(sim, opts) do
    health = Map.get(opts, :boss_health)
    scale = Map.get(opts, :boss_damage_scale)

    if health || scale do
      state = zone_state(sim.zone)

      for {guid, c} <- state.zone_creatures.creatures, c.entity.creature_id in sim.boss_ids do
        Instance.update_creature(sim.zone, guid, fn c ->
          c = if health, do: %{c | entity: %{c.entity | health: health, max_health: health}}, else: c

          if scale do
            base = BezgelorWorld.CreatureProperties.properties(c.entity.creature_id, c.entity.level || 1)
            props = Map.new([141, 142, 143], &{&1, (base[&1] || 1.0) * scale})
            %{c | entity: Map.put(c.entity, :properties, Map.merge(Map.get(c.entity, :properties) || %{}, props))}
          else
            c
          end
        end)
      end
    end

    :ok
  end

  # -- pulls ---------------------------------------------------------------------------

  defp attempt_loop(sim, n, acc) when n > sim.attempts, do: Enum.reverse(acc)

  defp attempt_loop(sim, n, acc) do
    Logger.info("[EncounterSim] #{sim.encounter_id} attempt #{n}")
    flush_telemetry()
    attempt = run_attempt(sim, n)
    acc = [attempt | acc]

    case attempt.result do
      :killed ->
        Enum.reverse(acc)

      _ ->
        recover(sim)
        attempt_loop(sim, n + 1, acc)
    end
  end

  defp run_attempt(sim, n) do
    started = now()
    stats = %{engaged_at: nil, mechanics: %{}, casts: %{}, events: [], phases: [], damage_taken: %{}, damage_dealt: %{}, healing: %{}, deaths: %{}, moo: 0, by_source: %{},
              cast_failures: %{}, actions: %{}, boss_min: 100.0}
    {result, stats, snap} = tick(sim, stats, 0, started)
    duration = (now() - (stats.engaged_at || started)) / 1000

    %{
      attempt: n,
      result: result,
      duration_s: Float.round(duration, 1),
      # The lowest it got (after a wipe it is back at full health).
      boss_health_pct: if(result == :killed, do: 0.0, else: Float.round(stats.boss_min / 1, 1)),
      boss_max_health: snap && snap.boss && snap.boss.max_health,
      stats: stats
    }
  end

  defp tick(sim, stats, tick, started) do
    stats = drain(sim, stats)
    snap = snapshot(sim, stats, tick)

    stats =
      if stats.engaged_at == nil and snap.boss && snap.boss.in_combat?, do: %{stats | engaged_at: now()}, else: stats

    stats = if snap.boss, do: %{stats | boss_min: min(stats.boss_min, snap.boss.health_pct)}, else: stats

    alive = Enum.count(Map.values(snap.players), & &1.alive?)

    cond do
      snap.boss != nil and not snap.boss.alive? and stats.engaged_at != nil ->
        {:killed, drain(sim, stats), snap}

      alive == 0 ->
        Process.sleep(500)
        {:wiped, drain(sim, stats), snap}

      now() - started > sim.time_limit_ms ->
        {:timeout, drain(sim, stats), snap}

      true ->
        opts = %{dodge: sim.dodge, seed: sim.seed, tick_ms: sim.tick_ms, engage_delay_ms: sim.engage_delay_ms}
        snap = %{snap | engaged_at: stats.engaged_at}

        decided =
          for bot <- sim.bots do
            if rem(tick, 4) == 0, do: for({vital, amount} <- @resources, do: Instance.change_vital(sim.zone, bot.guid, vital, amount))
            actions = Bot.decide(bot, snap, sim.strategy, opts)
            Enum.each(actions, &apply_action(sim, bot, &1))
            actions
          end

        stats =
          decided
          |> List.flatten()
          |> Enum.reduce(stats, fn a, st -> update_in(st, [:actions], &Map.update(&1, elem(a, 0), 1, fn n -> n + 1 end)) end)

        Process.sleep(sim.tick_ms)
        tick(sim, stats, tick + 1, started)
    end
  end

  defp apply_action(sim, bot, {:move, position}), do: Instance.player_moved(sim.zone, bot.guid, position, {0.0, 0.0, 0.0})

  defp apply_action(sim, bot, {:cast, base, target}) do
    Instance.set_target(sim.zone, bot.guid, target)
    face(sim, bot, target)
    Instance.cast_spell(sim.zone, bot.guid, %{spell4_base_id: base, target_id: target, client_cast_id: :rand.uniform(1_000_000)})
  end

  # Face the target before casting (frontal abilities).
  defp face(sim, bot, target) do
    with {:ok, %{position: from}} <- Instance.get_entity(sim.zone, bot.guid),
         to when to != nil <- unit_position(sim, target) do
      # (NexusForever GetAngle is the facing yaw itself.)
      yaw = BezgelorCore.Telegraph.angle_to(from, to)
      Instance.player_moved(sim.zone, bot.guid, from, {yaw, 0.0, 0.0})
    end
  end

  defp unit_position(sim, guid) do
    case Instance.get_creature(sim.zone, guid) do
      %{entity: %{position: p}} ->
        p

      _ ->
        case Instance.get_entity(sim.zone, guid) do
          {:ok, %{position: p}} -> p
          _ -> nil
        end
    end
  end

  # After a wipe: wait for the boss to reset, bring the group back, full health, at the start.
  defp recover(sim) do
    wait_reset(sim, 40)

    for bot <- sim.bots do
      Instance.resurrect(sim.zone, bot.guid, 1)
    end

    Process.sleep(500)

    for bot <- sim.bots do
      Instance.update_entity(sim.zone, bot.guid, fn e -> %{e | health: e.max_health} end)
      Instance.player_moved(sim.zone, bot.guid, start_for(sim.anchor, bot.index), {0.0, 0.0, 0.0})
    end

    Process.sleep(1_000)
  end

  defp wait_reset(_sim, 0), do: :ok

  defp wait_reset(sim, n) do
    state = zone_state(sim.zone)

    busy =
      Enum.any?(state.zone_creatures.creatures, fn {_, c} ->
        c.entity.creature_id in sim.boss_ids and c.ai.state in [:combat, :evade]
      end)

    if busy do
      Process.sleep(500)
      wait_reset(sim, n - 1)
    end
  end

  # -- the snapshot ------------------------------------------------------------------------

  @doc false
  def zone_state({world_id, instance_id}), do: GenServer.call(Instance.via_tuple(world_id, instance_id), :get_state, 10_000)

  @doc """
  What the bots see this tick: the players (position, health, cooldowns), the
  boss (health, whether it can be hurt or interrupted, its encounter script's
  state), the other live hostile creatures near it, and every pending hostile
  telegraph.
  """
  def snapshot(sim, stats, tick) do
    state = zone_state(sim.zone)
    now = now()
    roles = Map.new(sim.bots, &{&1.guid, &1})

    players =
      for {guid, info} <- state.player_info, %Entity{} = e <- [state.entities[guid]], into: %{} do
        bot = roles[guid] || %{role: :other, index: 0}

        {guid,
         %{
           guid: guid,
           position: e.position,
           health: e.health || 0,
           max_health: e.max_health || 1,
           alive?: (e.health || 0) > 0 and info[:ghost] == nil,
           cooldowns: (info[:caster] && info.caster.cooldowns) || %{},
           role: bot.role,
           index: bot.index
         }}
      end

    creatures = state.zone_creatures.creatures
    script_states = script_states(state)

    boss =
      creatures
      |> Map.values()
      |> Enum.filter(&(&1.entity.creature_id in sim.boss_ids))
      |> Enum.sort_by(&if(&1.ai.state == :dead, do: 1, else: 0))
      |> List.first()
      |> then(&(&1 && creature_view(&1, state, script_states, now)))

    center = (boss && boss.position) || sim.anchor

    enemies =
      for {_, c} <- creatures,
          c.entity.creature_id not in sim.boss_ids,
          c.ai.state != :dead,
          hostile?(c),
          BezgelorCore.Telegraph.distance(c.entity.position, center) < 70.0,
          do: creature_view(c, state, script_states, now)

    telegraphs =
      for {guid, caster} <- state.creature_casters,
          {cast_id, %{telegraphs: [_ | _] = ts} = cast} <- caster.pending,
          t <- ts,
          do: %{cast_id: {guid, cast_id}, spell4_id: cast.spell4.id, cast_time: cast.spell4.cast_time || 0, caster: guid, telegraph: t}

    %{
      now: now,
      tick: tick,
      engaged_at: stats.engaged_at,
      encounter: sim.encounter_id,
      anchor: sim.anchor,
      starts: sim.starts,
      boss: boss,
      players: players,
      enemies: enemies,
      telegraphs: telegraphs
    }
  end

  defp script_states(state) do
    case Map.get(state, :scripts) do
      %{instances: instances} -> for({_, %{owner: owner, state: s}} <- instances, is_integer(owner), into: %{}, do: {owner, s})
      _ -> %{}
    end
  end

  defp hostile?(c), do: BezgelorProtocol.Packets.World.ServerEntityCreate.creature_factions(c) |> elem(0) |> then(&(BezgelorWorld.Faction.disposition(&1, 167) == :hostile))

  defp creature_view(c, state, script_states, now) do
    guid = c.entity.guid
    flags = Map.get(c, :script_flags, %{})
    armor = Map.get(c, :interrupt_armor) || stat_armor(c)
    pending = (state.creature_casters[guid] && state.creature_casters[guid].pending) || %{}
    # The longest cast in progress (a boss's 10 s Static Wave beside its swings).
    casting =
      pending
      |> Enum.map(fn {_id, %{spell4: s}} -> s end)
      |> Enum.filter(&((&1.cast_time || 0) > 0))
      |> Enum.max_by(& &1.cast_time, fn -> nil end)

    %{
      guid: guid,
      creature_id: c.entity.creature_id,
      position: BezgelorWorld.Zone.CreatureCombat.current_position(c, now),
      alive?: c.ai.state != :dead and (c.entity.health || 0) > 0,
      in_combat?: c.ai.state == :combat,
      health_pct: if((c.entity.max_health || 0) > 0, do: c.entity.health * 100 / c.entity.max_health, else: 0.0),
      max_health: c.entity.max_health,
      invulnerable?: Map.get(flags, :invulnerable, false),
      casting: casting && casting.id,
      interruptible?: casting != nil and armor >= 0,
      target: c.ai.target_guid,
      script_state: Map.get(script_states, guid)
    }
  end

  defp stat_armor(c) do
    (get_in(c, [:spawn_def, :stat_overrides]) || [])
    |> Enum.find_value(0, fn
      %{stat_id: 21, value: v} -> trunc(v)
      _ -> nil
    end)
  end

  # -- statistics -------------------------------------------------------------------------

  defp flush_telemetry do
    receive do
      {:sim_telemetry, _, _, _} -> flush_telemetry()
      {:sim_cast_failed, _, _, _} -> flush_telemetry()
    after
      0 -> :ok
    end
  end

  defp drain(sim, stats) do
    receive do
      {:sim_telemetry, event, measurements, meta} ->
        drain(sim, record(sim, stats, event, measurements, meta))

      {:sim_cast_failed, _guid, spell4, result} ->
        drain(sim, update_in(stats, [:cast_failures], &Map.update(&1 || %{}, {spell4, result}, 1, fn n -> n + 1 end)))
    after
      0 -> stats
    end
  end

  defp record(sim, stats, [:bezgelor, :script, :creature_spell], _m, meta) do
    bot_guids = MapSet.new(sim.bots, & &1.guid)
    hits = Enum.filter(meta.hit, &MapSet.member?(bot_guids, &1))

    stats = update_in(stats.casts, &Map.update(&1, {meta.creature_id, meta.spell4_id}, 1, fn n -> n + 1 end))

    if hits == [] do
      stats
    else
      update_in(stats.mechanics, fn m ->
        Map.update(m, meta.spell4_id, %{caster: meta.creature_id, hits: length(hits), players: MapSet.new(hits)}, fn x ->
          %{x | hits: x.hits + length(hits), players: MapSet.union(x.players, MapSet.new(hits))}
        end)
      end)
    end
  end

  defp record(_sim, stats, [:bezgelor, :combat, :damage_taken], m, meta) do
    stats
    |> update_in([:damage_taken], &Map.update(&1, meta.character_id, m.amount, fn x -> x + m.amount end))
    |> update_in([:by_source], &Map.update(&1, meta[:source_id], m.amount, fn x -> x + m.amount end))
  end

  defp record(_sim, stats, [:bezgelor, :combat, :damage_dealt], m, meta),
    do: update_in(stats.damage_dealt, &Map.update(&1, meta.character_id, m.amount, fn x -> x + m.amount end))

  defp record(_sim, stats, [:bezgelor, :combat, :healing], m, meta),
    do: update_in(stats.healing, &Map.update(&1, meta.character_id, m.amount, fn x -> x + m.amount end))

  defp record(_sim, stats, [:bezgelor, :combat, :death], _m, meta),
    do: update_in(stats.deaths, &Map.update(&1, meta.character_id, 1, fn x -> x + 1 end))

  defp record(_sim, stats, [:bezgelor, :combat, :moment_of_opportunity], _m, _meta), do: %{stats | moo: stats.moo + 1}

  defp record(_sim, stats, [:bezgelor, :encounter, :phase], _m, meta),
    do: %{stats | phases: stats.phases ++ [%{name: meta[:name], phase: meta[:phase], at_s: elapsed(stats)}]}

  defp record(_sim, stats, [:bezgelor, :encounter, kind], _m, meta),
    do: %{stats | events: stats.events ++ [%{event: kind, name: meta[:name], mechanic: meta[:mechanic], outcome: meta[:outcome], at_s: elapsed(stats)}]}

  defp record(_sim, stats, _event, _m, _meta), do: stats

  defp elapsed(%{engaged_at: nil}), do: 0.0
  defp elapsed(%{engaged_at: at}), do: Float.round((now() - at) / 1000, 1)

  # -- the report ---------------------------------------------------------------------------

  defp report(sim, attempts) do
    last = List.last(attempts)
    by_character = Map.new(sim.bots, &{&1.character_id, &1})

    attempt_reports =
      for a <- attempts do
        s = a.stats

        %{
          attempt: a.attempt,
          result: a.result,
          duration_s: a.duration_s,
          boss_health_pct_at_end: a.boss_health_pct,
          deaths: s.deaths |> Map.values() |> Enum.sum(),
          phases: s.phases,
          mechanic_events: s.events |> Enum.filter(&(&1.event == :mechanic)) |> Enum.map(&Map.take(&1, [:mechanic, :outcome, :at_s])),
          moments_of_opportunity: s.moo,
          group:
            for bot <- sim.bots do
              cid = bot.character_id
              dealt = Map.get(s.damage_dealt, cid, 0)

              %{
                role: bot.role,
                class: Map.get(@class_names, bot.class, bot.class),
                damage_dealt: dealt,
                dps: if(a.duration_s > 0, do: round(dealt / a.duration_s), else: 0),
                damage_taken: Map.get(s.damage_taken, cid, 0),
                healing_received: Map.get(s.healing, cid, 0),
                deaths: Map.get(s.deaths, cid, 0)
              }
            end,
          mechanics:
            s.mechanics
            |> Enum.map(fn {spell4_id, x} ->
              %{spell4_id: spell4_id, name: spell_name(spell4_id), caster_creature_id: x.caster, hits: x.hits, players_hit: MapSet.size(x.players),
                casts: Map.get(s.casts, {x.caster, spell4_id}, 0)}
            end)
            |> Enum.sort_by(&(-&1.hits)),
          damage_taken_by_source: Map.new(s.by_source, fn {k, v} -> {to_string(k), v} end),
          # What the bots did: moves and casts.
          bot_actions: s.actions,
          # Casts the zone refused, by "spell4/CastResult".
          cast_failures: Map.new(s.cast_failures, fn {{spell, result}, n} -> {"#{spell}/#{result}", n} end)
        }
      end

    %{
      world_id: sim.world_id,
      encounter: sim.encounter_id,
      name: sim.encounter["name"],
      difficulty: sim.difficulty,
      boss_creature_id: sim.boss_id,
      boss_max_health: last.boss_max_health,
      result: last.result,
      kill: last.result == :killed,
      time_to_kill_s: if(last.result == :killed, do: last.duration_s),
      wipes: Enum.count(attempts, &(&1.result == :wiped)),
      attempts: attempt_reports,
      group:
        for bot <- sim.bots do
          %{role: bot.role, class: Map.get(@class_names, bot.class, bot.class), level: sim.level, gear: Enum.map(Kit.gear(bot.class, sim.level), & &1.item_id),
            abilities: %{damage: length(bot.kit.damage), heal: length(bot.kit.heal), interrupt: length(bot.kit.interrupt)}}
        end,
      settings: %{dodge: sim.dodge, tick_ms: sim.tick_ms, engage_delay_ms: sim.engage_delay_ms, seed: sim.seed, attempts: sim.attempts,
                  time_limit_s: div(sim.time_limit_ms, 1000), resources: "unlimited", strategy: inspect(sim.strategy)},
      _characters: Map.keys(by_character)
    }
    |> Map.delete(:_characters)
  end

  defp spell_name(id) do
    case BezgelorData.Store.get(:spells, id) do
      {:ok, %{description: d}} when is_binary(d) and d != "" -> d
      _ -> "Spell4 #{id}"
    end
  end

  defp now, do: System.monotonic_time(:millisecond)
end
