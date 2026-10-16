defmodule BezgelorWorld.Quest.FieldAssignmentTest do
  @moduledoc """
  The Field Assignment Terminals of Thayd (Creature2 44699, Exile) and Illium (44700,
  Dominion) are job-posting boards: quest givers whose postings send a player to Farside
  (level 26: "Report to Walker's Landing" 8730, "Report to Virtue's Landing" 8731) and to
  the Crimson Badlands (level 49: "The Crimson Dreg Threat" 9295 Exile, 9294 Dominion).
  See docs/research/2026-10-14-field-assignment-terminal.md.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Quest.{QuestLog, Relations}

  @exile_terminal 44_699
  @dominion_terminal 44_700
  @exile 167
  @dominion 166

  defp ctx(level, faction, terminal) do
    %{
      visible_creatures: MapSet.new([terminal]),
      level: level,
      race: 1,
      class: 1,
      faction: faction,
      meets_prerequisite: fn _ -> true end,
      item: nil,
      now: ~U[2026-10-14 12:00:00Z]
    }
  end

  test "each terminal gives its faction's two postings" do
    assert Enum.sort(
             for(q <- [8730, 9295, 8731, 9294], @exile_terminal in Relations.givers(q), do: q)
           ) == [8730, 9295]

    assert Enum.sort(
             for(q <- [8730, 9295, 8731, 9294], @dominion_terminal in Relations.givers(q), do: q)
           ) == [8731, 9294]
  end

  test "an Exile at the Thayd terminal is offered Walker's Landing from level 26 and the Crimson Badlands from 49" do
    assert {:error, :prerequisites} =
             QuestLog.accept(QuestLog.new(), 8730, ctx(25, @exile, @exile_terminal))

    assert {:ok, _log, _events} =
             QuestLog.accept(QuestLog.new(), 8730, ctx(26, @exile, @exile_terminal))

    assert {:error, :prerequisites} =
             QuestLog.accept(QuestLog.new(), 9295, ctx(48, @exile, @exile_terminal))

    assert {:ok, _log, _events} =
             QuestLog.accept(QuestLog.new(), 9295, ctx(49, @exile, @exile_terminal))
  end

  test "a Dominion player at the Illium terminal is offered Virtue's Landing and the Crimson Dreg Threat" do
    assert {:ok, _, _} =
             QuestLog.accept(QuestLog.new(), 8731, ctx(26, @dominion, @dominion_terminal))

    assert {:ok, _, _} =
             QuestLog.accept(QuestLog.new(), 9294, ctx(49, @dominion, @dominion_terminal))

    assert {:error, :prerequisites} =
             QuestLog.accept(QuestLog.new(), 9294, ctx(48, @dominion, @dominion_terminal))
  end

  test "a posting is not taken without the terminal in view, nor across factions" do
    no_terminal = %{ctx(30, @exile, @exile_terminal) | visible_creatures: MapSet.new()}
    assert {:error, :no_quest_giver} = QuestLog.accept(QuestLog.new(), 8730, no_terminal)

    assert {:error, :prerequisites} =
             QuestLog.accept(QuestLog.new(), 8731, ctx(30, @exile, @dominion_terminal))
  end
end
