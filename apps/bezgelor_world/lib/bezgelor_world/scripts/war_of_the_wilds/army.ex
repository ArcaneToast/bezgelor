defmodule BezgelorWorld.Scripts.WarOfTheWilds.Army do
  @moduledoc """
  The two armies of War of the Wilds as pure functions: who hits whom each tick, where a unit stands, and how a Moodie squad is made up.

  The creature AI fights players, not other creatures, so the fight between the Skeech and the Moodies is scripted (designed: the `army` block of
  `war-of-the-wilds.json`, labelled guess): every two seconds the map script calls `exchange/2` with the units it reads from the zone and carries out the
  answer as `{:hurt, ...}` actions. A unit hits the nearest enemy unit in its range (a structure, such as a Giant Totem, counts as a unit with a radius).

  A unit is `%{guid, side: :skeech | :moodie, pos, dps, range}`, optionally with a `radius` (the reach to a structure is measured from its edge).
  """

  @doc "Planar distance between two positions."
  def dist({x1, _, z1}, {x2, _, z2}), do: :math.sqrt((x1 - x2) * (x1 - x2) + (z1 - z2) * (z1 - z2))

  @doc """
  The damage each unit takes in one tick: `%{guid => damage}`. `units` are all the units of both sides; `opts`: `tick_ms`, `scale` (a map `side => factor` on the
  damage that side deals).
  """
  def exchange(units, opts) do
    tick = (opts[:tick_ms] || 2000) / 1000
    scale = opts[:scale] || %{}
    {skeech, moodie} = Enum.split_with(units, &(&1.side == :skeech))

    Map.merge(hits(skeech, moodie, tick, scale[:skeech] || 1.0), hits(moodie, skeech, tick, scale[:moodie] || 1.0), fn _g, a, b -> a + b end)
  end

  defp hits(attackers, targets, tick, scale) do
    for a <- attackers, a.dps > 0, t = nearest(targets, a.pos, a.range), t != nil, reduce: %{} do
      acc ->
        dmg = round(a.dps * tick * scale)
        Map.update(acc, t.guid, dmg, &(&1 + dmg))
    end
  end

  @doc "The nearest of `candidates` within `range` of `pos` (nil when none)."
  def nearest(candidates, pos, range) do
    candidates
    |> Enum.map(fn c -> {dist(pos, c.pos) - Map.get(c, :radius, 0.0), c} end)
    |> Enum.filter(fn {d, _} -> d <= range end)
    |> Enum.min_by(&elem(&1, 0), fn -> nil end)
    |> case do
      nil -> nil
      {_d, c} -> c
    end
  end

  @doc "Is any of `units` of `side` within `range` of `pos`?"
  def any_near?(units, side, pos, range), do: Enum.any?(units, &(&1.side == side and dist(&1.pos, pos) <= range))

  @doc "A place on a ring round `center`, the same for a guid every time (so a squad spreads out instead of stacking)."
  def spot({cx, cy, cz}, guid, radius) do
    a = :erlang.phash2(guid, 360) * :math.pi() / 180
    r = radius * (0.5 + :erlang.phash2({guid, :r}, 50) / 100)
    {cx + r * :math.cos(a), cy, cz + r * :math.sin(a)}
  end

  @doc "The point `distance` from `from` toward `to`."
  def toward({fx, fy, fz}, {tx, _ty, tz}, distance) do
    d = max(dist({fx, fy, fz}, {tx, 0, tz}), 0.001)
    {fx + (tx - fx) / d * distance, fy, fz + (tz - fz) / d * distance}
  end

  @doc """
  What a Moodie squad is made of: `n` keys of the army table (`adventure.units`). `held` is the Moodie control points, `upgrades` the Moodie shrine lines
  (`line => 0..2`): tier-2 units from four points held, a tier-3 unit of each upgraded line from eight.
  """
  def moodie_squad(held, upgrades, n) do
    cycle = ~w(moodie_warrior moodie_shaman moodie_hunter)
    tier2 = Enum.drop(cycle, rem(held, 3)) ++ Enum.take(cycle, rem(held, 3))
    extras = if(held >= 4, do: [hd(tier2)], else: []) ++ if(held >= 8, do: Enum.take(tier3(upgrades), 1), else: [])
    Enum.take(extras ++ List.duplicate("moodie_basic", n), n)
  end

  defp tier3(upgrades) do
    for {line, key1, key2} <- [{"battle", "moodie_tribeguard", "moodie_tribeguard"}, {"magic", "moodie_frost_shaman", "moodie_blood_shaman"}, {"hunt", "moodie_packmaster", "moodie_packmaster"}],
        v = Map.get(upgrades, line, 0),
        v > 0,
        do: if(v == 2, do: key2, else: key1)
  end
end
