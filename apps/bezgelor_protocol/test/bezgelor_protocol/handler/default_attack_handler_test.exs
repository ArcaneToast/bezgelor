defmodule BezgelorProtocol.Handler.DefaultAttackHandlerTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Handler.DefaultAttackHandler
  alias BezgelorProtocol.PacketWriter

  test "reads ClientCastDefaultAttack (one bit)" do
    for bit <- [0, 1] do
      payload = PacketWriter.new() |> PacketWriter.write_bits(bit, 1) |> PacketWriter.to_binary()
      assert {:ok, %{repeat: repeat}} = DefaultAttackHandler.read(payload)
      assert repeat == (bit == 1)
    end
  end

  test "an empty packet is an error" do
    assert {:error, _} = DefaultAttackHandler.read(<<>>)
  end

  test "is registered for its opcode" do
    assert BezgelorProtocol.PacketRegistry.lookup(:client_cast_default_attack) ==
             BezgelorProtocol.Handler.DefaultAttackHandler
  end
end
