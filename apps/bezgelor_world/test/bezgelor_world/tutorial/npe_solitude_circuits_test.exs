defmodule BezgelorWorld.Tutorial.NpeSolitudeCircuitsTest do
  @moduledoc """
  The circuits of Servicing Circuitry in the Solitude of Secrets (owner reports, build
  55944e6836: "walking through the circuit geometry", "standing in geometry vs. on it", "a
  circuit to my chest", at (572.3, -425.4, 248.1) and (540.2, -425.9, 255.2), both on the
  terrain).

  The circuit floor is map props (PRP_Floor_Circuit_Corner_000, LongWalkway_000/001). The
  capture has nine "Circuit" units (73737, 73738, 73739, 75128), each standing exactly on one,
  drawn with PRP_Floor_Circuit_LongWalkway_000 and lit by their animation priorities, but binds
  none of them to its prop, so the client drew a second, loose walkway piece at each that the
  player walked through. The capture binds the three Circuit Switches to their props by the
  prop's own id (0x6d1cb6, 0x6d1ca9, 0x6cf4ff); `BezgelorWorld.PropBindings` now binds the
  circuits the same way (`prop_bindings.json`, `tools/research/npe/prop_bindings.py`). The
  creates are the bytes `CreatureView` sends, checked by the client's parser.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorProtocol.{ClientOracle, CreatureView}
  alias BezgelorProtocol.Packets.World.ServerEntityCreate
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Scripts.TutorialMap

  @solitude {555.0, -426.0, 255.0}

  # {Creature2, captured position, the map prop it stands on}: prop_bindings.json.
  @circuits [
    {73_737, {571.0, -426.0, 241.3}, 0x6D1CB4},
    {73_737, {556.5, -426.0, 268.8}, 0x6D1CAC},
    {73_738, {532.1, -426.0, 256.1}, 0x6D1CA2},
    {73_738, {522.4, -426.0, 256.7}, 0x6D1CAA},
    {73_739, {507.6, -426.0, 280.1}, 0x6D1C9C},
    {73_739, {506.5, -426.0, 264.7}, 0x6D1C9E},
    {75_128, {571.7, -426.0, 251.1}, 0x6D1CB1},
    {75_128, {572.4, -426.0, 260.8}, 0x6D1CAE},
    {75_128, {546.8, -426.0, 269.5}, 0x6D1CA8}
  ]
  # The captured bindings of the switches, unchanged.
  @switches [
    {73_498, {577.8, -426.0, 234.0}, 0x6D1CB6},
    {74_745, {539.5, -426.0, 262.7}, 0x6D1CA9}
  ]

  setup do
    id = 64_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)

    for q <- [10_513, 10_527, 10_529, 10_518, 10_525, 10_540],
        do: MemoryStore.save_quest(id, %{id: q, state: 3, flags: 0, objectives: [], reset: nil})

    MemoryStore.save_quest(id, %{
      id: 10_519,
      state: 1,
      flags: 0,
      objectives: [0, 0, 0],
      reset: nil
    })

    zone =
      start_zone(
        world_id: 3460,
        instance_id: 740_000 + System.unique_integer([:positive]),
        scripts: [{:map, :all, TutorialMap, nil}]
      )

    {:ok, id: id, zone: zone}
  end

  defp create(creature) do
    [{:server_entity_create, data} | _] = CreatureView.packets_for(creature)

    if ClientOracle.available?(),
      do: assert(ClientOracle.accepts?(:server_entity_create, data) == :ok)

    ServerEntityCreate.from_creature(creature)
  end

  test "each circuit of the Solitude of Secrets is drawn in place of the circuit floor prop it stands on",
       %{id: id, zone: zone} do
    _guid = enter(zone, connection(), id: id, position: @solitude)

    for {creature_id, at, prop} <- @circuits ++ @switches do
      assert [unit] = creatures_of(zone, creature_id, at, 0.5),
             "no #{creature_id} at #{inspect(at)}"

      assert create(unit).active_prop_id == prop,
             "#{creature_id} at #{inspect(at)} is not bound to #{prop}"
    end

    # The tenth captured circuit (73738 at 539.6, -425.9, 264.4) stands on no prop: unbound, as captured.
    [loose] = creatures_of(zone, 73_738, {539.6, -425.9, 264.4}, 0.5)
    assert create(loose).active_prop_id == 0
  end
end
