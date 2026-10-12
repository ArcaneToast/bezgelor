defmodule BezgelorWorld.Scripts.WorldBoss do
  @moduledoc """
  An open-world boss's lifecycle, as a map script bound by the registry to
  the boss's world for every world boss with a `script` block in
  `world-bosses.json` (its args are the boss spec, see
  `BezgelorWorld.Script.EncounterSpec.load_world_bosses/0`). The fight itself
  is the boss's encounter script (`BezgelorWorld.Script.Encounter`).

  States (**guess**, built from the public event's objective types as the
  research doc proposes; docs/world-bosses/kraggar.md):

    * `:idle` - waiting for the natural respawn (uniformly 24-48 h after the
      zone starts or the last kill: "1-2 days", reference) or a summon;
    * `:arriving` - the public event starts and the arrival countdown runs
      (the timer objective, 120 s for Kraggar: "... is reforming!", derived);
    * `:active` - the boss is spawned at its WorldLocation2 anchor;
    * a wipe: the encounter despawns the boss on reset and signals
      `boss_reset`; the countdown runs again ("reforming") and the boss returns
      at full health;
    * the kill: the kill objective advances, the public event completes
      (success), and the natural respawn timer starts again.

  Signals (the portal's "trigger hook" and the `!script` GM command):
  `:summon` (start the arrival now), `:spawn_now` (skip the countdown),
  `:despawn` (remove the boss, back to idle). The Data Cache summon (75
  Progenitor Access Particles, derived) needs item use on the cache and comes
  with the public events feature.
  """
  use BezgelorWorld.Script

  alias BezgelorProtocol.Packets.World.Chat.ServerChat

  require Logger

  @hour_ms 3_600_000

  @impl true
  def on_load(ctx) do
    boss = args(ctx)
    {[natural_respawn(boss)], %{phase: :idle, since: now(ctx)}}
  end

  @impl true
  def on_signal(name, _data, ctx) when name in [:summon, "summon"] do
    case state(ctx).phase do
      phase when phase in [:idle, :defeated] -> arrive(ctx)
      _ -> :ok
    end
  end

  def on_signal(name, _data, ctx) when name in [:spawn_now, "spawn_now"] do
    case state(ctx).phase do
      :active -> :ok
      _ -> spawn_boss(ctx, [{:public_event, :start, args(ctx).public_event_id}, {:cancel_timer, :arrive}])
    end
  end

  def on_signal(name, _data, ctx) when name in [:boss_reset, "boss_reset"] do
    if state(ctx).phase == :active do
      Logger.info("[Script] #{args(ctx).name} is reforming after a wipe", zone_id: ctx.world_id)
      arrive(ctx, "#{args(ctx).name} is reforming!")
    else
      :ok
    end
  end

  def on_signal(name, _data, ctx) when name in [:despawn, "despawn"] do
    {[{:despawn, {:spawned, :boss}}, {:cancel_timer, :arrive}, natural_respawn(args(ctx))],
     %{state(ctx) | phase: :idle, since: now(ctx)}}
  end

  def on_signal(_name, _data, _ctx), do: :ok

  @impl true
  def on_timer(:natural_spawn, _data, ctx) do
    if state(ctx).phase in [:idle, :defeated], do: arrive(ctx), else: :ok
  end

  def on_timer(:arrive, _data, ctx) do
    if state(ctx).phase == :arriving, do: spawn_boss(ctx, []), else: :ok
  end

  def on_timer(_name, _data, _ctx), do: :ok

  @impl true
  def on_unit_death(%{type: :creature, creature_id: id}, _killer, ctx) do
    boss = args(ctx)

    if id == boss.creature_id and state(ctx).phase == :active do
      advance =
        if boss.kill_objective_id,
          do: [{:public_event, :advance, boss.public_event_id, boss.kill_objective_id, 1}],
          else: []

      {advance ++
         [
           {:public_event, :complete, boss.public_event_id, :success},
           announce("#{boss.name} has been defeated!"),
           natural_respawn(boss)
         ], %{state(ctx) | phase: :defeated, since: now(ctx)}}
    else
      :ok
    end
  end

  def on_unit_death(_unit, _killer, _ctx), do: :ok

  # -- steps ---------------------------------------------------------------------------

  defp arrive(ctx, text \\ nil) do
    boss = args(ctx)

    countdown =
      if boss.countdown_objective_id,
        do: [{:public_event, :activate, boss.public_event_id, boss.countdown_objective_id}],
        else: []

    {[
       {:public_event, :start, boss.public_event_id}
     ] ++
       countdown ++
       [
         announce(text || "#{boss.name} is coming!"),
         {:timer, :arrive, boss.arrival_ms}
       ], %{state(ctx) | phase: :arriving, since: now(ctx)}}
  end

  defp spawn_boss(ctx, extra) do
    boss = args(ctx)
    Logger.info("[Script] #{boss.name} spawns at #{inspect(boss.position)}", zone_id: ctx.world_id)

    kill =
      if boss.kill_objective_id,
        do: [{:public_event, :activate, boss.public_event_id, boss.kill_objective_id}],
        else: []

    {extra ++
       kill ++
       [
         {:spawn, boss.creature_id, boss.position, [tag: :boss, yaw: boss.yaw] ++ if(boss.level, do: [level: boss.level], else: [])},
         announce("#{boss.name} has arrived!")
       ], %{state(ctx) | phase: :active, since: now(ctx)}}
  end

  # Uniformly between the min and max natural respawn (designed; "1-2 days").
  defp natural_respawn(boss) do
    {min_h, max_h} = boss.respawn_hours
    ms = min_h * @hour_ms + :rand.uniform(max((max_h - min_h) * @hour_ms, 1))
    {:timer, :natural_spawn, ms}
  end

  # A system line to everyone in the zone (the public event's tracker shows
  # the countdown and the kill objective: BezgelorWorld.Zone.PublicEvents).
  defp announce(text), do: {:packet, :players, ServerChat.system(text)}
end
