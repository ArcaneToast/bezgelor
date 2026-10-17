defmodule BezgelorProtocol.Handler.CastSpellHandlerTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Handler.CastSpellHandler
  alias BezgelorProtocol.PacketWriter

  test "reads ClientCastSpell (uint32 cast id, uint16 bag index, uint32 target, pressed bit)" do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint32(77)
      |> PacketWriter.write_uint16(2)
      |> PacketWriter.write_uint32(0x4000_0005)
      |> PacketWriter.write_bits(1, 1)
      |> PacketWriter.to_binary()

    assert {:ok,
            %{client_cast_id: 77, bag_index: 2, target_id: 0x4000_0005, button_pressed: true}} =
             CastSpellHandler.read(:client_cast_spell, payload)
  end

  test "reads ClientCastSpellContinuous (uint16 bag index, uint32 target, pressed bit)" do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint16(1)
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.write_bits(0, 1)
      |> PacketWriter.to_binary()

    assert {:ok, %{client_cast_id: 0, bag_index: 1, target_id: 0, button_pressed: false}} =
             CastSpellHandler.read(:client_cast_spell_continuous, payload)
  end
end
