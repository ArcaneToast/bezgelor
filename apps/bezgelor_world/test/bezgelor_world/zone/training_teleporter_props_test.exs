defmodule BezgelorWorld.Zone.TrainingTeleporterPropsTest do
  @moduledoc """
  The Combat Training Room teleporters at the M.A.C.s (Support Training quests). Owner report:
  the lit teleporter is stacked on top of the teleporter that is there instead of replacing it.

  Each teleporter unit is drawn with PRP_Quest_Teleporter_000, the model of the map's own pad
  props. The captured ones (Deradune's Healing pads 71122, Algoroc's 71123/71124) stand exactly on
  such a prop and carry its id, so the client draws them in its place. Deradune's Tanking pads
  (71103) are designed spawns at the quest marker, 0.55 m and 0.38 m off the pad props 0x6b3ab0 and
  0x6b3ade; `BezgelorWorld.PropBindings` now binds them and moves them onto the prop
  (`prop_bindings.json`, `tools/research/npe/prop_bindings.py`). The creates are the bytes
  `CreatureView` sends, checked by the client's parser.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorProtocol.{ClientOracle, CreatureView}
  alias BezgelorProtocol.Packets.World.ServerEntityCreate

  defp create(creature) do
    [{:server_entity_create, data} | _] = CreatureView.packets_for(creature)

    if ClientOracle.available?(),
      do: assert(ClientOracle.accepts?(:server_entity_create, data) == :ok)

    ServerEntityCreate.from_creature(creature)
  end

  defp pad(zone, creature_id, at) do
    case creatures_of(zone, creature_id, at, 1.5) do
      [unit] -> unit
      other -> flunk("#{length(other)} units #{creature_id} near #{inspect(at)}")
    end
  end

  test "Deradune: the Tanking pads stand on the map's pad props, bound; the Healing pads as captured" do
    zone = start_zone(world_id: 22, instance_id: 750_000 + System.unique_integer([:positive]))

    for {creature_id, prop_at, prop} <- [
          {71_103, {-5629.381, -981.85, -869.554}, 0x6B3AB0},
          {71_103, {-2608.861, -781.137, -3475.112}, 0x6B3ADE},
          {71_122, {-5638.17, -981.85, -873.28}, 0x6B3AA3},
          {71_122, {-2604.98, -781.14, -3483.83}, 0x6B3AEB}
        ] do
      unit = pad(zone, creature_id, prop_at)
      {x, y, z} = unit.entity.position
      assert_in_delta x, elem(prop_at, 0), 0.05
      assert_in_delta y, elem(prop_at, 1), 0.05
      assert_in_delta z, elem(prop_at, 2), 0.05
      assert create(unit).active_prop_id == prop
    end
  end

  test "Algoroc (Tremor Ridge and the second M.A.C.): the captured pads are bound to their props" do
    zone = start_zone(world_id: 51, instance_id: 751_000 + System.unique_integer([:positive]))

    for {creature_id, at, prop} <- [
          {71_123, {3718.26, -1022.48, -4639.04}, 0x6B39C1},
          {71_124, {3727.8, -1022.49, -4638.76}, 0x6B39FE},
          {71_123, {982.74, -899.49, -3053.45}, 0x6B3A6C},
          {71_124, {986.01, -899.44, -3062.42}, 0x6B3A79}
        ] do
      assert create(pad(zone, creature_id, at)).active_prop_id == prop
    end
  end
end
