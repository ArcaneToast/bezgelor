defmodule BezgelorProtocol.Packets.World.ClientDuelTest do
  @moduledoc """
  Reader tests built from the client's pack functions: ClientDuelInitate,
  Accept, Decline and Forfeit pack nothing (size function returns 0);
  ClientSetIgnoreDuelRequests packs one bit, `value != 0`
  (`ClientFriendshipBlock`'s pack function, shared).
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Packets.World.ClientDuel

  test "the empty duel messages" do
    for opcode <- [
          :client_duel_initate,
          :client_duel_accept,
          :client_duel_decline,
          :client_duel_forfeit
        ] do
      assert {:ok, %{}} = ClientDuel.read(opcode, <<>>)
    end
  end

  test "ClientSetIgnoreDuelRequests: one bit, as the client packs it" do
    # Bit 0 of the first byte; the rest is padding.
    assert {:ok, %{ignore: true}} = ClientDuel.read(:client_set_ignore_duel_requests, <<0x01>>)
    assert {:ok, %{ignore: false}} = ClientDuel.read(:client_set_ignore_duel_requests, <<0x00>>)
    assert {:ok, %{ignore: false}} = ClientDuel.read(:client_set_ignore_duel_requests, <<0xFE>>)
  end

  test "a cut-short ClientSetIgnoreDuelRequests and other opcodes are errors" do
    assert {:error, _} = ClientDuel.read(:client_set_ignore_duel_requests, <<>>)
    assert {:error, _} = ClientDuel.read(:client_chat, <<1>>)
  end
end
