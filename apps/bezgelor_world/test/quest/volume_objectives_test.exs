defmodule BezgelorWorld.Quest.VolumeObjectivesTest do
  @moduledoc """
  ActivateEntity objectives whose `data` names no unit (a trigger volume, bez-33ji): without a marker of
  their own they are placed by their QuestDirection and done there, like the data-less ones. "Leave the
  Recombination Chamber" (Blinding Light 6882, objective 12845, `data` 3989). The audit of the whole
  family is docs/design/quest-objective-coverage.md (`tools/research/type5_objectives.py`).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.DayOne.Knowledge
  alias BezgelorWorld.Quest.{Info, ObjectiveRules, QuestLog}
  alias BezgelorWorld.Zone.PlayerQuests

  # WorldLocation2 25605, QuestDirection 133's first entry (world 22, the Bio-Mech AH47 Complex).
  @chamber_exit {-3019.496094, -1079.247314, -2440.600098}

  defp objective(quest_id, objective_id) do
    {:ok, info} = Info.get(quest_id)
    Enum.find(info.objectives, &(&1.id == objective_id))
  end

  defp quest_info(objectives),
    do: %{
      character: %{id: nil, level: 11},
      guid: 1,
      quests: QuestLog.new([%{id: 6882, state: 1, flags: 0, objectives: objectives, reset: nil}])
    }

  defp updates(out) do
    for {:player, :server_quest_objective_update, data} <- out do
      {:ok, quest_id, r} = PacketReader.read_bits(PacketReader.new(data), 15)
      {:ok, index, _} = PacketReader.read_uint32(r)
      {quest_id, index}
    end
  end

  test "12845 is placed at QuestDirection 133's first entry and done there" do
    o = objective(6882, 12_845)
    assert o.data == 3989 and o.target_group == 0
    assert ObjectiveRules.volume_data?(o)
    assert o.locations == [25_605] and o.volume_area
    assert ObjectiveRules.location_objective?(o)
    assert {:location, [_ | _]} = Knowledge.plan(o)
  end

  test "leaving the chamber completes it once the chamber was activated (sequential)" do
    {info, out} = PlayerQuests.moved(quest_info([1, 1, 1, 0]), 22, @chamber_exit)
    assert {6882, 3} in updates(out)
    assert [%{state: 2}] = QuestLog.active(info.quests)

    {_info, out} = PlayerQuests.moved(quest_info([1, 1, 0, 0]), 22, @chamber_exit)
    refute {6882, 3} in updates(out)
  end

  test "a `data` that names units, or a row with its own marker, is not read as a place" do
    # "Escape the Diluvian Depths" (6641): `data` 3834 is a TargetGroup of units
    refute ObjectiveRules.volume_data?(objective(6641, 11_557))

    # the New Player Experience's mine step (10524): its marker stays the mine's, the instance credits it
    o = objective(10_524, 21_315)
    assert ObjectiveRules.volume_data?(o)
    refute Map.get(o, :volume_area, false)
    refute ObjectiveRules.location_objective?(o)
  end

  test "of the 23 ActivateEntity rows with such a `data`, 12845 is the one placed by direction" do
    rows =
      for row <- Store.list(:quest_objectives),
          Map.get(row, :type) == 5,
          o = %{
            type: 5,
            data: Map.get(row, :data, 0),
            target_group: Map.get(row, :targetGroupIdRewardPane, 0)
          },
          ObjectiveRules.volume_data?(o),
          do: row.id

    assert length(rows) == 23, inspect(Enum.sort(rows))

    placed =
      for q <- Store.list(:quests),
          {:ok, info} <- [Info.get(Map.get(q, :id) || Map.get(q, :ID))],
          o <- info.objectives,
          Map.get(o, :volume_area, false),
          do: o.id

    assert placed == [12_845]
  end
end
