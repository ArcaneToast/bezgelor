defmodule BezgelorProtocol.Handler.SpellClientSideInteractionHandlerTest do
  @moduledoc """
  ClientSpellClientSideInteraction (0x0805) as the client packs it
  (0x1400943c0): ServerUniqueId u32, CSIResponse 3 bits, u32, bit-packed.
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

  test "a payload cut short is refused" do
    <<cut::binary-size(4), _::binary>> = payload(77, 2, 20_651)
    assert {:error, _} = SpellClientSideInteractionHandler.read(cut)
  end
end
