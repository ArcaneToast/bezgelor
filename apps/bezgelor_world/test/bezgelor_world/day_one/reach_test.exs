defmodule BezgelorWorld.DayOne.ReachTest do
  @moduledoc """
  The vendor reach check of the bot's repair trip: the server's range (less a margin), in three dimensions.
  """
  use ExUnit.Case, async: true

  @moduletag :no_client_data

  alias BezgelorWorld.DayOne.Reach
  alias BezgelorWorld.Interaction

  test "a bot standing at the unit is in reach" do
    assert Reach.in_reach?({3636.0, -1019.0, -4605.0}, {3636.0, -1019.0, -4605.0})
  end

  test "a bot a few metres away is in reach, one 200 m away (a repair trip cut short by a death) is not" do
    refute Reach.in_reach?({3444.0, -1031.0, -4420.0}, {3636.0, -1019.0, -4605.0})
    assert Reach.in_reach?({3640.0, -1019.0, -4605.0}, {3636.0, -1019.0, -4605.0})
  end

  test "the limit is under the server's range, so a request is not sent at the very edge" do
    range = Interaction.range()
    refute Reach.in_reach?({range - 1.0, 0.0, 0.0}, {0.0, 0.0, 0.0})
    assert Reach.in_reach?({range - 4.0, 0.0, 0.0}, {0.0, 0.0, 0.0})
  end

  test "height counts" do
    refute Reach.in_reach?({0.0, 60.0, 0.0}, {0.0, 0.0, 0.0})
  end
end
