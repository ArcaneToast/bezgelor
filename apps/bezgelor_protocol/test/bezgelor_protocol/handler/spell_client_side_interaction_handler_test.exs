defmodule BezgelorProtocol.Handler.SpellClientSideInteractionHandlerTest do
  @moduledoc """
  ClientSpellClientSideInteraction (0x0805) as the client packs it
  (0x1400943d0): ServerUniqueId u32, CSIResponse 3 bits, u32, bit-packed.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Handler.SpellClientSideInteractionHandler
  alias BezgelorProtocol.PacketWriter

  defp payload(cast_id, response, base) do
    PacketWriter.new()
    |> PacketWriter.write_bits(cast_id, 32)
    |> PacketWriter.write_bits(response, 3)
    |> PacketWriter.write_bits(base, 32)
    |> PacketWriter.flush_bits()
    |> PacketWriter.to_binary()
  end

  test "reads the cast id, the response and the base spell + 1" do
    assert {:ok, %{server_unique_id: 77, response: 2, spell4_base_plus_one: 20_651}} =
             SpellClientSideInteractionHandler.read(payload(77, 2, 20_651))

    assert {:ok, %{response: 0}} = SpellClientSideInteractionHandler.read(payload(78, 0, 1))
  end

  # The client sends 0 failure, 1 success, 2 cancelled before the start and 3 started (its
  # interaction's End 0x140779660 and Start 0x140779a70); the 3-bit field holds up to 7.
  test "reads every response value, with the fields around it intact" do
    for response <- 0..7 do
      assert {:ok, %{server_unique_id: 80_145, response: ^response, spell4_base_plus_one: 20_579}} =
               SpellClientSideInteractionHandler.read(payload(80_145, response, 20_579))
    end
  end

  test "a payload cut short is refused" do
    <<cut::binary-size(4), _::binary>> = payload(77, 2, 20_651)
    assert {:error, _} = SpellClientSideInteractionHandler.read(cut)
  end
end
