defmodule BezgelorWorld.Scripts.RuinsOfKelVoreth do
  @moduledoc """
  The Ruins of Kel Voreth (world 1336, a dungeon): what the bosses' encounter
  scripts (`ruins-of-kel-voreth.json`, `Script.Encounter`) do not do by
  themselves. Runs once per instance. Research and the label of every value:
  `docs/research/2026-10-12-kel-voreth.md`, `docs/dungeons/ruins-of-kel-voreth.md`.

    * starts public event 161 "Forging an Armageddon" and completes its
      briefing (designed: the Comm Call hologram is not spawned);
    * the doors (`doors` of the instance data): the Act 2 gate opens when Grond
      is down, the Drokk door closes behind the group while Drokk is engaged,
      the forcefield after Drokk opens when he is down;
    * Grond's **Bone Cages**: eight cages stand in the arena while he is
      engaged; a player or a flea within 2.5 m of a cage is clamped (Bone Clamp
      40784: stun 3.5 s) and the cage is spent for 25 s. After the veteran
      enrage the cages stay spent. A player caught fails challenge 975;
    * the exo-lab **Phase Blast** (Eldan ruins): every 25 s, while the Eldan
      Phase Monitors are not all disabled (objective 459), a blast is aimed at a
      player near a blaster; being hit fails challenge 847;
    * the **challenges** and the **timer bonus** of the event: a death fails
      845, Homing Barrage hits fail 976, a Sphere of Primal Fire reaching
      Trogun fails 977 (signal `trogun_stack`), 40 minutes fail the timer
      bonus 3202; every loss is an `instance.challenge` game event;
    * `instance.completed` when the event ends, and the group finder is told.
  """
  use BezgelorWorld.Script, map: 1336

  alias BezgelorWorld.Script.Context
  alias BezgelorData.Instances

  require Logger

  @event 161
  @briefing 1695
  @timer_bonus 3202
  @bonus_minutes 40

  @deathless 845
  @dodging 847
  @bone_dancing 975
  @sky_falling 976
  @trogun_man 977

  # Grond's arena (WorldLocation2 25145) and the ring of cages (guess).
  @arena {195.41, -899.36, 225.65}
  @cage_radius 38.0
  @cage_count 8
  @cage 54294
  @cage_reach 2.5
  @cage_respawn_ms 25_000
  @cage_poll_ms 500
  @bone_clamp 40_784
  @fleas [33_837, 56_485]

  @blasters [33_090, 33_091]
  @blast_spell 36_864
  @blast_every_ms 25_000
  @blast_range 60.0
  @hazard 56_572
  @hostile 691

  @homing_barrage_creature @hazard

  @doc "The dungeon's public event."
  def public_event, do: @event

  @impl true
  def on_load(ctx) do
    instance = Context.instance(ctx)
    difficulty = (instance && instance[:difficulty]) || 0

    state = %{
      difficulty: difficulty,
      started_at: Context.now(ctx),
      lost: MapSet.new(),
      cages_up: false,
      enraged: false,
      spent: MapSet.new(),
      drokk: false,
      defenses_down: false
    }

    # (the Blood Pit gate 32777 is not spawned: see the instance data)
    doors = for d <- doors(), d["creature_id"] != 32_777, do: door_spawn(d)

    {[
       {:public_event, :start, @event},
       # (designed) the briefing objective is a Comm Call talk-to in the client; it completes on entry
       {:public_event, :advance, @event, @briefing, 1},
       {:timer, :timer_bonus, @bonus_minutes * 60_000},
       {:timer, :blast, @blast_every_ms},
       {:log, :info, "Ruins of Kel Voreth started (difficulty #{difficulty}, #{inspect(instance && instance.owner)})"}
     ] ++ doors ++ [door(34_155, :open)], state}
  end

  # -- signals from the encounters and the sub-scripts -----------------------------------------

  @impl true
  def on_signal(name, data, ctx), do: signal(to_string(name), boss(data), state(ctx), ctx)

  defp boss(%{"boss" => boss}), do: boss
  defp boss(%{boss: boss}), do: to_string(boss)
  defp boss(_), do: nil

  defp signal("boss_engaged", "grond", state, ctx) do
    mechanic(ctx, "bone_cages", "grond")

    {cage_actions(), %{state | cages_up: true, spent: MapSet.new()}}
    |> then(fn {actions, s} -> {actions ++ [{:timer, :cage_poll, @cage_poll_ms}], s} end)
  end

  defp signal(name, "grond", state, _ctx) when name in ["boss_reset", "boss_down"] do
    actions =
      [{:despawn, {:spawned, :cages}}, {:cancel_timer, :cage_poll}] ++
        if(name == "boss_down", do: [door(32_779, :open)], else: [])

    {actions, %{state | cages_up: false}}
  end

  defp signal("grond_enrage", _boss, state, _ctx), do: {[], %{state | enraged: true}}

  defp signal("boss_engaged", "drokk", state, ctx) do
    mechanic(ctx, "drokk_door_closed", "drokk")
    {[door(34_155, :close)], %{state | drokk: true}}
  end

  defp signal("boss_reset", "drokk", state, _ctx),
    do: {[door(34_155, :open)], %{state | drokk: false}}

  defp signal("boss_down", "drokk", state, _ctx),
    do: {[door(34_155, :open), door(54_221, :open)], %{state | drokk: false}}

  defp signal("trogun_stack", _boss, state, ctx), do: lose(state, @trogun_man, "primal fire reached Trogun", ctx)
  defp signal("defenses_down", _boss, state, _ctx), do: {[{:despawn, {:spawned, :blast}}], %{state | defenses_down: true}}
  defp signal(_name, _boss, _state, _ctx), do: :ok

  # -- timers --------------------------------------------------------------------------------

  @impl true
  def on_timer(:timer_bonus, _data, ctx), do: lose(state(ctx), @timer_bonus, "#{@bonus_minutes} minutes passed", ctx)

  def on_timer(:cage_poll, _data, ctx) do
    state = state(ctx)

    if state.cages_up do
      {actions, state} = cage_check(state, ctx)
      {actions ++ [{:timer, :cage_poll, @cage_poll_ms}], state}
    end
  end

  def on_timer({:cage_ready, guid}, _data, ctx) do
    state = state(ctx)
    if state.enraged, do: :ok, else: {[], %{state | spent: MapSet.delete(state.spent, guid)}}
  end

  def on_timer(:blast, _data, ctx) do
    state = state(ctx)
    again = [{:timer, :blast, @blast_every_ms}]

    cond do
      state.defenses_down -> :ok
      true -> blast(ctx) ++ again
    end
  end

  def on_timer(:blast_gone, _data, _ctx), do: [{:despawn, {:spawned, :blast}}]
  def on_timer(_name, _data, _ctx), do: :ok

  # -- challenges ----------------------------------------------------------------------------

  @impl true
  def on_unit_death(%{type: :player}, _killer, ctx), do: lose(state(ctx), @deathless, "a player died", ctx)
  def on_unit_death(_unit, _killer, _ctx), do: :ok

  @impl true
  def on_player_damaged(_player, attacker, _amount, ctx) do
    state = state(ctx)
    blast = attacker in Context.spawned(ctx, :blast)
    creature = Context.creature(ctx, attacker)
    creature_id = creature && creature.creature_id

    cond do
      blast -> lose(state, @dodging, "hit by the exo-lab defenses", ctx)
      creature_id == @homing_barrage_creature and state.drokk -> lose(state, @sky_falling, "hit by Homing Barrage", ctx)
      true -> :ok
    end
  end

  @impl true
  def on_public_event_finish(@event, result, ctx) do
    instance = Context.instance(ctx)
    {world, instance_id} = Context.zone(ctx)
    state = state(ctx)

    Bezgelor.Events.emit(:instance_completed, %{
      event_id: @event,
      result: result,
      elapsed_ms: Context.now(ctx) - state.started_at,
      world_id: world,
      instance_id: instance_id,
      difficulty: instance && instance[:difficulty],
      players: length(Context.players(ctx)),
      character_id: nil
    })

    [{:cancel_timers}, {:match, :finish, if(result == :success, do: :success, else: :failure)}]
  end

  def on_public_event_finish(_event, _result, _ctx), do: :ok

  # A medal objective lost (once): the event fails the objective, the stream hears of it.
  defp lose(state, objective, reason, ctx) do
    if MapSet.member?(state.lost, objective) do
      :ok
    else
      {world, instance_id} = Context.zone(ctx)
      Logger.info("[Instance] Kel Voreth: objective #{objective} lost: #{reason}", zone_id: world)

      Bezgelor.Events.emit(:instance_challenge, %{
        event_id: @event,
        objective_id: objective,
        reason: reason,
        world_id: world,
        instance_id: instance_id,
        character_id: nil
      })

      {[{:public_event, :fail, @event, objective}], %{state | lost: MapSet.put(state.lost, objective)}}
    end
  end

  defp mechanic(ctx, mechanic, boss) do
    {world, instance_id} = Context.zone(ctx)

    Bezgelor.Events.emit(:encounter_mechanic, %{
      mechanic: mechanic,
      boss: boss,
      world_id: world,
      instance_id: instance_id,
      character_id: nil
    })
  end

  # -- Grond's Bone Cages ----------------------------------------------------------------------

  defp cage_actions do
    [
      {:spawn, @cage, cage_points(), tag: :cages, faction: @hostile},
      {:set_flags, {:spawned, :cages}, %{passive: true, stationary: true, invulnerable: true}},
      {:auto_attack, {:spawned, :cages}, false}
    ]
  end

  @doc "The eight cage positions, a ring in the arena (guess)."
  def cage_points do
    {cx, cy, cz} = @arena

    for i <- 0..(@cage_count - 1) do
      angle = :math.pi() / 8 + 2 * :math.pi() * i / @cage_count
      {cx + @cage_radius * :math.cos(angle), cy, cz + @cage_radius * :math.sin(angle)}
    end
  end

  defp cage_check(state, ctx) do
    cages =
      for guid <- Context.spawned(ctx, :cages),
          not MapSet.member?(state.spent, guid),
          %{position: position} <- [Context.creature(ctx, guid)],
          do: {guid, position}

    caught = for {cage, position} <- cages, victim <- victims(ctx, position), do: {cage, victim}
    caught = Enum.uniq_by(caught, fn {cage, _} -> cage end)

    Enum.reduce(caught, {[], state}, fn {cage, {kind, guid}}, {actions, state} ->
      mechanic(ctx, "bone_cage_" <> Atom.to_string(kind), "grond")
      state = %{state | spent: MapSet.put(state.spent, cage)}
      respawn = if state.enraged, do: [], else: [{:timer, {:cage_ready, cage}, @cage_respawn_ms}]
      clamp = [{:apply_aura, guid, @bone_clamp, cage}]

      case kind do
        :player ->
          case lose(state, @bone_dancing, "a player was trapped in a bone cage", ctx) do
            {lost, state} -> {actions ++ clamp ++ lost ++ respawn, state}
            :ok -> {actions ++ clamp ++ respawn, state}
          end

        :flea ->
          {actions ++ clamp ++ respawn, state}
      end
    end)
  end

  defp victims(ctx, position) do
    players = for p <- Context.players_in_range(ctx, position, @cage_reach), do: {:player, p.guid}

    fleas =
      for id <- @fleas, c <- Context.creatures(ctx, id), Context.distance(c.position, position) <= @cage_reach, do: {:flea, c.guid}

    Enum.take(players ++ fleas, 1)
  end

  # -- the exo-lab defenses ----------------------------------------------------------------------

  defp blast(ctx) do
    blasters = Enum.flat_map(@blasters, &Context.creatures(ctx, &1))

    targets =
      for p <- Context.players(ctx), p.alive?, Enum.any?(blasters, &(Context.distance(&1.position, p.position) <= @blast_range)), do: p

    case targets do
      [] ->
        []

      _ ->
        target = Enum.random(targets)
        level = (Context.instance(ctx) || %{})[:difficulty] |> then(&if(&1 == 1, do: 50, else: 25))

        [
          {:spawn, @hazard, target.position, tag: :blast, level: level, faction: @hostile},
          {:set_flags, {:spawned, :blast}, %{passive: true, stationary: true, invulnerable: true}},
          {:auto_attack, {:spawned, :blast}, false},
          {:cast, {:spawned, :blast}, @blast_spell, {:spawned, :blast}},
          # (Phase Blast: a 20 s cast)
          {:timer, :blast_gone, 20_500}
        ]
    end
  end

  # -- the doors ---------------------------------------------------------------------------------

  defp doors do
    case Instances.for_world(1336) do
      %{"doors" => doors} -> doors
      _ -> []
    end
  end

  defp door(id, state), do: {:door, {:spawned, {:door, id}}, state}

  defp door_spawn(%{"creature_id" => id, "position" => [x, y, z]} = d) do
    # The Drokk door stands open until the fight; the others are closed.
    {:spawn, id, {x / 1, y / 1, z / 1}, door: true, tag: {:door, id}, yaw: (d["yaw"] || 0) / 1 * :math.pi() / 180}
  end
