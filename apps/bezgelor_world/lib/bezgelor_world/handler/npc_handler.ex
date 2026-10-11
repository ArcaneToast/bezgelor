defmodule BezgelorWorld.Handler.NpcHandler do
  @moduledoc """
  ClientEntityInteract (0x07EA), ported from NexusForever
  `ClientEntityInteractionHandler`:

    * quest objectives for interacting with a visible creature (ActivateEntity,
      TalkTo, TalkToTargetGroup) run in the player's zone instance;
    * TalkTo (0x25) answers `ServerDialogStart`. There is no quest-offer packet:
      the client builds the giver/receiver dialog from Creature2
      questIdGiven/questIdReceive and the quest log it was sent;
    * other interaction types (vendor, bank, ...) aren't handled yet, as in
      NexusForever apart from vendors.
  """

  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.{ClientEntityInteract, ServerDialogStart}
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  @impl true
  def handle(payload, state) do
    case ClientEntityInteract.read(PacketReader.new(payload)) do
      {:ok, packet, _reader} ->
        handle_interact(self(), packet, state.session_data)
        {:ok, state}

      {:error, reason} ->
        Logger.warning("Failed to parse ClientEntityInteract: #{inspect(reason)}")
        {:ok, state}
    end
  end

  @doc """
  Handle an interaction: objectives in the zone, then the reply for its type
  (sent to `connection_pid` as `{:send_packet, packet}`).
  """
  @spec handle_interact(pid(), ClientEntityInteract.t(), map()) :: :ok
  def handle_interact(connection_pid, %ClientEntityInteract{} = packet, session_data) do
    with world_id when not is_nil(world_id) <- session_data[:world_id],
         guid when not is_nil(guid) <- session_data[:entity_guid] do
      ZoneInstance.entity_interact(
        {world_id, session_data[:instance_id] || 1},
        guid,
        packet.unit_id
      )
    end

    cond do
      packet.type == ClientEntityInteract.talk_to() ->
        send(connection_pid, {:send_packet, %ServerDialogStart{dialog_unit_id: packet.unit_id}})

      packet.type == ClientEntityInteract.vendor() ->
        handle_vendor(connection_pid, packet.unit_id)

      true ->
        Logger.debug("Unhandled interaction type #{packet.type} with unit #{packet.unit_id}")
    end

    :ok
  end

  @doc """
  Open a vendor (NexusForever `ClientEntityInteractionHandler.HandleVendor`):
  ServerVendorItemsUpdated from the creature's NexusForever vendor data, see
  `BezgelorWorld.Vendor`.
  """
  @spec handle_vendor(pid(), non_neg_integer()) :: :ok
  def handle_vendor(connection_pid, npc_guid) do
    creature_id =
      case BezgelorWorld.CreatureManager.get_creature(npc_guid) do
        %{entity: %{creature_id: id}} when is_integer(id) -> id
        _ -> nil
      end

    case creature_id && BezgelorWorld.Vendor.open(creature_id, npc_guid) do
      {:ok, packet} ->
        Enum.each(BezgelorWorld.Vendor.expire_buyback(), &send(connection_pid, {:send_packet, &1}))
        send(connection_pid, {:send_packet, packet})

      _ ->
        Logger.warning("Creature #{inspect(creature_id)} (unit #{npc_guid}) has no vendor data")
    end

    :ok
  end
end
