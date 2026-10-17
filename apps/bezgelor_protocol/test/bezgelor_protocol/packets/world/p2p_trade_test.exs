defmodule BezgelorProtocol.Packets.World.P2PTradeTest do
  @moduledoc """
  The trade family's readers and writers. Layouts are the client's pack and
  unpack functions: InitiateTrade packs 32 bits, AddItem, RemoveItem and
  SetMoney 64 bits, the rest nothing.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Packets.World.{
    ClientP2PTrading,
    P2PTrade,
    ServerP2PTradeInvite,
    ServerP2PTradeItemRemoved,
    ServerP2PTradeResult,
    ServerP2PTradeUpdateItem,
    ServerP2PTradeUpdateMoney
  }

  alias BezgelorProtocol.PacketWriter

  defp encode(module, packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end

  test "the empty client messages" do
    for opcode <- [
          :client_p2p_trading_accept_invite,
          :client_p2p_trading_decline_invite,
          :client_p2p_trading_cancel_trade,
          :client_p2p_trading_commit
        ] do
      assert {:ok, %{}} = ClientP2PTrading.read(opcode, <<>>)
    end
  end

  test "InitiateTrade reads a 32-bit unit id" do
    assert {:ok, %{target_unit_id: 0x2000_0011}} =
             ClientP2PTrading.read(:client_p2p_trading_initiate_trade, <<0x11, 0, 0, 0x20>>)
  end

  test "AddItem, RemoveItem and SetMoney read 64 bits" do
    payload = <<0x0123456789ABCDEF::little-64>>

    assert {:ok, %{item_guid: 0x0123456789ABCDEF}} =
             ClientP2PTrading.read(:client_p2p_trading_add_item, payload)

    assert {:ok, %{item_guid: 0x0123456789ABCDEF}} =
             ClientP2PTrading.read(:client_p2p_trading_remove_item, payload)

    assert {:ok, %{credits: 0x0123456789ABCDEF}} =
             ClientP2PTrading.read(:client_p2p_trading_set_money, payload)
  end

  test "cut-short messages and other opcodes are errors" do
    assert {:error, _} = ClientP2PTrading.read(:client_p2p_trading_add_item, <<1, 2, 3>>)
    assert {:error, _} = ClientP2PTrading.read(:client_p2p_trading_initiate_trade, <<1>>)

    assert {:error, {:not_a_trade_message, :client_chat}} =
             ClientP2PTrading.read(:client_chat, <<>>)
  end

  test "result codes run 0..18 in the client's order" do
    assert P2PTrade.result(:error_initiating) == 0
    assert P2PTrade.result(:player_accepted_invite) == 3
    assert P2PTrade.result(:finished_success) == 11
    assert P2PTrade.result(:invite_failed_no_trading) == 18
    assert P2PTrade.results() |> Map.values() |> Enum.sort() == Enum.to_list(0..18)
  end

  test "writers" do
    assert encode(ServerP2PTradeInvite, %ServerP2PTradeInvite{inviter_unit_id: 7}) ==
             <<7, 0, 0, 0>>

    assert encode(ServerP2PTradeItemRemoved, %ServerP2PTradeItemRemoved{item_guid: 9}) ==
             <<9, 0, 0, 0, 0, 0, 0, 0>>

    # unit id first, then the credits
    assert encode(ServerP2PTradeUpdateMoney, %ServerP2PTradeUpdateMoney{unit_id: 5, credits: 300}) ==
             <<5::little-32, 300::little-64>>

    # 5 bits of result, 1 bit of cancelled
    assert encode(ServerP2PTradeResult, %ServerP2PTradeResult{
             result: :finished_success,
             cancelled: true
           }) == <<11 + 32>>

    assert byte_size(encode(ServerP2PTradeUpdateItem, %ServerP2PTradeUpdateItem{})) == 65
  end
end
