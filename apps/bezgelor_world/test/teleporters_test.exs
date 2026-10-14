defmodule BezgelorWorld.TeleportersTest do
  @moduledoc """
  The Eldan Teleporter pairs (`priv/data/eldan_teleporters.json`, `tools/teleporters/generate.py`) and
  the rule that carries a player through one (`BezgelorWorld.Teleporters.step/3`). Issue #383.
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.Teleporters

  defp all, do: Teleporters.all() |> Map.values() |> List.flatten()

  # Exo-Lab 79 ("Terminite Mound containing Exo-Lab 79"): the door in the hillside and the pad inside.
  @lab_79_door {-5040.0, -1006.0, -2044.0}
  @lab_79_pad {-5026.0, -1197.0, -1998.0}

  describe "the data" do
    test "every teleporter has a reverse that leads back to where it starts" do
      by_id = Map.new(all(), &{&1.id, &1})
      refute by_id == %{}

      for t <- all() do
        back = by_id[t.reverse]
        assert back, "#{t.id} has no reverse #{t.reverse}"
        assert back.reverse == t.id
        assert back.position == destination_position(t)
        assert destination_position(back) == t.position
        assert back.world_id == t.to.world_id
        assert t.provenance in ["derived", "guess"]
      end
    end

    test "both ends of every pair are worlds of the client's World table and valid positions" do
      for t <- all() do
        assert BezgelorProtocol.Teleport.valid_world?(t.world_id), t.id
        assert BezgelorProtocol.Teleport.valid_world?(t.to.world_id), t.id
        assert BezgelorProtocol.Teleport.valid_position?(t.position), t.id
        assert BezgelorProtocol.Teleport.valid_position?(destination_position(t)), t.id
      end
    end

    test "the Exo-Lab doors of the five blocked quests are in it (5693, 5714, 5758; 8804's Arboretum)" do
      world_22 = Teleporters.for_world(22)

      assert door = Enum.find(world_22, &(&1.name =~ "Exo-Lab 79" and &1.name =~ "in"))
      assert door.rule == "quest_direction" and door.provenance == "derived"
      assert 5693 in door.quests and 5694 in door.quests
      assert close?(door.position, @lab_79_door, 2.0)
      assert close?(destination_position(door), @lab_79_pad, 2.0)
      assert door.to.world_zone == 1293
      refute Map.has_key?(door.to, :zone_id)

      assert lab_78 = Enum.find(world_22, &(&1.name =~ "Exo-Lab 78" and &1.name =~ "in"))
      assert 5758 in lab_78.quests

      assert [_ | _] = for(t <- Teleporters.for_world(990), 8804 in t.quests, do: t)
    end

    test "a quest names its doors" do
      assert [%{name: "Exo-Lab 79 - Entrance: in"} | _] =
               Teleporters.for_quest(5693) |> Enum.filter(&(&1.name =~ "in"))

      assert Teleporters.for_quest(1) == []
    end
  end

  describe "step/3" do
    setup do
      {:ok,
       pads: Teleporters.for_world(22),
       door: Enum.find(Teleporters.for_world(22), &(&1.id == "wl18545-wl20522:in"))}
    end

    test "a player first seen standing on a pad is not carried (arrival, login)", %{
      pads: pads,
      door: door
    } do
      assert {nil, state} = Teleporters.step(pads, door.position, nil)
      assert MapSet.member?(state, door.id)
      # still there: nothing happens
      assert {nil, ^state} = Teleporters.step(pads, offset(door.position, 1.0), state)
    end

    test "stepping into the sphere from outside fires; the pad is then disarmed", %{
      pads: pads,
      door: door
    } do
      {nil, state} = Teleporters.step(pads, offset(door.position, 30.0), nil)
      assert {nil, state} = Teleporters.step(pads, offset(door.position, 10.0), state)
      assert {fired, state} = Teleporters.step(pads, offset(door.position, 2.0), state)
      assert fired.id == door.id
      assert MapSet.member?(state, door.id)
      # a second update in the sphere does not fire again
      assert {nil, _} = Teleporters.step(pads, offset(door.position, 1.0), state)
    end

    test "leaving the sphere by the margin arms the pad again; hovering at its rim does not", %{
      pads: pads,
      door: door
    } do
      {nil, state} = Teleporters.step(pads, door.position, nil)
      r = Teleporters.radius()
      margin = Teleporters.rearm_margin()

      # just outside the sphere, inside the margin: still disarmed, so stepping in again does not fire
      {nil, state} = Teleporters.step(pads, offset(door.position, r + margin / 2), state)
      assert {nil, state} = Teleporters.step(pads, offset(door.position, r - 0.5), state)

      # beyond the margin: armed
      {nil, state} = Teleporters.step(pads, offset(door.position, r + margin + 3.0), state)
      refute MapSet.member?(state, door.id)
      assert {%{id: id}, _} = Teleporters.step(pads, offset(door.position, 1.0), state)
      assert id == door.id
    end

    test "the pad inside sends the player out again, once it has walked off the arrival spot", %{
      pads: pads
    } do
      pad_in = Enum.find(pads, &(&1.id == "wl18545-wl20522:out"))
      # arrives on the pad: disarmed
      {nil, state} = Teleporters.step(pads, pad_in.position, nil)
      {nil, state} = Teleporters.step(pads, offset(pad_in.position, 20.0), state)

      assert {%{id: "wl18545-wl20522:out", to: to}, _} =
               Teleporters.step(pads, offset(pad_in.position, 1.0), state)

      assert close?(to.position, @lab_79_door, 2.0)
    end

    test "above or below a pad is not on it (the labs lie under the hillside)", %{
      pads: pads,
      door: door
    } do
      {nil, state} = Teleporters.step(pads, offset(door.position, 60.0), nil)
      {x, y, z} = door.position
      assert {nil, _} = Teleporters.step(pads, {x, y - 190.0, z}, state)
    end
  end

  test "the feature can be turned off" do
    Application.put_env(:bezgelor_world, :teleporters, false)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :teleporters) end)
    assert Teleporters.for_world(22) == []
  end

  defp destination_position(%{to: %{position: p}}), do: p
  defp offset({x, y, z}, d), do: {x + d, y, z}

  defp close?({x1, y1, z1}, {x2, y2, z2}, d),
    do: :math.sqrt(:math.pow(x1 - x2, 2) + :math.pow(y1 - y2, 2) + :math.pow(z1 - z2, 2)) <= d
end
