defmodule BezgelorWorld.Scripts.HycrestInsurrection.Mine do
  @moduledoc """
  The mines of the Hycrest Insurrection: a creature that casts one spell on itself and is gone, either when a player
  comes close (`"mode": "proximity"`: the Land Mine's Detonate, 29061, a 10 m circle with a 1.2 s cast), a little
  after it appears (`"mode": "fuse"`: the Shatterforce Mine that Arsenax Severus' Severus Special summons, whose
  Severus Mine Explosion, 26842, is a 4 m circle with a 2.5 s cast) or when a player has used it (`"mode": "activate"`:
  the Explosive Sim-Mines of the New Player Experience, whose Dismantle cast sets off their Danger Zone, a 5 / 7 / 9 m
  circle with a 4 / 3 / 2 s cast). Written as data in its block of the instance JSON (`script.encounter.extra.mine`):

      {"mode": "proximity", "spell": 29061, "range": 5.0, "poll_ms": 500, "gone_ms": 1500}
      {"mode": "fuse", "spell": 26842, "after_ms": 2000, "gone_ms": 3000}
      {"mode": "activate", "spell": 85430, "gone_ms": 5500}

  `gone_ms` runs from the moment the mine goes off: its cast and the explosion after it. Killing the mine first stops
  it; a mine that has gone off does not go off again. Also used by the Siege of Tempest Refuge, the Bay of Betrayal
  and the New Player Experience. Bound by `script.module: "HycrestInsurrection.Mine"`.
  """
  use BezgelorWorld.Script.Encounter

  alias BezgelorWorld.Script.{Context, Encounter}

  @impl true
  def on_load(ctx) do
    Encounter.chain(Encounter.on_load(ctx), ctx, fn ctx ->
      m = mine(ctx)

      timers =
        case m["mode"] do
          "activate" -> []
          "fuse" -> [{:timer, :tick, m["after_ms"] || 2_000}]
          _ -> [{:timer, :tick, m["poll_ms"] || 500}]
        end

      {timers, Map.put(state(ctx), :armed, true)}
    end)
  end

  @impl true
  def on_timer(:tick, _data, ctx) do
    m = mine(ctx)

    cond do
      not Map.get(state(ctx), :armed, false) ->
        :ok

      m["mode"] == "fuse" ->
        go(ctx, m)

      true ->
        owner = owner(ctx)

        case owner && owner.alive? && Context.players_in_range(ctx, owner.position, m["range"] || 5.0) do
          [_ | _] -> go(ctx, m)
          _ -> [{:timer, :tick, m["poll_ms"] || 500}]
        end
    end
  end

  def on_timer(:gone, _data, _ctx), do: [{:despawn, :self}]
  def on_timer(name, data, ctx), do: Encounter.on_timer(name, data, ctx)

  # A player used it (its activate spell succeeded on it: `Zone.Instance.unit_activated/3`).
  @impl true
  def on_activate(_player, _unit, :activate, ctx) do
    m = mine(ctx)
    if m["mode"] == "activate" and Map.get(state(ctx), :armed, false), do: go(ctx, m), else: :ok
  end

  def on_activate(_player, _unit, _kind, _ctx), do: :ok

  @impl true
  def on_death(killer, ctx), do: Encounter.chain(Encounter.on_death(killer, ctx), ctx, fn ctx -> {[], Map.put(state(ctx), :armed, false)} end)

  defp go(ctx, m) do
    {[{:cast, :self, m["spell"], :self}, {:timer, :gone, m["gone_ms"] || 1_500}], Map.put(state(ctx), :armed, false)}
  end

  defp mine(ctx), do: Map.get(args(ctx).extra || %{}, "mine", %{})
end
