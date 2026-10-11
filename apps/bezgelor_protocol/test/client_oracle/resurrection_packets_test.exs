defmodule BezgelorProtocol.ClientOracle.ResurrectionPacketsTest do
  @moduledoc "Player death and resurrection packets, checked against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.{ClientOracle, PacketReader, PacketWriter}

  alias BezgelorProtocol.Packets.World.{
    ClientResurrectAccept,
    ServerEntityCreate,
    ServerResurrectionShow,
    ServerResurrectionState
  }

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  test "ServerResurrectionShow with Wake Here options" do
    payload =
      ClientOracle.encode(ServerResurrectionShow, %ServerResurrectionShow{
        ghost_id: 0x6000_0001,
        rez_cost: 0,
        dead: true,
        show_rez_flags: 0x41
      })

    assert :ok = ClientOracle.accepts?(:server_resurrection_show, payload)
    assert {:error, _} = ClientOracle.accepts?(:server_resurrection_show, cut(payload))
  end

  # NexusForever writes RezType with the 64-bit default; the client reads 8 bits.
  test "ServerResurrectionState is 9 bits" do
    payload =
      ClientOracle.encode(ServerResurrectionState, %ServerResurrectionState{rez_type: 0x04})

    assert byte_size(payload) == 2
    assert {:ok, %{consumed_bits: 9}} = ClientOracle.unpack(:server_resurrection_state, payload)
    assert :ok = ClientOracle.accepts?(:server_resurrection_state, payload)
  end

  test "a dead player's ghost (ServerEntityCreate, entity type 23)" do
    player = %ServerEntityCreate{
      guid: 0x2000_0001,
      entity_type: 20,
      character_id: 1,
      name: "Tester",
      race: 1,
      class: 1,
      bones: [0.1, -0.2, 0.0],
      stats: [{0, 0, 500}, {10, 0, 3}, {15, 0, 1}],
      properties: [{7, 500.0, 500.0}],
      visible_items: [{24, 5, 0, 0}, {25, 135, 0, 0}],
      faction1: 167,
      faction2: 167,
      position: {61.8, -848.5, -500.3},
      rotation: {-2.75, 0.0, 0.0}
    }

    ghost = ServerEntityCreate.ghost(player, 0x6000_0002, {62.0, -848.5, -500.0}, {-2.75, 0.0, 0.0})
    assert ghost.entity_type == 23
    assert {10, 0, 3} in ghost.stats
    payload = ClientOracle.encode(ServerEntityCreate, ghost)

    assert :ok = ClientOracle.accepts?(:server_entity_create, payload)
    assert {:error, _} = ClientOracle.accepts?(:server_entity_create, cut(payload))
  end

  test "ClientResurrectAccept reads NexusForever's layout" do
    bytes =
      PacketWriter.new()
      |> PacketWriter.write_uint32(0x2000_0001)
      |> PacketWriter.write_bits(1, 32)
      |> PacketWriter.to_binary()

    assert {:ok, %ClientResurrectAccept{unit_id: 0x2000_0001, rez_type: 1}, _} =
             ClientResurrectAccept.read(PacketReader.new(bytes))
  end
end