end

defmodule BezgelorWorld.Scripts.RuinsOfKelVoreth.Event do
  @moduledoc """
  Public event 161 of the Ruins of Kel Voreth: Grond arrives when the three
  packs of the Blood Pit are down (phase 1, `Scripts.Expedition.phase_actions/3`
  with the instance's difficulty); the exo-lab defenses stop when the five
  Eldan Phase Monitors are disabled.
  """
  use BezgelorWorld.Script, public_event: 161

  alias BezgelorWorld.Script.Context
  alias BezgelorWorld.Scripts.Expedition

  @impl true
  def on_public_event_phase(1, ctx) do
    difficulty = if ((Context.instance(ctx) || %{})[:difficulty] || 0) == 1, do: :veteran, else: :normal
    Expedition.phase_actions(1336, 1, difficulty)
  end

  def on_public_event_phase(_phase, _ctx), do: :ok

  @impl true
  def on_objective_status(459, 5, _ctx), do: [{:signal, :map, :defenses_down, nil}]
  def on_objective_status(_objective, _count, _ctx), do: :ok
end

defmodule BezgelorWorld.Scripts.RuinsOfKelVoreth.BombshellConstruct do
  @moduledoc "Drokk's Bombshell Constructs (35538, veteran 56497): detonate (Spell4 39303: 16 m, 6 s cast) a moment after they appear."
  use BezgelorWorld.Script, creature: [35_538, 56_497]

  @detonate 39_303

  @impl true
  def on_add_to_map(_ctx), do: [{:timer, :boom, 2_000}]

  @impl true
  def on_timer(:boom, _data, _ctx), do: [{:cast, :self, @detonate, :self}, {:timer, :gone, 6_800}]
  def on_timer(:gone, _data, _ctx), do: [{:despawn, :self}]
  def on_timer(_name, _data, _ctx), do: :ok
