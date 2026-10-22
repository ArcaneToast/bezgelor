defmodule BezgelorProtocol.ClientOracle.ICCommPacketsTest do
  @moduledoc """
  The ICComm server messages (docs/research/2026-10-22-addon-channel.md) as the client parses
  them: a join, a refused join, a send result, and directed messages from empty to the longest
  the 15-bit length carries, with multi-byte text.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World.ICComm

  alias BezgelorProtocol.Packets.World.ICComm.{
    ServerChannelJoin,
    ServerChannelJoinResult,
    ServerDirectedMessage,
    ServerMessageResult
  }

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(opcode, module, packet) do
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(opcode, payload)
    assert {:error, _} = ClientOracle.accepts?(opcode, cut(payload))
  end

  test "ServerICCommChannelJoin" do
    check(:server_ic_comm_channel_join, ServerChannelJoin, %ServerChannelJoin{
      type: ICComm.channel_type(:global),
      channel_id: 0x4246_4B00_0000_0001,
      name: "BezgelorFieldKit"
    })
  end

  test "ServerICCommChannelJoinResult" do
    check(:server_ic_comm_channel_join_result, ServerChannelJoinResult, %ServerChannelJoinResult{
      type: ICComm.channel_type(:global),
      result: ICComm.join_result(:bad_name),
      name: "SomeOtherAddon"
    })
  end

  test "ServerICCommMessageResult" do
    payload =
      ClientOracle.encode(ServerMessageResult, %ServerMessageResult{
        channel_id: 0x4246_4B00_0000_0001,
        message_id: 7,
        result: ICComm.message_result(:sent)
      })

    assert :ok = ClientOracle.accepts?(:server_ic_comm_message_result, payload)
  end

  test "ServerICCommDirectedMessage, short, multi-byte and longest" do
    for message <- [
          "",
          ~s({"v":1,"re":1,"ok":true,"data":{}}),
          ~s({"v":1,"push":"bug.status","data":{"text":"Größe – fixed"}}),
          String.duplicate("z", ServerDirectedMessage.max_bytes())
        ] do
      check(:server_ic_comm_directed_message, ServerDirectedMessage, %ServerDirectedMessage{
        channel_id: 0x4246_4B00_0000_0001,
        message: message,
        sender: "Bezgelor"
      })
    end
  end
end
