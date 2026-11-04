defmodule BezgelorWorld.SweepClientTimingTest do
  @moduledoc """
  The coverage sweep and the day-one bot act like a client where their timing was wrong:

    * an activation waits the unit's activate spell's own cast time (Creature2
      `activateSpellCastTime` is usually 0), so the next teleport doesn't cancel it;
    * a used unit counts again after its respawn period, so a count is reached by
      waiting for respawns instead of running out of units;
    * a quest whose object enters a Combat Training Room is covered by that room's
      session test, not failed by the sweep.

  The pure lookups are from the client tables/data (`DayOne.Knowledge`).
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Knowledge
  alias BezgelorWorld.Quest.Info

  describe "activate cast time" do
    test "a creature whose own activateSpellCastTime is 0 gets its activate spell's time" do
      # 16663 (a Loftite Thumper of "Set Loftite Thumpers ...", 4523) and 26919 (a crime
      # scene unit of 6037) both carry 0 in Creature2 and 2000-3000 ms in their spell.
      assert Knowledge.activate_cast_time(16_663) > 0
      assert Knowledge.activate_cast_time(26_919) > 0
    end

    test "a creature with no activate spell has no cast to wait for" do
      # A plain quest giver (Pappy Grizzleston) is interacted with, never cast on.
      assert Knowledge.activate_cast_time(16_636) == 0
    end
  end

  describe "unit reuse window" do
    test "a used unit's record lasts its spawn's respawn period" do
      # 33159 (a Burgaska Nest, quest 7003) respawns in world 51 after a minute.
      assert Knowledge.unit_reuse_window(51, 33_159) == 60_000
      # 26,919 is the homeworld world's 300 s placeholder (a spawn with no scripted timer).
      assert Knowledge.unit_reuse_window(22, 26_919) > 0
    end

    test "a creature with no spawn here has no window to wait for" do
      assert Knowledge.unit_reuse_window(51, 26_919) == 0
    end
  end

  describe "quests covered elsewhere" do
    test "the Support Training quests enter a Combat Training Room and are covered by its session test" do
      for quest <- [10_037, 10_069, 10_070, 10_071] do
        assert reason = Knowledge.covered_elsewhere(quest)
        assert reason =~ "training_room_session_test"
      end
    end

    test "an ordinary quest is not covered elsewhere" do
      assert Knowledge.covered_elsewhere(4523) == nil
      assert Knowledge.covered_elsewhere(3651) == nil
    end

    test "the reason names the room from the objective's data, never an id table" do
      {:ok, info} = Info.get(10_037)
      zone = Enum.find_value(info.objectives, &match?({:training_room, _}, Knowledge.plan(&1)) && Knowledge.plan(&1))
      assert {:training_room, room} = zone
      assert Knowledge.covered_elsewhere(10_037) =~ "Combat Training Room #{room}"
    end
  end

  describe "place in zone" do
    test "every zone of the sweep's EnterZone quests has a place or is reportable" do
      # 8991/6426 (EnterZone 1582) have no marker, exit or spawn in the worlds their client
      # reports. Without a target group the bot clicks the entrance portal of the instanced map
      # whose zone lies inside the objective's zone ({:activate, portals}); a zone with no such
      # portal keeps the walk-in plan ({:zone, id}). Either way the sweep reports, not fails.
      for quest <- [8991, 6426] do
        {:ok, info} = Info.get(quest)
        for o <- info.objectives, o.type == 17 do
          assert match?({:activate, [_ | _]}, Knowledge.plan(o)) or Knowledge.plan(o) == {:zone, o.data}
        end
      end
    end
  end
end