end

defmodule BezgelorWorld.Scripts.RuinsOfKelVoreth.DestructoConstruct do
  @moduledoc "Drokk's Destructo Constructs (35424, veteran 56496): chase their fixated player and Self-Destruct (Spell4 39202, 7 m) when they reach one."
  use BezgelorWorld.Script, creature: [35_424, 56_496]

  alias BezgelorWorld.Script.Context

  @self_destruct 39_202
  @reach 5.0
  @poll_ms 400

  @impl true
  def on_add_to_map(_ctx), do: [{:timer, :poll, @poll_ms}]

  @impl true
  def on_timer(:poll, _data, ctx) do
    case Context.owner(ctx) do
      %{position: position, alive?: true} ->
        case Context.players_in_range(ctx, position, @reach) do
          [_ | _] -> [{:cast, :self, @self_destruct, :self}, {:timer, :gone, 700}]
          [] -> [{:timer, :poll, @poll_ms}]
        end

      _ ->
        :ok
    end
  end

  def on_timer(:gone, _data, _ctx), do: [{:despawn, :self}]
  def on_timer(_name, _data, _ctx), do: :ok
end

defmodule BezgelorWorld.Scripts.RuinsOfKelVoreth.EnslavementUnit do
  @moduledoc "Drokk's Enslavement Units (35418, 35419, 35535, 35536): killing one frees everyone from the tether (Enslave 39274)."
  use BezgelorWorld.Script, creature: [35_418, 35_419, 35_535, 35_536]

  @tether 39_274

  @impl true
  def on_death(_killer, _ctx), do: [{:remove_aura, :players, @tether}]
