defmodule BezgelorProtocol.ClientOracle.TradePacketsTest do
  @moduledoc """
  The player-to-player trade server messages, checked against the client's
  parser: accepted whole, rejected when cut short, and the values the client
  decoded (its unpacked struct) are the ones we sent.
  """
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle

  alias BezgelorProtocol.Packets.World.{
    P2PTrade,
    ServerP2PTradeInvite,
    ServerP2PTradeItemRemoved,
    ServerP2PTradeResult,
    ServerP2PTradeUpdateItem,
    ServerP2PTradeUpdateMoney
  }

  defp cut(payload), do: binary_part(payload, 0, byte_size(payload) - 1)

  defp check(opcode, module, packet) do
    payload = ClientOracle.encode(module, packet)
    assert :ok = ClientOracle.accepts?(opcode, payload)
    assert {:error, _} = ClientOracle.accepts?(opcode, cut(payload))
    {:ok, %{struct: struct}} = ClientOracle.unpack(opcode, payload)
    {payload, Base.decode16!(struct, case: :mixed)}
  end

  test "ServerP2PTradeInvite: the inviter's unit id" do
    {payload, struct} =
      check(:server_p2p_trade_invite, ServerP2PTradeInvite, %ServerP2PTradeInvite{
        inviter_unit_id: 0x2000_0011
      })

    assert payload == <<0x2000_0011::little-32>>
    assert <<0x2000_0011::little-32, _::binary>> = struct
  end

  test "ServerP2PTradeItemRemoved: the item guid" do
    {_payload, struct} =
      check(:server_p2p_trade_item_removed, ServerP2PTradeItemRemoved, %ServerP2PTradeItemRemoved{
        item_guid: 0x1234_5678_9ABC
      })

    assert <<0x1234_5678_9ABC::little-64, _::binary>> = struct
  end

  test "ServerP2PTradeUpdateMoney: unit id at 0, credits at 8" do
    {payload, struct} =
      check(:server_p2p_trade_update_money, ServerP2PTradeUpdateMoney, %ServerP2PTradeUpdateMoney{
        unit_id: 0x2000_0022,
        credits: 2_147_483_648
      })

    assert byte_size(payload) == 12
    # The NexusForever model's order would put the credits at 0.
    assert struct == <<0x2000_0022::little-32, 0::32, 2_147_483_648::little-64>>
  end

  test "ServerP2PTradeResult: every code, cancelled or not" do
    for {name, code} <- P2PTrade.results(), cancelled <- [false, true] do
      {payload, struct} =
        check(:server_p2p_trade_result, ServerP2PTradeResult, %ServerP2PTradeResult{
          result: name,
          cancelled: cancelled
        })

      assert byte_size(payload) == 1
      assert <<^code::little-32, flag::little-32>> = struct
      assert flag == if(cancelled, do: 1, else: 0)
    end
  end

  test "ServerP2PTradeUpdateItem: the 80-byte trade entry" do
    packet = %ServerP2PTradeUpdateItem{
      trade_index: 3,
      owner_unit_id: 0x2000_0033,
      item_id: 0x2_AAAA,
      item_guid: 0x1111_2222_3333,
      quantity: 20,
      random_circuit_data: 0xAAAA_BBBB_CCCC,
      random_glyph_data: 0xDDDD,
      threshold_data: 0xEEEE_FFFF
    }

    {payload, struct} = check(:server_p2p_trade_update_item, ServerP2PTradeUpdateItem, packet)

    assert byte_size(payload) == 65
    assert byte_size(struct) == 80

    assert <<3::little-32, 0x2000_0033::little-32, 0x2_AAAA::little-32, _::32,
             0x1111_2222_3333::little-64, 20::little-32, _::32, 0xAAAA_BBBB_CCCC::little-64,
             0xDDDD::little-32, _::32, 0xEEEE_FFFF::little-64, _rest::binary>> = struct
  end
end
