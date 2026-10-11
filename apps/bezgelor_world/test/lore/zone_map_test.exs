defmodule BezgelorWorld.Lore.ZoneMapTest do
  @moduledoc "The zone map: walking reveals hex groups, ServerZoneMap carries the revealed hexes."
  use ExUnit.Case, async: true

  alias BezgelorData.Lore
  alias BezgelorWorld.Lore.ZoneMap

  # The Northern Wilds map zone; the Granok drop pod crash site and the Deployment Orders journal are in it
  @nw 1
  @pod {4110.7099609375, -660.8599853515625, -5145.47998046875}
  @orders {4064.9, -676.5085, -5239.008}

  test "the Northern Wilds is the map zone of its world and of its zone" do
    assert ZoneMap.map_zone_for(35, 426) == @nw
    # an unknown zone falls back to the world's map (NexusForever OnZoneUpdate)
    assert ZoneMap.map_zone_for(0, 426) == @nw
    assert ZoneMap.map_zone_for(nil, 0) == nil
  end

  test "standing somewhere reveals the groups with a hex within one of yours" do
    {state, fresh} = ZoneMap.explore(%{}, @nw, @pod)
    assert fresh != []
    assert MapSet.new(fresh) == Map.fetch!(state, @nw)

    # walking on the same spot reveals nothing new
    assert {^state, []} = ZoneMap.explore(state, @nw, @pod)
  end

  test "somewhere with no hex group nearby reveals nothing" do
    assert {%{}, []} = ZoneMap.explore(%{}, @nw, {0.0, 0.0, 0.0})
  end

  test "the percent follows the revealed hexes (NexusForever: floor)" do
    assert ZoneMap.percent(%{}, @nw) == 0
    {state, _} = ZoneMap.reveal_all(%{}, @nw)
    assert ZoneMap.percent(state, @nw) == 100
    assert ZoneMap.complete?(state, @nw)
    refute ZoneMap.complete?(%{}, @nw)

    {partial, _} = ZoneMap.explore(%{}, @nw, @orders)
    assert ZoneMap.percent(partial, @nw) in 0..99
  end

  test "revealing everything twice reveals nothing the second time" do
    {state, fresh} = ZoneMap.reveal_all(%{}, @nw)
    assert length(fresh) == map_size(Lore.hex_groups(@nw))
    assert {^state, []} = ZoneMap.reveal_all(state, @nw)
  end

  test "hide forgets one map or every map" do
    {state, _} = ZoneMap.reveal_all(%{}, @nw)
    assert {%{}, [@nw]} = ZoneMap.hide(state, @nw)
    assert {^state, []} = ZoneMap.hide(state, 99)
    assert {%{}, [@nw]} = ZoneMap.hide(state, :all)
  end

  describe "the bitmap" do
    test "one bit per hex of the grid, least significant bit first" do
      zone = Lore.map_zone(@nw)
      width = zone.hexLimX - zone.hexMinX + 1
      height = zone.hexLimY - zone.hexMinY + 1

      {state, _} = ZoneMap.reveal_all(%{}, @nw)
      %{bits: bits, zone_map_id: @nw} = ZoneMap.packet(state, @nw)

      assert byte_size(bits) == div(width * height + 7, 8)

      # every hex of every group is set, and nothing else
      set =
        for {byte, i} <- Enum.with_index(:binary.bin_to_list(bits)),
            bit <- 0..7,
            Bitwise.band(byte, Bitwise.bsl(1, bit)) != 0,
            do: i * 8 + bit

      expected =
        for {_group, hexes} <- Lore.hex_groups(@nw), {x, y} <- hexes, do: (y - zone.hexMinY) * width + (x - zone.hexMinX)

      assert Enum.sort(set) == expected |> Enum.uniq() |> Enum.sort()
    end

    test "nothing revealed is all zeros" do
      %{bits: bits} = ZoneMap.packet(%{@nw => MapSet.new()}, @nw)
      assert bits == :binary.copy(<<0>>, byte_size(bits))
    end

    test "no packet for an unknown zone map" do
      assert ZoneMap.packet(%{}, 999_999) == nil
    end

    test "login sends every revealed map" do
      {state, _} = ZoneMap.reveal_all(%{}, @nw)
      assert [%{zone_map_id: @nw}] = ZoneMap.packets(state)
    end
  end

  test "storage round trips" do
    {state, _} = ZoneMap.explore(%{}, @nw, @pod)
    assert ZoneMap.new(ZoneMap.to_groups(state)) == state
  end
end
