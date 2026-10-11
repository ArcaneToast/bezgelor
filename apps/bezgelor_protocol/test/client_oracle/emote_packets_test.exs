defmodule BezgelorProtocol.ClientOracle.EmotePacketsTest do
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.{ClientOracle, PacketWriter}
  alias BezgelorProtocol.Handler.EmoteHandler
  alias BezgelorProtocol.Packets.World.ServerEmote

  test "ServerEmote" do
    payload =
      ClientOracle.encode(ServerEmote, %ServerEmote{emotes_id: 12, seed: 5, source_unit_id: 0x2000_0001})

    assert :ok = ClientOracle.accepts?(:server_emote, payload)
    assert {:error, _} = ClientOracle.accepts?(:server_emote, binary_part(payload, 0, byte_size(payload) - 1))
  end

  test "ClientEmote reads NexusForever's layout" do
    bytes =
      PacketWriter.new()
      |> PacketWriter.write_bits(12, 14)
      |> PacketWriter.write_uint32(5)
      |> PacketWriter.write_uint32(0x4000_0002)
      |> PacketWriter.write_bits(1, 1)
      |> PacketWriter.write_bits(0, 1)
      |> PacketWriter.to_binary()

    assert {:ok, %{emote_id: 12, seed: 5, target_unit_id: 0x4000_0002, targeted: true, silent: false}} =
             EmoteHandler.read(bytes)
  end
end
