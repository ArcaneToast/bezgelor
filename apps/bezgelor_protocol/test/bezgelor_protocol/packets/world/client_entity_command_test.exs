defmodule BezgelorProtocol.Packets.World.ClientEntityCommandTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ClientEntityCommand

  defp vec3(w, {x, y, z}),
    do:
      w
      |> PacketWriter.write_float32(x)
      |> PacketWriter.write_float32(y)
      |> PacketWriter.write_float32(z)

  # A typical client movement packet, encoded per NexusForever's Set*Command layouts.
  defp movement_payload(position, rotation) do
    PacketWriter.new()
    |> PacketWriter.write_uint32(123_456)
    |> PacketWriter.write_uint32(6)
    # SetTime
    |> PacketWriter.write_bits(0, 5)
    |> PacketWriter.write_uint32(123_456)
    # SetVelocity (packed vec3 + blend)
    |> PacketWriter.write_bits(8, 5)
    |> PacketWriter.write_packed_vector3({1.0, 0.0, 2.0})
    |> PacketWriter.write_bits(0, 1)
    # SetPosition
    |> PacketWriter.write_bits(2, 5)
    |> vec3(position)
    |> PacketWriter.write_bits(1, 1)
    # SetMove (packed vec3 + blend)
    |> PacketWriter.write_bits(11, 5)
    |> PacketWriter.write_packed_vector3({0.0, 0.0, 1.0})
    |> PacketWriter.write_bits(0, 1)
    # SetRotation
    |> PacketWriter.write_bits(14, 5)
    |> vec3(rotation)
    |> PacketWriter.write_bits(0, 1)
    # SetState
    |> PacketWriter.write_bits(24, 5)
    |> PacketWriter.write_uint32(0x02)
    |> PacketWriter.flush_bits()
    |> PacketWriter.to_binary()
  end

  test "decodes position and rotation from a bit-packed command list" do
    {:ok, packet} =
      ClientEntityCommand.read(movement_payload({29.5, -853.75, -560.25}, {-2.75, 0.0, 0.0}))

    assert packet.time == 123_456
    assert packet.complete
    assert length(packet.commands) == 6
    assert ClientEntityCommand.position(packet) == {29.5, -853.75, -560.25}
    assert ClientEntityCommand.rotation(packet) == {-2.75, 0.0, 0.0}
  end

  test "returns what it decoded before an unsupported command" do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint32(1)
      |> PacketWriter.write_uint32(2)
      |> PacketWriter.write_bits(2, 5)
      |> vec3({1.0, 2.0, 3.0})
      |> PacketWriter.write_bits(0, 1)
      # SetPositionSpline (5) is not implemented
      |> PacketWriter.write_bits(5, 5)
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.flush_bits()
      |> PacketWriter.to_binary()

    {:ok, packet} = ClientEntityCommand.read(payload)
    refute packet.complete
    assert ClientEntityCommand.position(packet) == {1.0, 2.0, 3.0}
  end

  test "relay continues the client's commands at bit 71 of ServerEntityCommand" do
    payload = movement_payload({10.0, 20.0, 30.0}, {0.5, 0.0, 0.0})
    {:ok, packet} = ClientEntityCommand.read(payload)

    relayed =
      BezgelorProtocol.Handler.EntityCommandHandler.build_server_entity_command(
        0x2000_0001,
        packet,
        payload
      )

    # Bits are LSB-first within each byte; expand to a bit stream to slice at bit 71
    # (Guid 32 + Time 32 + TimeReset 1 + ServerControlled 1 + CommandCount 5).
    bits = fn bin ->
      for <<byte <- bin>>, i <- 0..7, into: <<>>, do: <<Bitwise.band(Bitwise.bsr(byte, i), 1)::1>>
    end

    client_commands = bits.(binary_part(payload, 8, byte_size(payload) - 8))
    server_stream = bits.(relayed)
    <<_header::bitstring-size(71), relayed_commands::bitstring>> = server_stream

    assert binary_part_bits(relayed_commands, bit_size(client_commands)) == client_commands
  end

  defp binary_part_bits(bits, n) do
    <<head::bitstring-size(n), _::bitstring>> = bits
    head
  end
end
