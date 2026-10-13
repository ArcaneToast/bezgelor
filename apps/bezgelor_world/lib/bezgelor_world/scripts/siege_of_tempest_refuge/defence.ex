defmodule BezgelorWorld.Scripts.SiegeOfTempestRefuge.Defence do
  @moduledoc """
  The exchange of blows between the attackers, the troopers and the turrets of the Siege of Tempest Refuge, and what the attackers do to the
  generator. Pure: the script (`Scripts.SiegeOfTempestRefuge`) calls `exchange/2` every two seconds with the positions it reads from the zone and
  carries out the answer (`{:hurt, ...}` actions, the integrity of the generator, the bombs).

  The creature AI of the zone fights players, not other creatures, so the fight between the two sides is scripted (designed: `combat` and `behaviour` of the
  adventure data, labelled guess):

    * a **trooper** or a **turret** (not disabled) hits the nearest attacker within its range;
    * an **attacker** hits the nearest trooper or turret within its range (a damage a second, times the difficulty's scale); a **tank** within reach of the
      generator hits the generator instead ("rush the generator", [ML]); an infantry unit or a boss with no defender in reach hits the generator when it is in
      reach of it;
    * a **saboteur** within `plant_range` of the generator plants a bomb (once), and sabotages the nearest turret within `sabotage_range` (Sabotaged!, Spell4 44807);
    * a **Bunker Buster** within `buster_range` of the generator destroys it ("destroy the generator on arrival", [ML]).

  Inputs: attackers `%{guid, pos, b}` (`b` is the behaviour map of the creature: `mode`, `range`, `dps`, `gen`), defenders `%{guid, pos, kind, damage,
  range, disabled?}`, and `opts`: `generator` position, `scale`, `tick_ms`, `plant_range`, `sabotage_range`, `buster_range`, `planted` (saboteur guids that
  have already planted).
  """

  @doc "Planar distance between two positions."
  def dist({x1, _, z1}, {x2, _, z2}), do: :math.sqrt((x1 - x2) * (x1 - x2) + (z1 - z2) * (z1 - z2))

  @doc "The result of one tick."
  def exchange(%{attackers: attackers, defenders: defenders}, opts) do
    scale = opts[:scale] || 1.0
    tick = opts[:tick_ms] || 2_000
    gen = opts.generator
    planted = MapSet.new(opts[:planted] || [])

    to_attackers =
      for d <- defenders, not Map.get(d, :disabled?, false), reduce: %{} do
        acc ->
          case nearest(attackers, d.pos, d.range, & &1.pos) do
            nil -> acc
            a -> Map.update(acc, a.guid, d.damage, &(&1 + d.damage))
          end
      end

    {to_defenders, generator} =
      for a <- attackers, a.b["mode"] in ~w(flag tank boss), reduce: {%{}, 0.0} do
        {hits, loss} ->
          dmg = round(a.b["dps"] * tick / 1000 * scale)
          at_gen = dist(a.pos, gen) <= a.b["range"]

          cond do
            a.b["mode"] == "tank" and at_gen ->
              {hits, loss + a.b["gen"] * scale}

            target = nearest(defenders, a.pos, a.b["range"], & &1.pos) ->
              {Map.update(hits, target.guid, dmg, &(&1 + dmg)), loss}

            at_gen ->
              {hits, loss + a.b["gen"] * scale}

            true ->
              {hits, loss}
          end
      end

    saboteurs = Enum.filter(attackers, &(&1.b["mode"] == "saboteur"))

    plant = for s <- saboteurs, not MapSet.member?(planted, s.guid), dist(s.pos, gen) <= opts.plant_range, do: s.guid

    sabotage =
      saboteurs
      |> Enum.flat_map(fn s ->
        case nearest(Enum.filter(defenders, &(&1.kind == :turret and not Map.get(&1, :disabled?, false))), s.pos, opts.sabotage_range, & &1.pos) do
          nil -> []
          t -> [t.guid]
        end
      end)
      |> Enum.uniq()

    arrived = for a <- attackers, a.b["mode"] == "buster", dist(a.pos, gen) <= opts.buster_range, do: a.guid

    %{to_attackers: to_attackers, to_defenders: to_defenders, generator: generator, plant: plant, sabotage: sabotage, arrived: arrived}
  end

  @doc "The nearest of `things` to `pos` within `range` (by `pos_fun`), or nil."
  def nearest(things, pos, range, pos_fun) do
    things
    |> Enum.map(fn t -> {dist(pos_fun.(t), pos), t} end)
    |> Enum.filter(fn {d, _} -> d <= range end)
    |> Enum.min_by(fn {d, _} -> d end, fn -> nil end)
    |> case do
      nil -> nil
      {_, t} -> t
    end
  end

  @doc "A point `distance` from `from` toward `to` (the y of `from`)."
  def toward({fx, fy, fz}, {tx, _, tz}, distance) do
    dx = tx - fx
    dz = tz - fz
    n = :math.sqrt(dx * dx + dz * dz)

    if n < 0.001,
      do: {fx, fy, fz},
      else: {fx + dx / n * distance, fy, fz + dz / n * distance}
  end
end
