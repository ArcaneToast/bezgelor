defmodule BezgelorProtocol.Handler.ZoneChangeHandler do
  @moduledoc """
  Handles ClientZoneChange packets (opcode 0x063A).

  Sent by the client when crossing zone boundaries. Contains the previous
  and new zone IDs.

  ## Packet Structure (from NexusForever)

  - PreviousZoneId: 15 bits
  - NewZoneId: 15 bits

  NexusForever ignores this packet: it finds the WorldZone from its map files
  (`WorldEntity.UpdateZone` -> `Player.OnZoneUpdate`). Without map files the
  client's report is used for the same bookkeeping: the session's WorldZone
  (saved at logout, used for trigger volumes; 0 after a teleport to
  coordinates until the client reports it), the zone's trigger volumes, and
  `QuestManager.ObjectiveUpdate(EnterZone, zoneId)` in the zone instance (for
  the zone and its parent zones, which also starts server-started communicator
  calls for the zone: `BezgelorWorld.Zone.PlayerQuests.zone_entered/4`), and
  the zone's path episode (`BezgelorWorld.Zone.PlayerPaths.zone_changed/2`).
  NexusForever's "New Zone" chat line and zone tutorial aren't sent.
  """

  @behaviour BezgelorProtocol.Handler
  @compile {:no_warn_undefined,
           [BezgelorWorld.TriggerManager, BezgelorWorld.Zone.Instance, BezgelorWorld.Social.Presence]}

  alias BezgelorProtocol.PacketReader

  require Logger

  @impl true
  def handle(payload, state) do
    reader = PacketReader.new(payload)

    with {:ok, previous_zone_id, reader} <- PacketReader.read_bits(reader, 15),
         {:ok, new_zone_id, _reader} <- PacketReader.read_bits(reader, 15) do
      Logger.info(
        "[ZoneChange] Player moved from zone #{previous_zone_id} to zone #{new_zone_id}"
      )

      {:ok, zone_changed(state, previous_zone_id, new_zone_id)}
    else
      {:error, reason} ->
        Logger.warning("[ZoneChange] Failed to parse: #{inspect(reason)}")
        {:ok, state}
    end
  end

  defp zone_changed(state, previous_zone_id, new_zone_id) do
    changed? = new_zone_id != state.session_data[:zone_id]

    state =
      update_in(state.session_data, fn session ->
        session
        |> Map.put(:zone_id, new_zone_id)
        |> Map.put(:previous_zone_id, previous_zone_id)
      end)

    if changed? and new_zone_id != 0, do: enter_zone(state, new_zone_id), else: state
  end

  defp enter_zone(state, zone_id) do
    session = state.session_data

    with world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      BezgelorWorld.Zone.Instance.zone_entered({world_id, session[:instance_id] || 1}, guid, zone_id)

      # Another top-level zone can have another path episode.
      BezgelorWorld.Zone.Instance.path({world_id, session[:instance_id] || 1}, guid, {:zone, zone_id})

      # Friends see where the player is now; the chat channels are renamed after the zone.
      with %{id: character_id} when is_integer(character_id) <- session[:character],
           do: BezgelorWorld.Social.Presence.zone_changed(character_id, zone_id)
    end

    update_in(state.session_data, fn session ->
      session
      |> Map.put(:zone_triggers, BezgelorWorld.TriggerManager.load_zone_triggers(zone_id))
      |> Map.put(:active_triggers, MapSet.new())
    end)
  catch
    :exit, _ -> state
  end
end
