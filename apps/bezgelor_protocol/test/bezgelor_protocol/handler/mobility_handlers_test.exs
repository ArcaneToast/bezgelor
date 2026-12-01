defmodule BezgelorProtocol.Handler.MobilityHandlersTest do
  @moduledoc """
  ClientDash, ClientSetSprintState and ClientPlayerMovementSpeedUpdate as the
  client packs them (WildStar64.exe 0x14007edf0: 3 bits; 0x14007e610: 1 bit;
  0x14007d010: 32 bits).
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Handler.{DashHandler, MovementSpeedUpdateHandler, SprintStateHandler}
  alias BezgelorProtocol.PacketWriter

  defp bits(value, count), do: PacketWriter.new() |> PacketWriter.write_bits(value, count) |> PacketWriter.to_binary()

  test "ClientDash: the direction in 3 bits" do
    for direction <- 1..4, do: assert({:ok, ^direction} = DashHandler.read(bits(direction, 3)))
  end

  test "ClientDash grants no movement allowance itself: only the zone's acceptance does" do
    state = %{session_data: %{world_id: 1, entity_guid: 2, move_check: %{budget: 0.0, at: 0, speed: 10.0}}}
    assert {:ok, ^state} = DashHandler.handle(bits(1, 3), state)
  end

  test "ClientSetSprintState: one bit" do
    assert {:ok, true} = SprintStateHandler.read(bits(1, 1))
    assert {:ok, false} = SprintStateHandler.read(bits(0, 1))
  end

  test "ClientPlayerMovementSpeedUpdate: the movement mode as a uint32" do
    for mode <- 0..2 do
      payload = PacketWriter.new() |> PacketWriter.write_uint32(mode) |> PacketWriter.to_binary()
      assert {:ok, ^mode} = MovementSpeedUpdateHandler.read(payload)
    end

    assert {:error, _} = MovementSpeedUpdateHandler.read(<<2, 0>>)
  end

  test "the movement mode is kept in the session (outside a zone too)" do
    payload = PacketWriter.new() |> PacketWriter.write_uint32(2) |> PacketWriter.to_binary()
    state = %{session_data: %{}}
    assert {:ok, %{session_data: %{move_speed_mode: 2}}} = MovementSpeedUpdateHandler.handle(payload, state)
    # An unknown mode is ignored.
    bad = PacketWriter.new() |> PacketWriter.write_uint32(7) |> PacketWriter.to_binary()
    assert {:ok, ^state} = MovementSpeedUpdateHandler.handle(bad, state)
  end
end
