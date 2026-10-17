defmodule BezgelorProtocol.Handler.ActivateUnitCastHandlerTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Handler.ActivateUnitCastHandler
  alias BezgelorProtocol.PacketWriter

  test "reads NexusForever's ClientActivateUnitCast (cast id u32, unit id u32)" do
    bytes =
      PacketWriter.new()
      |> PacketWriter.write_uint32(7)
      |> PacketWriter.write_uint32(0x4000_0123)
      |> PacketWriter.to_binary()

    assert {:ok, %{client_cast_id: 7, unit_id: 0x4000_0123}} = ActivateUnitCastHandler.read(bytes)
    assert {:error, _} = ActivateUnitCastHandler.read(binary_part(bytes, 0, 6))
  end
end
