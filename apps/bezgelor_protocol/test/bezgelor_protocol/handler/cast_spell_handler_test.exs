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

  # The client's pack (0x140093950): a ground-targeted ability's press with the point placed.
  test "reads ClientMoveToCast (uint32 cast id, uint16 bag index, three float32: the ground point)" do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint32(12)
      |> PacketWriter.write_uint16(4)
      |> PacketWriter.write_float32(10.5)
      |> PacketWriter.write_float32(-3.0)
      |> PacketWriter.write_float32(2048.25)
      |> PacketWriter.to_binary()

    assert byte_size(payload) == 18

    assert {:ok,
            %{
              client_cast_id: 12,
              bag_index: 4,
              target_id: 0,
              button_pressed: true,
              ground_position: {10.5, -3.0, 2048.25}
            }} =
             CastSpellHandler.read(:client_move_to_cast, payload)
  end
end