end

defmodule BezgelorWorld.Scripts.RuinsOfKelVoreth.SphereOfPrimalFire do
  @moduledoc """
  Trogun's Spheres of Primal Fire (Creature2 53854), summoned by Forgemaster's
  Call: they roll to Trogun. A player within 2.5 m catches one and gets
  Essence of Primal Fire (58770: +5% assault and support); a sphere that
  reaches Trogun stacks the essence on him (challenge 977 "Trogun Man!" is lost
  through the map script's `trogun_stack` signal).
  """
  use BezgelorWorld.Script, creature: 53_854

  alias BezgelorWorld.Script.Context

  @essence 58_770
  @trogun [32_531, 32_533]
  @catch_reach 2.5
  @hit_reach 3.0
  @speed 7.0
  @poll_ms 300

  @impl true
  def on_add_to_map(ctx) do
    case trogun(ctx) do
      %{position: position} -> [{:set_flags, :self, %{passive: true}}, {:move_to, :self, position, @speed}, {:timer, :poll, @poll_ms}]
      nil -> [{:despawn, :self}]
    end
  end

  @impl true
  def on_timer(:poll, _data, ctx) do
    with %{position: position} <- Context.owner(ctx) do
      case {Context.players_in_range(ctx, position, @catch_reach), trogun(ctx)} do
        {[player | _], _} ->
          [{:apply_aura, player.guid, @essence}, {:despawn, :self}]

        {[], %{guid: boss, position: boss_position}} ->
          if Context.distance(position, boss_position) <= @hit_reach,
            do: [{:apply_aura, boss, @essence}, {:signal, :map, :trogun_stack, nil}, {:despawn, :self}],
            else: [{:move_to, :self, boss_position, @speed}, {:timer, :poll, @poll_ms}]

        _ ->
          [{:despawn, :self}]
      end
    end
  end

  def on_timer(_name, _data, _ctx), do: :ok

  defp trogun(ctx), do: Enum.find_value(@trogun, &List.first(Context.creatures(ctx, &1)))
end
