defmodule BezgelorProtocol.ClientOracle.PvpPacketsTest do
  @moduledoc """
  The messages battlegrounds add or start sending, against the client's parser
  (accepted whole, rejected when cut short, values found in the struct the
  client unpacked): the LuaEvent that drives the mask tracker, the match state
  and result messages the matching family already defines (their own tests are
  in matching_packets_test.exs), and the entity faction a match team member is
  given.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle
  alias BezgelorProtocol.Packets.World, as: W

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(packet) do
    module = packet.__struct__
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(module.opcode(), payload), "#{inspect(module)} rejected"
    if byte_size(payload) > 0, do: assert({:error, _} = ClientOracle.accepts?(module.opcode(), cut(payload)))
    {:ok, %{struct: struct}} = ClientOracle.unpack(module.opcode(), payload)
    {payload, struct || ""}
  end

  defp hex32(n), do: <<n::little-32>> |> Base.encode16(case: :lower)

  describe "ServerQuestLuaEvent (0x0359), the client's LuaEvent" do
    test "PvP_CTF_FlagSocketed (56) with one int: the client has the event id and the count" do
      {payload, struct} = check(%W.ServerQuestLuaEvent{event_id: 56, args: [1]})
      # 14 + 32 + 32 (type) + 32 (value) = 110 bits
      assert byte_size(payload) == 14
      assert String.starts_with?(struct, hex32(56) <> hex32(1))
    end

    test "PvP_HTL_TimeToBeat (62): an int and a bool" do
      {payload, struct} = check(%W.ServerQuestLuaEvent{event_id: 62, args: [95_000, true]})
      # 14 + 32 + (32 + 32) + (32 + 1) = 143 bits
      assert byte_size(payload) == 18
      assert String.starts_with?(struct, hex32(62) <> hex32(2))
    end

    test "no arguments" do
      {payload, struct} = check(%W.ServerQuestLuaEvent{event_id: 63, args: []})
      # 14 + 32 bits
      assert byte_size(payload) == 6
      assert String.starts_with?(struct, hex32(63) <> hex32(0))
    end

    test "every argument type is accepted, a string with one byte per character" do
      check(%W.ServerQuestLuaEvent{
        event_id: 13,
        args: [{:int, -5}, {:string, "Moodie"}, {:unit, 70_000}, {:bool, false}, {:item, 12_345}, {:quest, 3480}]
      })
    end

    test "the id is 14 bits: the largest id is accepted" do
      check(%W.ServerQuestLuaEvent{event_id: 16_383, args: [{:int, -1}]})
    end
  end
end
