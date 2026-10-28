defmodule BezgelorWorld.DayOne.QuestPickTest do
  @moduledoc """
  The next-quest order of the day-one bot: lowest level first for a whole run, the character's own level
  first and nearest first for a scenario start (a segment of a lane).
  """
  use ExUnit.Case, async: true

  @moduletag :no_client_data

  alias BezgelorWorld.DayOne.QuestPick

  # {quest id, quest level, distance to the giver}
  defp pick(quests, level, scenario?) do
    quests
    |> Enum.sort_by(fn {_id, ql, dist} -> QuestPick.sort_key(ql, dist, level, scenario?) end)
    |> hd()
    |> elem(0)
  end

  # The packed round of 2026-10-28: a level 12 character at its start place, a level 1 quest 970 m away
  # (another zone's starter), a level 15 quest next to it.
  @world [{:starter, 1, 972.0}, {:near, 15, 22.0}, {:near_low, 10, 400.0}]

  test "a whole run takes the lowest level first, wherever it is" do
    assert pick(@world, 12, false) == :starter
  end

  test "a scenario start takes the quest of its own level that is nearest, not the trivial starter quest" do
    assert pick(@world, 12, true) == :near
  end

  test "a scenario start orders its own level's quests by distance, not by level" do
    assert pick([{:far, 9, 600.0}, {:close, 12, 30.0}], 9, true) == :close
  end

  test "a scenario start still takes a trivial quest when nothing else is left" do
    assert pick([{:far_starter, 1, 3000.0}, {:starter, 2, 400.0}], 12, true) == :starter
  end

  test "the trivial gap: three levels below the character is trivial, two is not" do
    assert QuestPick.sort_key(9, 5.0, 12, true) > QuestPick.sort_key(10, 900.0, 12, true)
    assert QuestPick.sort_key(10, 900.0, 12, true) == {0, 900.0}
    assert QuestPick.trivial_gap() == 3
  end
end
