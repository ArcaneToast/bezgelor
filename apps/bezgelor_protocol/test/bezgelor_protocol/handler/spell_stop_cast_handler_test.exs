defmodule BezgelorProtocol.Handler.SpellStopCastHandlerTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Handler.SpellStopCastHandler
  alias BezgelorProtocol.PacketWriter

  test "reads ClientSpellStopCast (cast id, 9-bit cast result, cancelled bit)" do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint32(42)
      |> PacketWriter.write_bits(0x06, 9)
      |> PacketWriter.write_bits(1, 1)
      |> PacketWriter.to_binary()

    assert {:ok, %{server_unique_id: 42, cast_result: 0x06, cancelled: true}} =
             SpellStopCastHandler.read(payload)
  end

  test "a truncated packet is an error" do
    assert {:error, _} = SpellStopCastHandler.read(<<42, 0, 0>>)
  end
end
