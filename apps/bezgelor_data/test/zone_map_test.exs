defmodule BezgelorData.ZoneMapTest do
  @moduledoc """
  WorldZones from a `.bzz` file (`BezgelorData.ZoneMap`): the layout
  `tools/terrain/extract_terrain.py` writes, a cell with one zone and a cell a
  zone border crosses, and `:none` / `:unknown` where there is nothing to read.
  With the generated maps present, also points where a real client stood, with the
  zone the log gives for each.
  """
  use ExUnit.Case, async: false

  alias BezgelorData.ZoneMap

  @tmp Path.join(
         System.tmp_dir!(),
         "bezgelor_zone_map_test_#{System.unique_integer([:positive])}"
       )

  # One area (grid gx, gz) with two cells: cell 0 all zone `uniform`, cell 1
  # (x + 32 m) split at x = 16 m into ids[0] (west) and ids[1] (east).
  def write_map(dir, map, gx, gz, uniform, {west, east}) do
    File.mkdir_p!(dir)
    grid_at = 8 + 128 * 128 * 4
    cell0 = grid_at + 256 * 4
    cell1 = cell0 + 17

    grid_index =
      for i <- 0..(128 * 128 - 1),
          into: <<>>,
          do: <<if(i == gz * 128 + gx, do: grid_at, else: 0)::little-32>>

    cell_index =
      for i <- 0..255, into: <<>> do
        <<case(i,
            do: (
              0 -> cell0
              1 -> cell1
              _ -> 0
            )
          )::little-32>>
      end

    squares = for _z <- 0..31, x <- 0..31, into: <<>>, do: <<if(x < 16, do: 0, else: 1)>>

    File.write!(Path.join(dir, map <> ".bzz"), [
      "BZZN",
      <<1::little-32>>,
      grid_index,
      cell_index,
      <<uniform::little-32, 0::little-32, 0::little-32, 0::little-32, 0>>,
      <<west::little-32, east::little-32, 0::little-32, 0::little-32, 1>>,
      squares
    ])
  end

  setup do
    previous = Application.get_env(:bezgelor_data, :terrain_dir)
    Application.put_env(:bezgelor_data, :terrain_dir, @tmp)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_data, :terrain_dir, previous),
        else: Application.delete_env(:bezgelor_data, :terrain_dir)

      File.rm_rf!(@tmp)
    end)

    :ok
  end

  # Grid 72, 59: x 4096..4608, z -2560..-2048. Cell 0 is x 4096..4128, cell 1 x 4128..4160.
  test "a cell's zone, a border inside a cell, nothing outside" do
    write_map(@tmp, "Zones", 72, 59, 101, {201, 202})

    assert ZoneMap.zone("Zones", 4100.0, -2550.0) == {:ok, 101}
    assert ZoneMap.zone("Zones", 4127.9, -2528.1) == {:ok, 101}
    # Cell 1: west of x 4144 (its 16 m) zone 201, east 202.
    assert ZoneMap.zone("Zones", 4130.0, -2550.0) == {:ok, 201}
    assert ZoneMap.zone("Zones", 4143.9, -2530.0) == {:ok, 201}
    assert ZoneMap.zone("Zones", 4144.0, -2550.0) == {:ok, 202}
    assert ZoneMap.zone("Zones", 4159.0, -2529.0) == {:ok, 202}
    # The next cell has no zone data, the next grid isn't there, outside the grids.
    assert ZoneMap.zone("Zones", 4160.5, -2550.0) == :none
    assert ZoneMap.zone("Zones", 3000.0, -2550.0) == :none
    assert ZoneMap.zone("Zones", 40_000.0, 0.0) == :none
  end

  test "a map without a file, a bad file, a world without a map" do
    assert ZoneMap.zone("NoSuchMap", 0.0, 0.0) == :unknown

    File.mkdir_p!(@tmp)
    File.write!(Path.join(@tmp, "Bad.bzz"), "nope")
    assert ZoneMap.zone("Bad", 0.0, 0.0) == :none
    assert ZoneMap.zone_at(999_999, {0.0, 0.0, 0.0}) == :unknown
    assert ZoneMap.zone_at(nil, {0.0, 0.0, 0.0}) == :unknown
  end

  test "zone_at/2 by world (World.assetPath) and available?/1" do
    write_map(@tmp, "Eastern", 72, 59, 101, {201, 202})

    assert ZoneMap.available?()
    assert ZoneMap.available?(51)
    refute ZoneMap.available?(999_999)
    assert ZoneMap.zone_at(51, {4100.0, -900.0, -2550.0}) == {:ok, 101}
  end

  describe "the generated zone maps" do
    # Needs the zone files of tools/terrain/extract_terrain.py; the test helper
    # excludes :zone_map when they are absent (BezgelorData.DataDir.test_tags/0).
    @describetag :zone_map
    setup do
      Application.delete_env(:bezgelor_data, :terrain_dir)
      :ok
    end

    # Where a real client stood and the zone the log gives for it (logs/dev.log, 2026-10-22:
    # stored with the character, reported by the client, or a teleport's WorldLocation2).
    test "points where a real client stood" do
      for {world, {x, z}, zone} <- [
            {51, {1473.65, -2189.92}, 1571},
            {51, {5176.74, -2305.92}, 1101},
            {51, {3722.56, -4630.96}, 23},
            {426, {4157.86, -5334.99}, 647},
            {22, {-5635.38, -866.85}, 484},
            {3460, {78.07, 430.63}, 5967},
            {3460, {1399.85, 238.02}, 5969}
          ],
          ZoneMap.available?(world) do
        assert ZoneMap.zone_at(world, {x, 0.0, z}) == {:ok, zone}, "world #{world} at #{x}, #{z}"
      end
    end
  end
end
