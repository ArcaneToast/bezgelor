defmodule BezgelorWorld.Scripts.RedmoonTerror.Swabbie do
  @moduledoc """
  Swabbie Ski'Li (the Shredder, objective 4558; Creature2 68655): the encounter block in `redmoon-terror.json`
  plus the walk. Research: `docs/raids/redmoon-terror.md` ("1. Swabbie Ski'Li").

    * **The walk** (reference: RaidCore `Shredder.lua`): Swabbie walks the bridge from (-20.05, 597.66, -809.43)
      to (-20.50, 597.89, -973.21), 164 m, and the raid follows. He takes 150 s a leg (designed: the sources
      give the places, not the speed).
    * **The add waves** (reference: 11, 45 and 66 % of each leg): Risen come out of the Shredder's side. The
      compositions are ours (designed from the creatures the client names for the encounter: Cadets, Grunts,
      Plunderers, Zombiethings, a Nabber, a Brute, Pouncers and Regor the Rancid).
    * **The Shredder** (reference: "WARNING: THE SHREDDER IS STARTING!" at the end of a leg): at the end of a
      leg he stops and the saws come twice; each takes two of the three lanes of the bridge (W -42..-28, mid
      -28..-14, E -14..0) and the raid has five seconds to be in the third (lethal otherwise). Then he walks
      back and the waves start again. Clean Sweep (Spell4 86850, the retail saw) is not cast: its square covers
      the whole bridge, the retail saws were units in the lanes.
    * **Scrubber Bubbles** (Spell4 83944, cast 2 s, circle r5): when the cast completes the Risen within 5 m of
      its target are launched into the Shredder (killed); twenty at once earn "Defeat Swabbie Ski'Li after
      launching 20 Risen with Scrubber Bubbles within 3 seconds" (5348).

  Script state for the simulator: `leg`, `leg_at`, `wave`, `saws`, `launched`.
  """
  use BezgelorWorld.Script.Encounter

  require Logger

  alias BezgelorWorld.Script.{Context, Encounter}
  alias BezgelorWorld.Scripts.RedmoonTerror.Fight

  @start {-20.05, 597.66, -809.43}
  @finish {-20.5, 597.89, -973.21}
  @leg_ms 150_000
  @walk_step 1_000
  @speed 1.2
  @waves [{0.11, 1}, {0.45, 2}, {0.66, 3}]
  @lanes [-42.0, -28.0, -14.0, 0.0]
  @warn_ms 5_000
  @saw_start_ms 1_500
  @saw_gap_ms 1_500
  @saws 2

  @scrubber 83_944
  @bubble_radius 5.0
  @earned_needed 20
  @risen [69_110, 69_111, 69_112, 69_113, 68_614, 68_632, 68_633, 68_634]

  @wave_units %{
    1 => [{69_110, 4}, {69_111, 3}, {69_113, 3}],
    2 => [{69_110, 3}, {69_111, 2}, {69_112, 2}, {68_614, 1}, {68_633, 1}],
    3 => [{69_110, 3}, {69_113, 3}, {69_112, 2}, {68_632, 1}, {68_634, 2}]
  }

  @doc "The add wave `n` (1-3): `[{creature id, count}]`."
  def wave_units(n), do: Map.fetch!(@wave_units, n)

  @doc "The walk's ends: `{start, finish}`."
  def ends, do: {@start, @finish}

  @doc "The boss's place `f` (0..1) of the way along a leg (`:out` from the start, `:back` from the end)."
  def leg_position(:out, f), do: Fight.lerp(@start, @finish, f)
  def leg_position(:back, f), do: Fight.lerp(@finish, @start, f)

  @doc "The x of the middle of lane `i` (0 west, 1 middle, 2 east)."
  def lane_centre(i), do: (Enum.at(@lanes, i) + Enum.at(@lanes, i + 1)) / 2

  @doc "The lane (0 west, 1 middle, 2 east) of a bridge x, or nil off the bridge."
  def lane_of(x) do
    [a, b, c, d] = @lanes

    cond do
      x >= a and x < b -> 0
      x >= b and x < c -> 1
      x >= c and x <= d -> 2
      true -> nil
    end
  end

  @impl true
  def on_load(ctx), do: Encounter.chain(super(ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), fresh())} end)

  defp fresh, do: %{leg: :out, leg_at: nil, wave: 0, saws: nil, launched: 0}

  @impl true
  def on_enter_combat(target, ctx) do
    Encounter.chain(super(target, ctx), ctx, fn ctx ->
      {[{:timer, :walk, @walk_step}], %{state(ctx) | leg: :out, leg_at: now(ctx), wave: 0, saws: nil}}
    end)
  end

  @impl true
  # (`data` may carry `%{progress: f}`, the leg's progress, for the simulator and the tests)
  def on_timer(:walk, data, ctx) do
    s = state(ctx)

    if s.phase == nil or s.saws != nil do
      :ok
    else
      f = if is_map(data) and is_number(data[:progress]), do: data.progress, else: (now(ctx) - s.leg_at) / @leg_ms
      {waves, s} = waves(f, s)

      if f >= 1.0 do
        Logger.info("[Script] Swabbie Ski'Li: the end of the bridge, the Shredder starts", zone_id: ctx.world_id)
        Fight.mechanic(ctx, "Swabbie Ski'Li", "shredder", "started")
        {waves ++ [{:timer, :saw_warn, @saw_start_ms}], %{s | saws: %{n: 0, safe: nil}}}
      else
        target = leg_position(s.leg, min(f + @walk_step / @leg_ms, 1.0))
        {waves ++ [{:move_to, :self, target, @speed}, {:timer, :walk, @walk_step}], s}
      end
    end
  end

  # The saws: the warning names the lane that is safe, five seconds later the other two are lethal.
  def on_timer(:saw_warn, data, ctx) do
    s = state(ctx)

    if s.phase == nil or s.saws == nil do
      :ok
    else
      safe = if is_map(data) and data[:safe] in 0..2, do: data.safe, else: Enum.random(0..2)
      name = Enum.at(["west", "middle", "east"], safe)

      {[{:yell, :self, "The saws! Get in the #{name} lane!"}, {:timer, :saw_hit, @warn_ms}], %{s | saws: %{s.saws | safe: safe}}}
    end
  end

  def on_timer(:saw_hit, _data, ctx) do
    s = state(ctx)

    if s.phase == nil or s.saws == nil do
      :ok
    else
      hit =
        for p <- Context.players(ctx), p.alive?, lane = lane_of(elem(p.position, 0)), lane != nil, lane != s.saws.safe, do: Fight.lethal(p)

      n = s.saws.n + 1
      Logger.info("[Script] Swabbie Ski'Li: saw #{n}, #{length(hit)} caught outside lane #{s.saws.safe}", zone_id: ctx.world_id)
      Fight.mechanic(ctx, "Swabbie Ski'Li", "saw", "#{length(hit)}_caught")

      if n >= @saws do
        leg = if s.leg == :out, do: :back, else: :out
        {hit ++ [{:timer, :walk, @saw_gap_ms}], %{s | saws: nil, leg: leg, leg_at: now(ctx) + @saw_gap_ms, wave: 0}}
      else
        {hit ++ [{:timer, :saw_warn, @saw_gap_ms}], %{s | saws: %{s.saws | n: n}}}
      end
    end
  end

  def on_timer(name, data, ctx), do: super(name, data, ctx)

  # The waves whose place along the leg has been reached.
  defp waves(f, s) do
    case Enum.at(@waves, s.wave) do
      {at, n} when f >= at ->
        Logger.info("[Script] Swabbie Ski'Li: add wave #{n}")
        spawns = for {id, count} <- wave_units(n), do: {:spawn, id, {:around, :self, 12.0}, %{count: count, tag: {:wave, n}, faction: 1209, level: 50, aggro: true}}
        {more, s} = waves(f, %{s | wave: s.wave + 1})
        {spawns ++ more, s}

      _ ->
        {[], s}
    end
  end

  # Scrubber Bubbles landed: the Risen around its target go into the Shredder.
  @impl true
  def on_cast_completed(@scrubber, hit, ctx) do
    case Enum.find_value(hit, &Context.player(ctx, &1)) do
      nil ->
        :ok

      %{position: at} ->
        launched = for r <- Context.creatures_in_range(ctx, at, @bubble_radius), r.creature_id in @risen, do: r
        n = length(launched)
        Logger.info("[Script] Swabbie Ski'Li: Scrubber Bubbles launch #{n} Risen", zone_id: ctx.world_id)
        Fight.mechanic(ctx, "Swabbie Ski'Li", "scrubber_bubbles", "#{n}_launched")

        kills = for r <- launched, do: {:hurt, r.guid, max((r.max_health || 1) * 2, 1_000_000), nil}
        earned = if n >= @earned_needed, do: [Fight.earn(Fight.objective("swabbie_skili", "launch"))], else: []
        {kills ++ earned, %{state(ctx) | launched: max(state(ctx).launched, n)}}
    end
  end

  def on_cast_completed(_spell, _hit, _ctx), do: :ok

  @impl true
  def on_evade(ctx) do
    Encounter.chain(super(ctx), ctx, fn ctx ->
      {[{:despawn, {:spawned, {:wave, 1}}}, {:despawn, {:spawned, {:wave, 2}}}, {:despawn, {:spawned, {:wave, 3}}}, {:move_to, :self, @start, 12.0}],
       Map.merge(state(ctx), fresh())}
    end)
  end
end
