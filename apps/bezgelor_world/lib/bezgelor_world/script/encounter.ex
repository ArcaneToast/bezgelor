defmodule BezgelorWorld.Script.Encounter do
  @moduledoc """
  A data-driven boss: a creature script that runs an encounter spec
  (`BezgelorWorld.Script.EncounterSpec`) - phases at health thresholds, timed
  abilities, enrage, wipe and reset - so that encounters are written mostly as
  data. Bound by `BezgelorWorld.Script.Registry` to the spec's creature id
  (the spec is the script's `args`).

  ## How a boss takes over its creature

  `BezgelorWorld.Zone.CreatureCombat` stays the creature's AI: threat, target
  selection (top of the threat list, as NF `CombatAI.SelectTarget`), chase,
  leash and evade. The encounter adds to it:

    * on spawn it sets the creature's leash range, interrupt armor and flags
      (`stationary` bosses never chase), and replaces or disables its
      auto-attacks (`auto_attack`);
    * on aggro it enters phase 1 and starts a zone timer per ability; each
      timer casts the ability's spell through the normal spell pipeline
      (`{:cast, :self, spell4_id, target}`: ServerSpellStart with the spell's
      telegraphs placed at the start of the cast, the effects at execution) and
      starts again. While a cast is in progress the creature stands and faces
      its target instead of swinging or moving (`casting_until`);
    * damage that takes it to a phase's `health_below` enters that phase once:
      the old phase's abilities stop, the new phase's start, its `on_enter`
      actions run (`[:bezgelor, :script, :encounter, :phase]`);
    * `enrage.after_ms` after the pull its enrage actions run;
    * when it evades (everyone dead or out of its leash: a wipe) every timer
      stops and `on_reset` runs; with `despawn_on_reset` it despawns (world
      bosses come back through their map script) instead of walking home;
    * on death its timers stop and `on_death` runs. Kill credit (quests,
      experience, achievements) is the zone's usual kill path; every player on
      its threat list shares it.

  Timers are named `{:ability, index}` and `:enrage`; an ability whose timer
  fires while the boss is casting tries again after `@busy_retry_ms`.

  An ability with a `hazard` (see `EncounterSpec`) is cast by a creature
  spawned on the chosen player's position (timer `{:hazard, tag}` despawns it),
  because a spell's telegraph is placed where its caster stands.

  ## Game events (F12)

  `encounter.phase`, `encounter.enrage`, `encounter.reset` and
  `encounter.defeated` go through `Bezgelor.Events.emit/2`, each with the
  boss (`name`, `creature_id`), where (`world_id`, `instance_id`) and, for the
  fight, `phase`, `health_pct`, `fight_ms` and `players` (those in the zone).
  """

  use BezgelorWorld.Script

  alias BezgelorWorld.Script.{Context, EncounterSpec}

  require Logger

  @busy_retry_ms 500

  @impl true
  def on_load(ctx) do
    spec = args(ctx)
    {[], %{phase: nil, engaged_at: nil, entered: MapSet.new()}} |> with_setup(spec)
  end

  defp with_setup({actions, state}, spec) do
    flags =
      %{stationary: spec.stationary}
      |> then(&if(spec.aggro_range, do: Map.put(&1, :aggro_range, spec.aggro_range), else: &1))

    setup =
      [
        {:set_flags, :self, flags},
        {:set_leash, :self, spec.leash_range},
        {:auto_attack, :self, spec.auto_attack}
      ] ++
        if(spec.interrupt_armor, do: [{:set_interrupt_armor, :self, spec.interrupt_armor}], else: []) ++
        spec.on_spawn

    {actions ++ setup, state}
  end

  @impl true
  def on_enter_combat(_target, ctx) do
    spec = args(ctx)
    state = %{state(ctx) | engaged_at: now(ctx), entered: MapSet.new()}
    first = hd(spec.phases)

    {phase_actions, state} = enter_phase(first, spec, state, ctx)

    enrage =
      case spec.enrage do
        %{after_ms: ms} when is_integer(ms) -> [{:timer, :enrage, ms}]
        _ -> []
      end

    {spec.on_aggro ++ phase_actions ++ enrage, state}
  end

  @impl true
  def on_damaged(_attacker, _amount, ctx) do
    spec = args(ctx)
    state = state(ctx)

    case {state.phase, owner(ctx)} do
      {nil, _} ->
        :ok

      {_, %{health_pct: pct, alive?: true}} ->
        # The deepest phase whose threshold the health has reached, if new.
        next =
          spec.phases
          |> Enum.filter(&(pct <= &1.health_below and not MapSet.member?(state.entered, &1.id)))
          |> List.last()

        if next, do: enter_phase(next, spec, state, ctx), else: :ok

      _ ->
        :ok
    end
  end

  @impl true
  def on_timer({:ability, index}, _data, ctx) do
    spec = args(ctx)
    state = state(ctx)
    ability = Enum.at(spec.abilities, index)

    cond do
      state.phase == nil or ability == nil or not active_in?(ability, state.phase) ->
        :ok

      busy?(ctx) ->
        [{:timer, {:ability, index}, @busy_retry_ms}]

      true ->
        again = if ability.every_ms, do: [{:timer, {:ability, index}, delay(ability.every_ms, ability.jitter_ms)}], else: []
        cast_actions(ability, ctx) ++ again
    end
  end

  def on_timer(:enrage, _data, ctx) do
    if state(ctx).phase do
      Logger.info("[Script] #{args(ctx).name} enrages", zone_id: ctx.world_id)
      emit(:encounter_enrage, ctx)
      args(ctx).enrage.actions
    end
  end

  # The hazard creature has had its cast: it goes.
  def on_timer({:hazard, tag}, _data, _ctx), do: [{:despawn, {:spawned, tag}}]

  def on_timer(_name, _data, _ctx), do: :ok

  @impl true
  def on_evade(ctx) do
    spec = args(ctx)

    if state(ctx).phase do
      Logger.info("[Script] #{spec.name} reset (wipe or leash)", zone_id: ctx.world_id)
      emit(:encounter_reset, ctx)

      despawn = if spec.despawn_on_reset, do: [{:despawn, :self}], else: []
      {[{:cancel_timers}] ++ hazards_gone(spec) ++ spec.on_reset ++ despawn, reset_state(state(ctx))}
    end
  end

  @impl true
  def on_death(_killer, ctx) do
    spec = args(ctx)
    Logger.info("[Script] #{spec.name} defeated", zone_id: ctx.world_id)
    emit(:encounter_defeated, ctx)
    {[{:cancel_timers}] ++ hazards_gone(spec) ++ spec.on_death, reset_state(state(ctx))}
  end

  @impl true
  def on_signal(:phase, id, ctx) do
    spec = args(ctx)

    case Enum.find(spec.phases, &(&1.id == id)) do
      nil -> :ok
      phase -> enter_phase(phase, spec, state(ctx), ctx)
    end
  end

  def on_signal(_name, _data, _ctx), do: :ok

  defp reset_state(state), do: %{state | phase: nil, engaged_at: nil, entered: MapSet.new()}

  # Leave the current phase (its abilities' timers stop) and enter `phase`.
  defp enter_phase(phase, spec, state, ctx) do
    stop =
      for a <- spec.abilities, state.phase != nil, active_in?(a, state.phase), not active_in?(a, phase.id),
          do: {:cancel_timer, {:ability, a.index}}

    start =
      for a <- spec.abilities,
          active_in?(a, phase.id),
          state.phase == nil or not active_in?(a, state.phase),
          do: {:timer, {:ability, a.index}, delay(a.first_ms, a.jitter_ms)}

    if state.phase != nil do
      Logger.info("[Script] #{spec.name} enters phase #{phase.id} (from #{state.phase})")
      emit(:encounter_phase, ctx, %{phase: phase.id, from_phase: state.phase})
    end

    {stop ++ start ++ phase.on_enter, %{state | phase: phase.id, entered: MapSet.put(state.entered, phase.id)}}
  end

  defp active_in?(%{phases: nil}, _phase), do: true
  defp active_in?(%{phases: phases}, phase), do: phase in phases

  # What an ability does when its timer fires.
  defp cast_actions(%{hazard: nil} = ability, ctx),
    do: [{:cast, :self, ability.spell4_id, resolve_target(ability.target, ctx)}]

  defp cast_actions(%{hazard: hazard} = ability, ctx) do
    with guid when is_integer(guid) <- resolve_target(ability.target, ctx),
         %{position: position} <- Context.player(ctx, guid) do
      tag = hazard_tag(ability)
      opts =
        [tag: tag, count: 1] ++
          if(hazard.level, do: [level: hazard.level], else: []) ++
          if(hazard.faction, do: [faction: hazard.faction], else: [])

      [
        {:spawn, hazard.creature, position, opts},
        # A portal explodes; it does not fight (no aggro, no swings, nothing to kill).
        {:set_flags, {:spawned, tag}, %{passive: true, stationary: true, invulnerable: true}},
        {:auto_attack, {:spawned, tag}, false},
        {:cast, {:spawned, tag}, ability.spell4_id, {:spawned, tag}},
        {:timer, {:hazard, tag}, hazard.linger_ms}
      ]
    else
      # Nobody to aim at: nothing explodes.
      _ -> []
    end
  end

  defp hazard_tag(ability), do: :"hazard_#{ability.index}"

  defp hazards_gone(spec) do
    for a <- spec.abilities, a.hazard != nil, do: {:despawn, {:spawned, hazard_tag(a)}}
  end

  # F12: the fight's events. The fields are the same for every type.
  defp emit(type, ctx, extra \\ %{}) do
    spec = args(ctx)
    state = state(ctx)
    {_, instance_id} = Context.zone(ctx)
    owner = Context.owner(ctx)

    attrs =
      %{
        character_id: nil,
        name: spec.name,
        creature_id: spec.creature_id,
        world_id: ctx.world_id,
        instance_id: instance_id,
        phase: state.phase,
        health_pct: owner && owner.health_pct,
        fight_ms: state.engaged_at && max(now(ctx) - state.engaged_at, 0),
        players: length(Context.players(ctx))
      }
      |> Map.merge(extra)

    Bezgelor.Events.emit(type, attrs)
  end

  defp busy?(ctx) do
    case ctx.owner && ctx.z.zone_creatures.creatures[ctx.owner] do
      %{casting_until: until} when is_integer(until) -> until > now(ctx)
      _ -> false
    end
  end

  defp delay(ms, 0), do: max(ms, 0)
  defp delay(ms, jitter) when is_integer(jitter) and jitter > 0, do: max(ms - jitter + :rand.uniform(2 * jitter + 1) - 1, 0)
  defp delay(ms, _), do: max(ms, 0)

  defp resolve_target(:self, _ctx), do: :self
  defp resolve_target(:target, _ctx), do: :target

  defp resolve_target(kind, ctx) when kind in [:random_player, :nearest, :farthest] do
    case owner(ctx) do
      %{position: position} ->
        players = Context.players_in_range(ctx, position, EncounterSpec.random_player_range())

        pick =
          case {kind, players} do
            {_, []} -> nil
            {:random_player, ps} -> Enum.random(ps)
            {:nearest, ps} -> Enum.min_by(ps, &Context.distance(&1.position, position))
            {:farthest, ps} -> Enum.max_by(ps, &Context.distance(&1.position, position))
          end

        if pick, do: pick.guid, else: :target

      nil ->
        :target
    end
  end
end
