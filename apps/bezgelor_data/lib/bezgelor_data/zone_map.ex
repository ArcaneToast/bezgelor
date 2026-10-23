defmodule BezgelorData.ZoneMap do
  @moduledoc """
  The WorldZone at a point of a world, from the client's own map files: the
  server works out the zone a player is in rather than trusting the client's
  ClientZoneChange.

  A world map's areas (`BezgelorData.Terrain`) carry, per 32 m cell, four
  WorldZone ids (cell flag 0x10000000) and, where a zone border crosses the
  cell, 64 x 64 bytes of bound flags (0x00010000). The zone at a point is
  NexusForever's `MapFileCell.GetWorldZoneId`: the flags byte at
  `((x mod 32) * 2, (z mod 32) * 2)` picks id 2 (0x10), else id 1 (0x08), else
  id 0; a cell without bounds is id 0. NexusForever reads the same files for
  its `.nfmap` and moves a player's zone by them (`WorldEntity.UpdateZone`).
  `tools/terrain/extract_terrain.py` writes one `<Map>.bzz` per map beside the
  terrain heights, with the id index of each 1 m square already resolved.

  Only the map's terrain cells: interiors that are their own zone in the client
  (a building or a cave with another WorldZone above or below the terrain) are
  not told apart. Checked against the captured creature spawns, whose `area_id`
  NexusForever's world database recorded on retail
  (`tools/terrain/check_zones.py`): Eastern 88.5% in their own zone and 6.4%
  in its parent or child, Western 89.6% and 4.9%, NewCentral 91.2% and 5.2%.

  The files live in the terrain directory (`BezgelorData.Terrain.dir/0`) and
  are not part of the repository. Without a file for a map, `zone_at/2`
  returns `:unknown` (logged once per map) and callers fall back to what they
  did before (the client's report).

  A lookup opens the file and reads three small blocks: microseconds, no
  process, no memory held.
  """

  require Logger

  alias BezgelorData.Terrain

  @magic "BZZN"
  @version 1
  @grids 128
  @origin 64
  @grid_size 512
  @cell_size 32

  @doc "Whether any zone file is present in the terrain directory."
  @spec available?() :: boolean()
  def available? do
    Terrain.dir() |> Path.join("*.bzz") |> Path.wildcard() |> Enum.any?()
  end

  @doc "Whether world `world_id`'s map has a zone file."
  @spec available?(non_neg_integer()) :: boolean()
  def available?(world_id) do
    case Terrain.map_name(world_id) do
      nil -> false
      map -> File.regular?(path(map))
    end
  end

  @doc """
  The WorldZone at `{x, _, z}` in world `world_id`: `{:ok, zone_id}`, `:none`
  where the map has no zone data (outside its cells, or a zone id of 0), or
  `:unknown` when the map has no zone file.
  """
  @spec zone_at(non_neg_integer() | nil, {number(), number(), number()}) ::
          {:ok, pos_integer()} | :none | :unknown
  def zone_at(world_id, {x, _y, z}) when is_integer(world_id) do
    case Terrain.map_name(world_id) do
      nil -> :unknown
      map -> zone(map, x, z)
    end
  end

  def zone_at(_world_id, _position), do: :unknown

  @doc "The WorldZone at `{x, z}` on map `map` (`\"Eastern\"`): as `zone_at/2`."
  @spec zone(String.t(), number(), number()) :: {:ok, pos_integer()} | :none | :unknown
  def zone(map, x, z) when is_binary(map) and is_number(x) and is_number(z) do
    tx = x + @origin * @grid_size
    tz = z + @origin * @grid_size
    gx = floor(tx / @grid_size)
    gz = floor(tz / @grid_size)
    path = path(map)

    case :file.open(String.to_charlist(path), [:read, :raw, :binary]) do
      {:ok, fd} ->
        try do
          if gx in 0..(@grids - 1) and gz in 0..(@grids - 1),
            do: read_zone(fd, map, gx, gz, tx, tz),
            else: :none
        after
          :file.close(fd)
        end

      {:error, reason} ->
        missing(map, path, reason)
        :unknown
    end
  end

  def zone(_map, _x, _z), do: :none

  defp path(map), do: Path.join(Terrain.dir(), map <> ".bzz")

  defp read_zone(fd, map, gx, gz, tx, tz) do
    cx = rem(floor(tx / @cell_size), 16)
    cz = rem(floor(tz / @cell_size), 16)

    with {:ok, <<@magic, @version::little-32>>} <- :file.pread(fd, 0, 8),
         {:ok, grid} when grid > 0 <- read_u32(fd, 8 + (gz * @grids + gx) * 4),
         {:ok, cell} when cell > 0 <- read_u32(fd, grid + (cz * 16 + cx) * 4),
         {:ok, <<ids::binary-size(16), varied>>} <- :file.pread(fd, cell, 17),
         {:ok, index} <- square_index(fd, cell, varied, tx, tz),
         id when id > 0 <- id_at(ids, index) do
      {:ok, id}
    else
      {:ok, <<_::binary-size(8)>>} ->
        missing(map, "#{map}.bzz", :bad_version)
        :unknown

      _ ->
        :none
    end
  end

  # The id index of the 1 m square (x mod 32, z mod 32) of the cell.
  defp square_index(_fd, _cell, 0, _tx, _tz), do: {:ok, 0}

  defp square_index(fd, cell, _varied, tx, tz) do
    sx = rem(floor(tx), @cell_size)
    sz = rem(floor(tz), @cell_size)

    case :file.pread(fd, cell + 17 + sz * @cell_size + sx, 1) do
      {:ok, <<index>>} when index in 0..3 -> {:ok, index}
      _ -> :error
    end
  end

  defp id_at(ids, index) do
    <<_::binary-size(index * 4), id::little-32, _::binary>> = ids
    id
  end

  defp read_u32(fd, offset) do
    case :file.pread(fd, offset, 4) do
      {:ok, <<value::little-32>>} -> {:ok, value}
      other -> other
    end
  end

  # Logged once per map and reason.
  defp missing(map, path, reason) do
    key = {__MODULE__, :missing, map}

    if :persistent_term.get(key, nil) != reason do
      :persistent_term.put(key, reason)

      Logger.warning(
        "[ZoneMap] no zone map for map #{map} (#{path}: #{inspect(reason)}); the client's zone " <>
          "reports are used there. Generate it with tools/terrain/extract_terrain.py"
      )
    end
  end
end
