defmodule BezgelorWorld.DayOne.ScanTargetsTest do
  @moduledoc """
  The day-one bot's Scientist scans (path missions 777 to 1331, drill round 20261105T171827-f28fd9d7,
  exile-medic-scientist@25-30). Seven of the eight stuck missions had a name-guessed target list
  (`path_mission_targets.json`, "guess (name holds 'X')") whose creatures never gave credit. The bot
  re-scanned the first of them three or four times and gave up, though the list named other
  creatures (Lopp 1103: 10 candidates, 4 tries). It also fought its own Scientist Scanbot (creature 12664)
  for ten seconds at a time on each scan, which used up the mission's time (777, 780).
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Bot

  describe "scan_candidates/3" do
    test "a creature that gave no credit three times is no longer a candidate" do
      misses = %{24_935 => 3, 25_403 => 1}
      assert Bot.scan_candidates([24_935, 25_403, 24_353], misses, 3) == [25_403, 24_353]
    end

    test "with no misses every derived creature is a candidate, in order" do
      assert Bot.scan_candidates([19_892, 19_893, 61_862], %{}, 3) == [19_892, 19_893, 61_862]
    end

    test "an empty list stays empty" do
      assert Bot.scan_candidates([], %{}, 3) == []
    end
  end

  describe "clearable_site_unit?/1" do
    test "the scanbot is the player's tool, not a unit to clear" do
      refute Bot.clearable_site_unit?(12_664)
    end

    test "any other creature at a scan site may be cleared" do
      assert Bot.clearable_site_unit?(19_889)
      assert Bot.clearable_site_unit?(61_862)
    end
  end
end
