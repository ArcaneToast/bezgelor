defmodule BezgelorWorld.Scripts.RedmoonTerror.Mordechai do
  @moduledoc """
  Mordechai Redmoon (objective 4554; Creature2 65800): the encounter block in `redmoon-terror.json` plus the
  airlocks. Research: `docs/raids/redmoon-terror.md` ("4. Mordechai Redmoon").

    * **The airlocks** (reference: RaidCore `Mordechai.lua`; at 85, 60, 35 and 10 % of his health): "I'll send ye
      into the great black, ye gutless mud skuppers!" The airlock opens, four Airlock Anchors (66056) stand at
      (93.85, 353.87, 209.71), (93.85, 353.87, 179.71), (123.85, 353.87, 209.71) and (123.85, 353.87, 179.71),
      the raid is pulled towards the opening (Decompression, Spell4 75340) and Mordechai can't be hurt
      (Pressure Shield, Spell4 85542; our flag stands for the aura). "Shut that bloody airlock, damn ye!": the airlock closes. Whoever is not held by
      an anchor when the airlock goes (Depressurize / Suffocation, Spell4 86826 / 86825, a kill) dies.
    * The length (20 s), the safe radius (4 m: the anchors' Safe Zone, Spell4 85592, circle r4) and the junk (a
      Hurtling Junk, Spell4 85586, on a random player every 5 s) are designed from those spells; the pull
      itself (a vector slide) is not built. The airlock has no chat text in the client tables: the two lines
      are RaidCore's locale strings (reference) and are told as yells.
    * The cleave, the orbs (Kinetic Discharge), Shatter Shock, Vicious Barrage and Cross Shot are the JSON's.
    * "Defeat Mordechai Redmoon in under 4 minutes" (5351) is the map script's clock.

  Script state for the simulator: `airlock` (`%{n, until}`), `airlocks`.
  """
  use BezgelorWorld.Script.Encounter

  require Logger

  alias BezgelorWorld.Script.{Context, Encounter}
  alias BezgelorWorld.Scripts.RedmoonTerror.Fight

  @anchor 66_056
  @anchors [
    {93.85, 353.87, 209.71},
    {93.85, 353.87, 179.71},
    {123.85, 353.87, 209.71},
    {123.85, 353.87, 179.71}
  ]
  @centre {108.85, 354.42, 194.71}
  @airlock_ms 20_000
  @safe_radius 4.0
  @junk_every_ms 5_000
  @junk 85_586

  @opens "I'll send ye into the great black, ye gutless mud skuppers!"
  @closes "Shut that bloody airlock, damn ye!"

  def anchors, do: @anchors
  def safe_radius, do: @safe_radius

  @doc "Players of `players` outside the safe zone of every anchor."
  def exposed(players) do
    Enum.reject(players, fn p -> Enum.any?(@anchors, &(Fight.dist2d(&1, p.position) <= @safe_radius)) end)
  end

  @impl true
  def on_load(ctx), do: Encounter.chain(super(ctx), ctx, fn ctx -> {[], Map.merge(state(ctx), %{airlock: nil, airlocks: 0})} end)

  @impl true
  def on_signal("airlock", _data, ctx) do
    s = state(ctx)

    if s.airlock != nil do
      :ok
    else
      n = s.airlocks + 1
      Logger.info("[Script] Mordechai: airlock #{n} opens", zone_id: ctx.world_id)
      Fight.mechanic(ctx, "Mordechai Redmoon", "airlock", "opened_#{n}")

      anchors = for a <- @anchors, do: {:spawn, @anchor, a, %{tag: :anchors, faction: 1209, level: 50}}

      {[
         {:yell, :self, @opens},
         {:set_flags, :self, %{invulnerable: true, passive: true}},
         {:move_to, :self, @centre, 20.0}
       ] ++ anchors ++ [{:timer, :anchor_flags, 300}, {:timer, :junk, @junk_every_ms}, {:timer, :depressurize, @airlock_ms}],
       %{s | airlock: %{n: n, until: now(ctx) + @airlock_ms}, airlocks: n}}
    end
  end

  def on_signal(name, data, ctx), do: super(name, data, ctx)

  @impl true
  def on_timer(:anchor_flags, _data, _ctx),
    do: [{:set_flags, {:spawned, :anchors}, %{invulnerable: true, passive: true, stationary: true}}, {:auto_attack, {:spawned, :anchors}, false}]

  def on_timer(:junk, _data, ctx) do
    s = state(ctx)

    case s.airlock && Context.random_player(ctx, 80.0, @centre) do
      %{guid: guid} -> [{:cast, :self, @junk, guid}, {:timer, :junk, @junk_every_ms}]
      _ -> if s.airlock, do: [{:timer, :junk, @junk_every_ms}], else: :ok
    end
  end

  # The airlock goes: whoever no anchor holds is lost.
  def on_timer(:depressurize, _data, ctx) do
    s = state(ctx)

    if s.airlock == nil do
      :ok
    else
      lost = exposed(Enum.filter(Context.players(ctx), & &1.alive?))
      Logger.info("[Script] Mordechai: airlock #{s.airlock.n} closes, #{length(lost)} lost to the void", zone_id: ctx.world_id)
      Fight.mechanic(ctx, "Mordechai Redmoon", "airlock", "closed_#{length(lost)}_lost")

      {Enum.map(lost, &Fight.lethal/1) ++
         [
           {:yell, :self, @closes},
           {:cancel_timer, :junk},
           {:despawn, {:spawned, :anchors}},
           {:set_flags, :self, %{invulnerable: false, passive: false}},
           {:signal, :self, :phase, s.airlock.n + 1}
         ], %{s | airlock: nil}}
    end
  end

  def on_timer(name, data, ctx), do: super(name, data, ctx)

  @impl true
  def on_evade(ctx) do
    Encounter.chain(super(ctx), ctx, fn ctx ->
      {[{:despawn, {:spawned, :anchors}}], Map.merge(state(ctx), %{airlock: nil, airlocks: 0})}
    end)
  end
end
