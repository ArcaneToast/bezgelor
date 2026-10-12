defmodule BezgelorWorld.Scripts.Kraggar do
  @moduledoc """
  Kraggar the Earth-Render (Creature2 26732; world boss, public event 169): the
  encounter block in `world-bosses.json` (phases, ability rotation, tuning) plus
  the mechanics his Spell4 rows imply (Level 2). Research:
  `docs/world-bosses/kraggar.md`, `docs/research/2026-10-12-kraggar.md`. Every
  cadence, threshold and armor value is a **guess** (no guide publishes them);
  the spells, cast times, telegraphs, damage coefficients and Moments of
  Opportunity are **derived** from the client's tables.

    * **Interrupt armor.** Infinite while he does anything else. The four
      earthquakes (Spell4 66694 / 83056 / 83057 / 83058, one per phase) and
      Boulder Collapse (83021) are the casts the client gave their own Moment
      of Opportunity spells ("MoO - 5s - Ignore CC - Earthquake" 83016 and "MoO -
      4s - Ignore CC - Collapse" 83048, derived), so they are interruptible:
      while one is being cast his armor is 3 for a quake and 5 for the
      Collapse (guess; a 20-player group has the interrupts to break it).
      Interrupted: his Moment of Opportunity (the 50% damage window of the
      combat rules) and the cast stops. Completed: the quake or the Collapse
      goes off.
    * **Earthquake.** A quake that is not interrupted shakes everyone within
      its range (30 m, Spell4 range) once a second for its channel (7, 8, 9 or
      10 s), 1.2 x assault power a pulse (Spell4Effects, derived). The spell
      has no telegraph, so the spell pipeline would hit nobody (a creature's
      telegraph-less spell hits its target; he casts it on himself): designed,
      the script deals the pulses itself, with the players' armor.
    * **Rending Tremor** (83030, "Raid Dmg"): the Collapse's proxy, range 200,
      3.5 x assault power. Designed as above: when a Collapse completes, every
      player in the zone takes it once, with their armor. The Collapse's own
      cones are the spell pipeline's (they hit through their telegraphs).
    * **Seized Earth** (83070, "Rock Toss Field", derived): where a Rock Toss
      lands a field of 4 m radius stays for 45 s, damaging (2.0 x assault power
      every 0.5 s, derived) and snaring whoever stands in it. Built: an
      invisible creature (26762, "Kraggar Cloud") casts the spell once where the
      rock lands (the telegraph circle the client draws for 45 s, and the first
      hit), and this script damages the players inside every 0.5 s until it
      ends (with their armor). Designed: the snare is only the first cast's
      (GitHub enhancement for ticks that re-evaluate the telegraph).

  Not built (GitHub enhancements): Seismic Wave (66691 / 83033), Landslide adds
  (72079), the Data Cache summon (75 Progenitor Access Particles).
  """
  use BezgelorWorld.Script.Encounter

  require Logger

  alias BezgelorWorld.Script.{Context, Encounter}
  alias BezgelorWorld.Spell.DamageCalculator

  @quakes [66_694, 83_056, 83_057, 83_058]
  # Channel length of each quake (Spell4 channelMaxTime): 7, 8, 9 and 10 s, one pulse a second.
  @quake_channel_ms %{66_694 => 7_000, 83_056 => 8_000, 83_057 => 9_000, 83_058 => 10_000}
  @quake_pulse_ms 1_000
  @quake_range 30.0
  @quake_power 1.2
  @collapse 83_021
  @tremor_power 3.5
  @tremor_range 200.0
  @moo_quake 83_016
  @moo_collapse 83_048
  # Spell4 castTime: a quake's 3.0 s bar, Collapse's 8.1 s.
  @quake_cast_ms 3_000
  @collapse_cast_ms 8_100
  # Interrupt armor while the cast is on (guess).
  @quake_armor 3
  @collapse_armor 5

  @rock_toss [64_967, 83_052]
  @field_spell 83_070
  # "Kraggar Cloud - Invisible Creature - Flavor" (26762): hostile, level 50, invisible; casts the field spell.
  @field_unit 26_762
  @field_faction 1_264
  @field_ms 45_000
  @field_tick_ms 500
  @field_radius 4.0
  # Seized Earth's damage row: 2.0 x assault power per tick (Spell4Effects of 83070).
  @field_power 2.0
  # The Rock Toss proxy lands 1.2 s after the cast starts (Spell4 64993's cast time).
  @field_delay_ms 1_300

  @doc "The interrupt armor of a quake / the Collapse (guess)."
  def armor(:quake), do: @quake_armor
  def armor(:collapse), do: @collapse_armor

  @impl true
  def on_load(ctx) do
    Encounter.chain(super(ctx), ctx, fn ctx ->
      {[{:set_interrupt_armor, :self, -1}], Map.merge(state(ctx), %{casting: nil, cast_spell: nil, hazards: %{}, next_hazard: 1})}
    end)
  end

  # The generic runner casts the ability; this adds what the cast implies.
  @impl true
  def on_timer({:ability, index} = name, data, ctx) do
    result = super(name, data, ctx)
    ability = Enum.at(args(ctx).abilities, index)

    case ability && Enum.find(List.wrap(result_actions(result)), &match?({:cast, :self, _, _}, &1)) do
      {:cast, :self, spell, target} -> Encounter.chain(result, ctx, fn ctx -> after_cast(spell, target, ctx) end)
      _ -> result
    end
  end

  # The cast bar ran out: it was not interrupted.
  def on_timer(:armor_off, _data, ctx) do
    s = state(ctx)

    case s.casting do
      nil ->
        :ok

      kind ->
        mechanic(kind, "completed")
        {[{:set_interrupt_armor, :self, -1}] ++ completed(kind, s.cast_spell, ctx), %{s | casting: nil, cast_spell: nil}}
    end
  end

  def on_timer({:quake_pulse, left}, _data, ctx), do: quake_pulse(left, ctx)
  def on_timer({:field_start, id}, _data, ctx), do: field_start(id, ctx)
  def on_timer({:field_tick, id}, _data, ctx), do: field_tick(id, ctx)
  def on_timer(name, data, ctx), do: super(name, data, ctx)

  @impl true
  def on_interrupted(spell4_ids, ctx) do
    case state(ctx).casting do
      :quake ->
        if Enum.any?(spell4_ids, &(&1 in @quakes)), do: moment(:quake, @moo_quake, ctx), else: :ok

      :collapse ->
        if @collapse in spell4_ids, do: moment(:collapse, @moo_collapse, ctx), else: :ok

      _ ->
        :ok
    end
  end

  @impl true
  def on_evade(ctx), do: Encounter.chain(super(ctx), ctx, &fields_gone/1)

  @impl true
  def on_death(killer, ctx), do: Encounter.chain(super(killer, ctx), ctx, &fields_gone/1)

  # -- casts -------------------------------------------------------------------------

  defp after_cast(spell, _target, ctx) when spell in @quakes, do: armor_on(:quake, spell, @quake_armor, @quake_cast_ms, ctx)
  defp after_cast(@collapse, _target, ctx), do: armor_on(:collapse, @collapse, @collapse_armor, @collapse_cast_ms, ctx)

  defp after_cast(spell, target, ctx) when spell in @rock_toss and is_integer(target) do
    case Context.player(ctx, target) do
      %{position: position} ->
        s = state(ctx)
        id = s.next_hazard

        {[{:timer, {:field_start, id}, @field_delay_ms}],
         %{s | next_hazard: id + 1, hazards: Map.put(s.hazards, id, %{position: position, radius: @field_radius, tag: :"field_#{id}"})}}

      _ ->
        :ok
    end
  end

  defp after_cast(_spell, _target, _ctx), do: :ok

  defp armor_on(kind, spell, armor, cast_ms, ctx) do
    {[{:set_interrupt_armor, :self, armor}, {:timer, :armor_off, cast_ms + 200}], %{state(ctx) | casting: kind, cast_spell: spell}}
  end

  defp moment(kind, moo, ctx) do
    mechanic(kind, "interrupted")
    Logger.info("[Script] Kraggar: #{kind} interrupted", zone_id: ctx.world_id)

    {[{:cancel_timer, :armor_off}, {:set_interrupt_armor, :self, -1}, {:cast, :self, moo, :self}], %{state(ctx) | casting: nil, cast_spell: nil}}
  end

  defp mechanic(kind, outcome) do
    Bezgelor.Events.emit(:encounter_mechanic, %{character_id: nil, name: "Kraggar", mechanic: Atom.to_string(kind), outcome: outcome})
  end

  # What a completed cast does: the quake starts its pulses; the Collapse's Rending Tremor hits everyone.
  defp completed(:quake, spell, _ctx) do
    pulses = div(Map.fetch!(@quake_channel_ms, spell), @quake_pulse_ms)
    [{:timer, {:quake_pulse, pulses}, @quake_pulse_ms}]
  end

  defp completed(:collapse, _spell, ctx) do
    Logger.info("[Script] Kraggar: Rending Tremor", zone_id: ctx.world_id)
    hurt_players(ctx, @tremor_range, @tremor_power)
  end

  # -- Earthquake -------------------------------------------------------------------

  defp quake_pulse(left, ctx) do
    if state(ctx).phase == nil do
      :ok
    else
      hurt_players(ctx, @quake_range, @quake_power) ++ if(left > 1, do: [{:timer, {:quake_pulse, left - 1}, @quake_pulse_ms}], else: [])
    end
  end

  # -- Seized Earth -----------------------------------------------------------------

  defp field_start(id, ctx) do
    s = state(ctx)

    case s.hazards[id] do
      nil ->
        :ok

      field ->
        tag = field.tag
        field = Map.put(field, :ends_at, now(ctx) + @field_ms)
        Logger.debug("[Script] Kraggar: Seized Earth #{id} at #{inspect(field.position)}", zone_id: ctx.world_id)
        mechanic(:seized_earth, "formed")

        {[
           {:spawn, @field_unit, field.position, tag: tag, count: 1, level: 50, faction: @field_faction},
           # A cloud, not a fight: nothing to attack, nothing that attacks.
           {:set_flags, {:spawned, tag}, %{passive: true, stationary: true, invulnerable: true}},
           {:auto_attack, {:spawned, tag}, false},
           {:cast, {:spawned, tag}, @field_spell, {:spawned, tag}},
           {:timer, {:field_tick, id}, @field_tick_ms}
         ], %{s | hazards: Map.put(s.hazards, id, field)}}
    end
  end

  defp field_tick(id, ctx) do
    s = state(ctx)

    case s.hazards[id] do
      %{ends_at: ends_at} = field ->
        if now(ctx) >= ends_at do
          {[{:despawn, {:spawned, field.tag}}], %{s | hazards: Map.delete(s.hazards, id)}}
        else
          hurt_at(ctx, field.position, @field_radius, @field_power) ++ [{:timer, {:field_tick, id}, @field_tick_ms}]
        end

      _ ->
        :ok
    end
  end

  defp fields_gone(ctx) do
    s = state(ctx)
    {for(f <- Map.values(s.hazards), do: {:despawn, {:spawned, f.tag}}), %{s | hazards: %{}, casting: nil, cast_spell: nil}}
  end

  # -- damage -----------------------------------------------------------------------

  # Every live player within `range` of the boss takes `power` x his assault power.
  defp hurt_players(ctx, range, power) do
    case Context.owner(ctx) do
      %{position: position} -> hurt_at(ctx, position, range, power)
      _ -> []
    end
  end

  defp hurt_at(ctx, position, range, power) do
    raw = raw_damage(ctx, power)
    for p <- Context.players_in_range(ctx, position, range), do: {:hurt, p.guid, mitigated(ctx, p, raw), :self}
  end

  # `power` x the boss's assault power (rating x GameFormula 1266's scale) x his physical damage-dealt
  # multiplier (the encounter's `damage_scale` tuning): the spell's Damage row, before variance and armor.
  defp raw_damage(ctx, power) do
    with %{entity: entity} <- ctx.owner && ctx.z.zone_creatures.creatures[ctx.owner] do
      props =
        BezgelorWorld.CreatureProperties.properties(entity.creature_id, entity.level || 50)
        |> Map.merge(Map.get(entity, :properties) || %{})

      scale =
        case BezgelorData.Store.get_game_formula(1266) do
          {:ok, f} -> f.datafloat0
          _ -> 0.25
        end

      trunc(power * props[35] * scale * (props[141] || 1.0))
    else
      _ -> 0
    end
  end

  # Physical armor mitigation of the player's own properties (the damage formula's).
  defp mitigated(ctx, player, raw) do
    case get_in(ctx.z.player_info, [player.guid, :properties]) do
      %{} = properties -> round(raw * (1 - DamageCalculator.mitigation(%{level: player.level || 50, properties: properties}, 1)))
      _ -> raw
    end
  end

  defp result_actions({actions, _state}) when is_list(actions), do: actions
  defp result_actions(actions) when is_list(actions), do: actions
  defp result_actions(_), do: []
end
