defmodule BezgelorWorld.Zone.VisibilityGatesTest do
  @moduledoc """
  Report 52 (bez-95d): "There are 5 artemis zins in front of me" (Zala, the Levian Bay Exo-Lab, with
  "Unlocking Knowledge" 5861 ready to hand in and "The Elder Cube" 8826 not taken). Two copies of
  her belong there: 26072 until 8826, 50949 ("Post Q8826", visibility prerequisite 19189: 8826
  achieved, completed or its objective done) from then on. The other three were designed spawns of
  her Deradune and Ellevar copies (`tools/designed_spawns/generate.py`, `receiver_for`). A player
  sees only the copy their quest state shows (`BezgelorWorld.Zone.VisibilityGates`).
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorData.Names
  alias BezgelorWorld.Quest.{MemoryStore, QuestLog}
  alias BezgelorWorld.Zone.VisibilityGates

  @exo_lab {-2710.4, -1326.3, -5985.6}
  @artemis 26_072
  @artemis_after_the_cube 50_949
  @unlocking_knowledge 5861
  @the_elder_cube 8826

  test "a gate is applied when the quest log alone decides it" do
    assert VisibilityGates.gate(@artemis_after_the_cube) == 19_189
    assert VisibilityGates.gate(@artemis) == nil
    # M.A.C. 54658: prerequisite 6232 is a level condition, which the gate does not read.
    assert VisibilityGates.gate(54_658) == nil
    # The Dominion Soldiers in the Crimson Isle stasis fields: 19523, objective active (43) or
    # another prerequisite (11) of quest conditions.
    assert VisibilityGates.gate(47_687) == 19_523
  end

  test "Artemis Zin after The Elder Cube is shown once it is achieved, not before" do
    zala = log(@unlocking_knowledge, :achieved)
    refute VisibilityGates.shown?(19_189, zala)

    {:ok, accepted, _} = QuestLog.force_accept(zala, @the_elder_cube)
    refute VisibilityGates.shown?(19_189, accepted)

    {:ok, achieved, _} = QuestLog.achieve(accepted, @the_elder_cube)
    assert VisibilityGates.shown?(19_189, achieved)
  end

  describe "at the Exo-Lab" do
    setup do
      id = 72_500 + System.unique_integer([:positive])
      MemoryStore.reset(id)
      on_exit(fn -> MemoryStore.reset(id) end)
      # Zala's quest state at the report: 5861 ready to hand in, 8826 not taken.
      MemoryStore.save_quest(id, %{
        id: @unlocking_knowledge,
        state: 2,
        flags: 2,
        objectives: [],
        reset: nil
      })

      zone = start_zone(world_id: 1387, instance_id: 830_000 + System.unique_integer([:positive]))
      {:ok, id: id, zone: zone}
    end

    test "one Artemis Zin stands there for a player in Zala's quest state", %{id: id, zone: zone} do
      artemis = artemis_zins(zone)

      assert Enum.sort(Enum.map(artemis, & &1.entity.creature_id)) == [
               @artemis,
               @artemis_after_the_cube
             ]

      guid =
        enter(zone, connection(),
          id: id,
          position: @exo_lab,
          character: [level: 5, faction_id: 166]
        )

      hidden = Instance.hidden_units(zone, guid)

      assert [@artemis] =
               for(
                 c <- artemis,
                 not MapSet.member?(hidden, c.entity.guid),
                 do: c.entity.creature_id
               )
    end

    test "the copy after The Elder Cube takes over once it is achieved", %{id: id, zone: zone} do
      [after_the_cube] = creatures_of(zone, @artemis_after_the_cube, @exo_lab, 10.0)
      conn = connection()
      guid = enter(zone, conn, id: id, position: @exo_lab, character: [level: 5, faction_id: 166])
      assert MapSet.member?(Instance.hidden_units(zone, guid), after_the_cube.entity.guid)

      {:ok, _} = Instance.quest_command(zone, guid, {:add, @the_elder_cube})
      assert MapSet.member?(Instance.hidden_units(zone, guid), after_the_cube.entity.guid)

      {:ok, _} = Instance.quest_command(zone, guid, {:complete, @the_elder_cube})
      refute MapSet.member?(Instance.hidden_units(zone, guid), after_the_cube.entity.guid)
      unit = after_the_cube.entity.guid
      assert_receive {:connection_message, {:unhide_creature, ^unit}}, 1_000
    end
  end

  defp artemis_zins(zone) do
    zone
    |> Instance.creatures_in_range(@exo_lab, 10.0, true)
    |> Enum.filter(&(Names.name(:creature, &1.entity.creature_id) == "Artemis Zin"))
  end

  # (5861 has no objectives: it is achieved as it is taken.)
  defp log(quest_id, :achieved),
    do:
      QuestLog.new([
        %{id: quest_id, state: QuestLog.state(:achieved), flags: 2, objectives: [], reset: nil}
      ])
end
