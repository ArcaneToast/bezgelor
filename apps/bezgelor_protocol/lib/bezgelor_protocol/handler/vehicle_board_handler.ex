defmodule BezgelorProtocol.Handler.VehicleBoardHandler do
  @moduledoc """
  Handles ClientVehicleBoard (0x01B0): the player boards a vehicle unit (the client's
  "Vehicle" activation). The zone seats it (`BezgelorWorld.Zone.VehicleSeats`).
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined, [BezgelorWorld.Zone.Instance]}

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientVehicleBoard
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    session = state.session_data

    with {:ok, %ClientVehicleBoard{} = packet, _reader} <-
           ClientVehicleBoard.read(PacketReader.new(payload)),
         world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      ZoneInstance.board_vehicle(
        {world_id, session[:instance_id] || 1},
        guid,
        packet.unit_id,
        packet.seat_type,
        packet.seat_position
      )
    else
      {:error, reason} ->
        Logger.warning("[Vehicle] Failed to parse ClientVehicleBoard: #{inspect(reason)}")

      _ ->
        :ok
    end

    {:ok, state}
  end
end
