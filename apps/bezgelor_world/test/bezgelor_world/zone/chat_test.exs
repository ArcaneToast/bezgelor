defmodule BezgelorWorld.Zone.ChatTest do
  @moduledoc "Local (Say/Yell/Emote) and Zone chat delivered by the zone instance."
  use BezgelorDb.DataCase
  @moduletag no_client_data: :database

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorProtocol.ClientOracle
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  setup do
    world_id = 950_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    on_exit(fn -> InstanceSupervisor.stop_instance(world_id, 1) end)
    {:ok, zone: {world_id, 1}}
  end

  defp connection(tag) do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, data}} -> send(test, {tag, opcode, data})
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  defp enter(zone, id, position) do
    conn = connection(id)
    entity = %Entity{guid: EntityId.player(id), type: :player, name: "P#{id}", level: 3, position: position, rotation: {0.0, 0.0, 0.0}, health: 100, max_health: 100}
    character = %{id: id, name: "P#{id}", race: 1, sex: 0, class: 1, level: 3, faction_id: 167}
    :ok = Instance.enter(zone, entity, character, conn)
    EntityId.player(id)
  end

  defp chats(tag) do
    receive do
      {^tag, :server_chat, data} -> [data | chats(tag)]
      {^tag, _other, _data} -> chats(tag)
    after
      300 -> []
    end
  end

  test "Say reaches players within 155 units, not the speaker or players far away", %{zone: zone} do
    speaker = enter(zone, 301, {0.0, 0.0, 0.0})
    _near = enter(zone, 302, {100.0, 0.0, 0.0})
    _far = enter(zone, 303, {400.0, 0.0, 0.0})
    Process.sleep(200)
    for tag <- [301, 302, 303], do: chats(tag)

    Instance.chat(zone, speaker, 4, "P301", "hello")
    assert [line] = chats(302)
    if ClientOracle.available?(), do: assert(:ok = ClientOracle.accepts?(:server_chat, line))
    assert chats(301) == []
    assert chats(303) == []

    # The Zone channel reaches everyone else in the zone.
    Instance.chat(zone, speaker, 9, "P301", "zone-wide")
    assert [_] = chats(302)
    assert [_] = chats(303)
  end
end
