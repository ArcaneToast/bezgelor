defmodule BezgelorWorld.DayOne.ZoneWorldsTest do
  @moduledoc """
  "Travel to Fool's Hope" (8843, drill 20261106T043925-f3af803a): the drill started in Thayd (world 51), so its
  run's worlds were [51, 426] and the fix that looked in "the other worlds of the run" never looked in world 22.
  The worlds a zone is in come from the data: Southern Wilderrun (1405) has markers in zones 1403 and 1492
  inside it, both in world 22.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.{Bot, Knowledge}

  test "Southern Wilderrun is in world 22 and not in Thayd, from the data" do
    worlds = Knowledge.zone_worlds(1405)
    assert 22 in worlds
    refute 51 in worlds
  end

  test "the zone lookup finds world 22 for a run that never visited it" do
    worlds = Knowledge.zone_worlds(1405)

    assert {22, _pos, _zone} =
             Bot.elsewhere_zone_place(worlds, 51, &Knowledge.place_in_zone(&1, 1405, %{}))
  end

  test "a zone with no marker anywhere has no worlds" do
    assert Knowledge.zone_worlds(0) == []
  end
end
