defmodule BezgelorWorld.Scripts.CampIcefuryBarrierTest do
  @moduledoc """
  Production reports 22, 36, 58, 59, 145, 308 (bez-ujtb): the Barrier Control Panel of Camp
  Icefury did nothing and the invisible fence door was never spawned, so the client kept its
  own closed prop in the camp's perimeter. The door is now spawned from the captured data,
  shut, and using the panel opens it (`BezgelorWorld.Scripts.CampIcefuryBarrier`).
  """
  use BezgelorWorld.ScriptCase, async: false
  @moduletag :no_client_data
  @needs_client_data not BezgelorData.DataDir.available?() && "needs the extracted client data"

  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Scripts.CampIcefuryBarrier

  @panel 12_653
  @door 16_799
  @panel_at {4488.759, -700.9755, -5182.195}
  @door_at {4488.422, -701.4929, -5188.58}
  @beside {4488.0, -701.0, -5180.0}

  setup do
    id = 70_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)

    zone =
      start_zone(
        world_id: 426,
        instance_id: 800_000 + System.unique_integer([:positive]),
        scripts: [{:map, :all, CampIcefuryBarrier, nil}]
      )

    {:ok, id: id, zone: zone}
  end

  defp open?(zone, door), do: Instance.get_creature(zone, door)[:door_open] == true

  @tag skip: @needs_client_data
  test "the fence door stands shut; using the panel opens it, and it closes again", %{
    id: id,
    zone: zone
  } do
    guid = enter(zone, connection(), id: id, position: @beside, health: 10_000)
    collect_packets(200)

    assert [%{entity: %{guid: panel}}] = creatures_of(zone, @panel, @panel_at, 1.0)
    assert [%{entity: %{guid: door}}] = creatures_of(zone, @door, @door_at, 1.0)
    refute open?(zone, door)

    Instance.activate_unit(zone, guid, panel)
    assert eventually(fn -> open?(zone, door) end, 5_000)

    # The timer of that one use closes it.
    trigger(zone, "CampIcefuryBarrier", :on_timer, [:close, 1])
    assert eventually(fn -> not open?(zone, door) end, 3_000)
  end

  @tag skip: @needs_client_data
  test "a timer of an earlier use does not close the door again", %{id: id, zone: zone} do
    guid = enter(zone, connection(), id: id, position: @beside, health: 10_000)
    collect_packets(200)

    assert [%{entity: %{guid: panel}}] = creatures_of(zone, @panel, @panel_at, 1.0)
    assert [%{entity: %{guid: door}}] = creatures_of(zone, @door, @door_at, 1.0)

    Instance.activate_unit(zone, guid, panel)
    assert eventually(fn -> open?(zone, door) end, 5_000)

    # (use 1 is the latest: a timer made for another use finds a newer one and does nothing)
    trigger(zone, "CampIcefuryBarrier", :on_timer, [:close, 0])
    Process.sleep(500)
    assert open?(zone, door)
  end

  test "the script is bound to Northern Wilds" do
    assert {CampIcefuryBarrier, nil} in BezgelorWorld.Script.Registry.lookup(:map, 426)
  end

  test "the designed value" do
    assert CampIcefuryBarrier.open_ms() == 600_000
  end
end
