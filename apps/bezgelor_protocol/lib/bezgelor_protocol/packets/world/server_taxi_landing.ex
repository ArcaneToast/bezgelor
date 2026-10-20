defmodule BezgelorProtocol.Packets.World.ServerTaxiLanding do
  @moduledoc """
  Server message 0x083A (not named by NexusForever; named here for what the
  client does with it): play the landing sound of the taxi the player rides.
  No fields (WildStar64 unpack 0x14007d8e0). The handler (HandleGameMessage
  case 0x083A, 0x1403f10c4 -> 0x1403da300) looks up `GameLib.GetPlayerTaxiUnit`
  (0x14039def0: the unit in the player's vehicle field, when it is an
  EntityType.Taxi 9 unit) and plays its UnitVehicle.soundEventIdLanding on the
  player: for the world taxi (UnitVehicle 335) the driver's random goodbye line.
  It does nothing once the player has left the taxi, so it goes before
  ServerVehiclePassengerRemove (docs/research/2026-10-10-taxis.md).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  defstruct []

  @impl true
  def opcode, do: :server_taxi_landing

  @impl true
  def write(%__MODULE__{}, writer), do: {:ok, writer}
end
