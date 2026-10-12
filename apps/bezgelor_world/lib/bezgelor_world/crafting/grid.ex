defmodule BezgelorWorld.Crafting.Grid do
  @moduledoc """
  Coordinate crafting (cooking, technologist, architect): the grid rules,
  pure. Evidence from the decompiled client (`docs/research/2026-10-11-crafting.md`):

    * **The server owns the cursor** [client]. `CraftingLib.AddAdditive` only
      validates and sends ClientCraftingAdditive; the client draws the cursor
      at ServerCraftingCurrentCraft's DiscoveryCoordinatesX/Y. The cursor
      starts at the centre (0, 0) and each additive moves it by its
      TradeskillAdditive `vectorX`/`vectorY`.
    * The additive's `radius` is the circle the client draws around the
      estimate (server cursor + vector). Designed: the move lands at a uniformly
      random point of that circle, so an additive is precise to its radius.
    * **Which variant** [client, `5a0050`]: the base schematic's children in
      table order; a child is hit when the cursor is within its `radius` of its
      centre. The centre of a discoverable child (flag 0x2) is the character's
      own coordinate (sent in ServerProfessionsLoad / ServerSchematicAddLearned),
      of any other child its `vectorX`/`vectorY`. The first hit wins; the client
      tests only the children the player knows. `critRadius`, `priority` and the
      crit output are never read (and are 0 in every child row).
    * The server also tests the discoverable children the player hasn't found:
      landing in one **discovers** it (HotOrCold Success, 3) and crafts it.
    * A miss crafts the base schematic and reports how close the nearest
      undiscovered variant is: HotOrCold Cold 0 / Warm 1 / Hot 2 (designed
      thresholds: Hot within 1.0 of its circle, Warm within 2.5) and the
      direction towards it (CodeEnumCraftingDirection: None 0, N 1, NE 2, E 3,
      SE 4, S 5, SW 6, W 7, NW 8; north is +Y).
    * A discoverable child's coordinate is chosen once per character (designed,
      from the band the client draws): its `vectorX`..`vectorY` hold the band's
      inner and outer distance and `discoverableAngle` its direction in degrees;
      the coordinate is at a uniformly random distance in the band and within
      22.5 degrees of that direction (one compass sector).
  """

  alias BezgelorData.Tradeskills, as: Data

  @hot 1.0
  @warm 2.5
  @sector 22.5

  @cold_v 0
  @warm_v 1
  @hot_v 2
  @success_v 3

  @doc "HotOrCold value of a discovery (3)."
  def success, do: @success_v

  @doc """
  Move the cursor by an additive: `{x, y}` + vector + a random point of the
  additive's radius. `rand` returns a float in [0, 1).
  """
  @spec apply_additive({float(), float()}, map(), (-> float())) :: {float(), float()}
  def apply_additive({x, y}, %{vectorX: vx, vectorY: vy} = additive, rand \\ &:rand.uniform/0) do
    r = Map.get(additive, :radius, 0.0) * :math.sqrt(rand.())
    a = 2 * :math.pi() * rand.()
    {x + vx + r * :math.cos(a), y + vy + r * :math.sin(a)}
  end

  @doc """
  The variant a cursor lands in. `children` are the base schematic's variant
  rows; `known?` tells whether the player knows one; `centre` gives a child's
  centre (`{x, y}` or nil when a discoverable child has no coordinate yet).
  Returns `{:known, child}`, `{:discovered, child}` or `:miss`.
  """
  @spec result({float(), float()}, [map()], (map() -> boolean()), (map() -> {float(), float()} | nil)) ::
          {:known, map()} | {:discovered, map()} | :miss
  def result(cursor, children, known?, centre) do
    children
    |> Enum.sort_by(& &1.id)
    |> Enum.find_value(:miss, fn child ->
      with {_, _} = c <- centre.(child),
           true <- distance(cursor, c) <= child.radius do
        cond do
          known?.(child) -> {:known, child}
          Data.discoverable?(child) -> {:discovered, child}
          true -> nil
        end
      else
        _ -> nil
      end
    end)
  end

  @doc """
  HotOrCold and direction for a miss: towards the nearest undiscovered child
  (`targets` are `{child, {x, y}}`). `{0, 0}` with no target.
  """
  @spec hot_cold({float(), float()}, [{map(), {float(), float()}}]) :: {0..2, 0..8}
  def hot_cold(_cursor, []), do: {@cold_v, 0}

  def hot_cold(cursor, targets) do
    {child, centre} = Enum.min_by(targets, fn {child, c} -> distance(cursor, c) - child.radius end)
    gap = max(distance(cursor, centre) - child.radius, 0.0)
    heat = cond do
      gap <= @hot -> @hot_v
      gap <= @warm -> @warm_v
      true -> @cold_v
    end

    {heat, direction(cursor, centre)}
  end

  @doc "CodeEnumCraftingDirection from one point towards another (north is +Y)."
  @spec direction({float(), float()}, {float(), float()}) :: 0..8
  def direction({x1, y1}, {x2, y2}) do
    dx = x2 - x1
    dy = y2 - y1

    if dx == 0 and dy == 0 do
      0
    else
      # Compass bearing: 0 = north (+Y), clockwise.
      bearing = :math.atan2(dx, dy) * 180 / :math.pi()
      bearing = if bearing < 0, do: bearing + 360, else: bearing
      sector = rem(trunc((bearing + 22.5) / 45), 8)
      # N, NE, E, SE, S, SW, W, NW
      sector + 1
    end
  end

  @doc """
  A discoverable child's coordinate for one character: a random point of its
  band (`vectorX`..`vectorY` from the centre) within one sector of
  `discoverableAngle` (degrees, counter-clockwise from +X).
  """
  @spec discovery_point(map(), (-> float())) :: {float(), float()}
  def discovery_point(child, rand \\ &:rand.uniform/0) do
    {inner, outer} = {min(child.vectorX, child.vectorY), max(child.vectorX, child.vectorY)}
    d = inner + (outer - inner) * rand.()
    angle = (Map.get(child, :discoverableAngle, 0.0) + (rand.() * 2 - 1) * @sector) * :math.pi() / 180
    {Float.round(d * :math.cos(angle), 3), Float.round(d * :math.sin(angle), 3)}
  end

  @doc "Euclidean distance on the grid."
  def distance({x1, y1}, {x2, y2}), do: :math.sqrt((x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2))
end
