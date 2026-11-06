defmodule BezgelorWorld.DayOne.ZoneElsewhereTest do
  @moduledoc """
  "Travel to Fool's Hope" (8843, drill 20261106T025739-a6ba1af1, Exile warrior): EnterZone 1405
  (Southern Wilderrun) has no marker in world 51, where the bot stood at the spaceport. Southern Wilderrun
  is in world 22, where its markers (zones 1492 and 1403 inside it) give places. The bot looked only at
  its own world and walked to the objective's spaceport marker, where the server (rightly) ignored the
  zone report, so the objective was stuck after three tries.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.{Bot, Knowledge}

  @southern_wilderrun 1405

  test "a zone with no place in this world is looked for in the other worlds of the run" do
    places = %{22 => {{1.0, 2.0, 3.0}, 1492}}

    assert Bot.elsewhere_zone_place([51, 22], 51, &Map.get(places, &1)) ==
             {22, {1.0, 2.0, 3.0}, 1492}
  end

  test "the current world is not searched again, and no other world with a place gives nil" do
    assert Bot.elsewhere_zone_place([51, 22], 51, fn _ -> nil end) == nil
    assert Bot.elsewhere_zone_place([51], 51, fn _ -> {{0.0, 0.0, 0.0}, 1} end) == nil
  end

  test "the data: Southern Wilderrun has a place in world 22 and none in world 51" do
    assert {pos, zone} = Knowledge.place_in_zone(22, @southern_wilderrun, %{})
    assert is_tuple(pos) and is_integer(zone)
    assert Knowledge.place_in_zone(51, @southern_wilderrun, %{}) == nil
  end
end
