defmodule BezgelorWorld.VisibilityBroadcaster do
  @moduledoc """
  Relays player movement to the other players in a zone instance.

  Player spawn/despawn between players is handled by `BezgelorWorld.Zone.Instance`
  (`enter/4`, `leave/2`, connection monitoring), which owns player world state.
  """

  alias BezgelorWorld.Zone.Instance, as: ZoneInstance
  alias BezgelorProtocol.PacketWriter

  require Logger

  @doc """
  Broadcast raw client movement to other players in the zone.

  The client sends ClientEntityCommand packets for movement. We relay
  these to other players so they see the movement. The packet is forwarded
  as-is since it contains all the movement commands.
  """
  @spec broadcast_player_movement(
          non_neg_integer(),
          binary(),
          non_neg_integer(),
          non_neg_integer()
        ) :: :ok
  def broadcast_player_movement(entity_guid, movement_data, zone_id, instance_id) do
    # Forward movement packet to zone, excluding the moving player
    ZoneInstance.broadcast(
      {zone_id, instance_id},
      {:server_entity_command, movement_data, entity_guid}
    )

    :ok
  end

  @doc """
  Build and broadcast a ServerEntityCommand for player position update.

  Used when we need to send a position update synthesized from server state
  rather than relaying client movement.
  """
  @spec broadcast_player_position(
          non_neg_integer(),
          {float(), float(), float()},
          non_neg_integer(),
          non_neg_integer()
        ) :: :ok
  def broadcast_player_position(entity_guid, position, zone_id, instance_id) do
    alias BezgelorProtocol.Packets.World.ServerEntityCommand

    # Build position command packet
    command_packet = %ServerEntityCommand{
      guid: entity_guid,
      time: BezgelorCore.EntityClock.now(),
      time_reset: false,
      server_controlled: false,
      commands: [
        %{type: :set_position, position: position, blend: true}
      ]
    }

    case serialize_packet(command_packet) do
      {:ok, packet_data} ->
        ZoneInstance.broadcast(
          {zone_id, instance_id},
          {:server_entity_command, packet_data, entity_guid}
        )

        :ok

      {:error, reason} ->
        Logger.warning("[Visibility] Failed to serialize position update: #{inspect(reason)}")
        :ok
    end
  end

  # Serialize a packet struct to binary using its Writable implementation
  defp serialize_packet(packet) do
    writer = PacketWriter.new()

    case packet.__struct__.write(packet, writer) do
      {:ok, writer} ->
        {:ok, PacketWriter.to_binary(writer)}

      error ->
        error
    end
  end
end
