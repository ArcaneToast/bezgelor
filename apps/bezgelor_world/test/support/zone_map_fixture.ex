defmodule BezgelorWorld.ZoneMapFixture do
  @moduledoc """
  Writes a zone map (`<Map>.bzz`, the layout `tools/terrain/extract_terrain.py`
  writes and `BezgelorData.ZoneMap` reads) for tests: `%{{gx, gz} => %{cell index
  => zone id}}`, each cell with one zone (cell index y * 16 + x; grid 64, 64 is
  x and z 0..512).
  """

  def write(dir, map, grids) do
    File.mkdir_p!(dir)
    header = 8 + 128 * 128 * 4

    {offsets, body} =
      grids
      |> Enum.sort()
      |> Enum.reduce({%{}, <<>>}, fn {{gx, gz}, cells}, {offsets, body} ->
        start = header + byte_size(body)
        {table, data} = cells_block(cells, start + 256 * 4)
        {Map.put(offsets, gz * 128 + gx, start), body <> table <> data}
      end)

    index = for i <- 0..(128 * 128 - 1), into: <<>>, do: <<Map.get(offsets, i, 0)::little-32>>
    File.write!(Path.join(dir, map <> ".bzz"), ["BZZN", <<1::little-32>>, index, body])
  end

  defp cells_block(cells, data_at) do
    Enum.reduce(0..255, {<<>>, <<>>}, fn index, {table, data} ->
      case Map.fetch(cells, index) do
        {:ok, zone} ->
          {table <> <<data_at + byte_size(data)::little-32>>,
           data <> <<zone::little-32, 0::little-32, 0::little-32, 0::little-32, 0>>}

        :error ->
          {table <> <<0::little-32>>, data}
      end
    end)
  end
end
