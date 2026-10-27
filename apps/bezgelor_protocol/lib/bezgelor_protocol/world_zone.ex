defmodule BezgelorProtocol.WorldZone do
  @moduledoc """
  The WorldZone the connection's player is in, worked out by the server from
  its position and the client's map (`BezgelorData.ZoneMap`) instead of taken
  from the client's ClientZoneChange (bez-rsud), as NexusForever does
  (`WorldEntity.UpdateZone` from its map files).

  `moved/2` runs on every position the connection applies (the client's
  accepted movement, teleports, taxis, the zone's forced moves) and at world
  entry: when the zone at the position differs from the session's, the player
  enters it (`entered/2`): the session's `zone_id`, the zone's trigger volumes,
  `Zone.Instance.zone_entered/3` (EnterZone objectives for the zone and its
  parents, communicator calls, public events, challenges), the path episode
  and the friends' presence and chat channels.

  The map knows only the terrain's zones; the client also knows interiors (a
  cave, a building) that are zones of their own. So a ClientZoneChange to a zone
  on the map zone's branch is taken: a **child** of it (WorldZone parentZoneId,
  at any depth: an interior) or one of its **parents** (the player is in it too).
  A client can claim only a zone it really is in or a subzone of it. An interior
  the map cannot show at all (a chamber below the terrain, whose cells the map gives
  to the zone above it) is taken when a marker of that zone stands within 10 m of
  the player. Any other report that disagrees with the map is logged and ignored.
  While the player is in a reported subzone, moving within its parent zone keeps it;
  a reported parent
  gives way to the map's zone at the next lookup.

  Without a zone file for the world (`ZoneMap.available?/1`) or with
  `config :bezgelor_protocol, :trust_checks, zone: [source: :client]`, the
  client's report is used, as before.

  Runs in the connection process.
  """

  @compile {:no_warn_undefined,
            [
              BezgelorWorld.TriggerManager,
              BezgelorWorld.Zone.Instance,
              BezgelorWorld.Social.Presence
            ]}

  require Logger

  alias BezgelorData.{Store, ZoneMap}
  alias BezgelorProtocol.TrustChecks

  # Look the zone up again after moving this far (m) from the last lookup.
  @probe_distance 2.0

  @doc "Does the server work out the zone in this session's world (the map and the config allow it)?"
  @spec server?(map()) :: boolean()
  def server?(session) do
    TrustChecks.zone().source == :server and ZoneMap.available?(session[:world_id] || -1)
  end

  @doc """
  The player is at `position`: if the map puts it in another zone than the
  session's (and not in a subzone of it), it enters that zone.
  """
  @spec moved(map(), {number(), number(), number()}) :: map()
  def moved(state, position) do
    session = state.session_data
    world_id = session[:world_id]

    with true <- TrustChecks.zone().source == :server,
         true <- is_integer(world_id) and is_tuple(position),
         true <- probe?(session[:zone_probe], world_id, position) do
      state = put_in(state.session_data[:zone_probe], {world_id, position})

      case ZoneMap.zone_at(world_id, position) do
        {:ok, zone_id} -> follow(state, zone_id)
        _none_or_unknown -> state
      end
    else
      _ -> state
    end
  end

  defp probe?({world_id, {px, _, pz}}, world_id, {x, _, z}),
    do: (x - px) * (x - px) + (z - pz) * (z - pz) >= @probe_distance * @probe_distance

  defp probe?(_probe, _world_id, _position), do: true

  defp follow(state, zone_id) do
    current = state.session_data[:zone_id]

    cond do
      current == zone_id -> state
      # A subzone the client reported (an interior the map doesn't show) inside this zone.
      is_integer(current) and current > 0 and zone_id in ancestors(current) -> state
      true -> change(state, zone_id, :server)
    end
  end

  @doc """
  The client's ClientZoneChange (`previous` -> `new`): used as it is where the
  server can't work the zone out; otherwise compared with the server's zone and
  taken only when it is a child or a parent of it.
  """
  @spec reported(map(), non_neg_integer(), non_neg_integer()) :: map()
  def reported(state, previous, new) do
    session = state.session_data
    state = put_in(state.session_data[:previous_zone_id], previous)

    if server?(session),
      do: compare(state, new),
      else: client_zone(state, previous, new)
  end

  # Where the server works the zone out: the report is checked against the map.
  defp compare(state, new) do
    session = state.session_data
    position = get_in(session, [:entity, Access.key(:position)])

    server_zone =
      case position && ZoneMap.zone_at(session[:world_id], position) do
        {:ok, zone_id} -> zone_id
        _ -> nil
      end

    cond do
      new == 0 ->
        Logger.debug(
          "[ZoneChange] #{who(session)}: client reports no zone; server zone #{inspect(server_zone)}"
        )

        state

      new == server_zone ->
        Logger.debug("[ZoneChange] #{who(session)}: client reports zone #{new}, as the server")
        if session[:zone_id] != new, do: change(state, new, :server), else: state

      server_zone != nil and server_zone in ancestors(new) ->
        Logger.info(
          "[ZoneChange] #{who(session)}: client reports zone #{new}, a subzone of the server's " <>
            "#{server_zone} (an interior the map doesn't show): taken"
        )

        if session[:zone_id] != new, do: change(state, new, :client_subzone), else: state

      server_zone != nil and new in ancestors(server_zone) ->
        Logger.debug(
          "[ZoneChange] #{who(session)}: client reports zone #{new}, a parent of the server's #{server_zone}: taken"
        )

        if session[:zone_id] != new, do: change(state, new, :client_parent), else: state

      # An interior the map can't show (a chamber below the terrain, Augmentation Chamber 376 under
      # the map zone 4848 at its marker 26540): the player stands at one of its markers.
      position != nil and marker_here?(session[:world_id], new, position) ->
        Logger.info(
          "[ZoneChange] #{who(session)}: client reports zone #{new}, not on the map's branch of " <>
            "the server's #{inspect(server_zone)}, but one of its markers stands here: taken"
        )

        if session[:zone_id] != new, do: change(state, new, :client_marker), else: state

      true ->
        Logger.warning(
          "[ZoneChange] #{who(session)}: client reports zone #{new}, the server has " <>
            "#{inspect(server_zone)} at #{inspect(position)} in world #{session[:world_id]}: ignored"
        )

        :telemetry.execute([:bezgelor, :trust, :zone_mismatch], %{count: 1}, %{
          world_id: session[:world_id],
          reported: new,
          server: server_zone
        })

        state
    end
  end

  # No zone map here (or source: :client): the client's report, as before.
  defp client_zone(state, previous, new) do
    session = state.session_data

    Logger.info(
      "[ZoneChange] #{who(session)} moved from zone #{previous} to zone #{new} " <>
        "(client report; no zone map for world #{inspect(session[:world_id])})"
    )

    changed? = new != session[:zone_id]
    state = put_in(state.session_data[:zone_id], new)
    if changed? and new != 0, do: entered(state, new), else: state
  end

  defp change(state, zone_id, source) do
    session = state.session_data

    Logger.info(
      "[ZoneChange] #{who(session)} moved from zone #{inspect(session[:zone_id])} to zone #{zone_id} " <>
        "(#{source})"
    )

    state
    |> put_in([Access.key(:session_data), :previous_zone_id], session[:zone_id])
    |> put_in([Access.key(:session_data), :zone_id], zone_id)
    |> entered(zone_id)
  end

  @doc """
  The player entered WorldZone `zone_id`: the zone instance (EnterZone objectives,
  communicator calls, public events, challenges), the path episode, the friends'
  presence and chat channels, and the zone's trigger volumes.
  """
  @spec entered(map(), pos_integer()) :: map()
  def entered(state, zone_id) do
    session = state.session_data

    with world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      zone = {world_id, session[:instance_id] || 1}
      BezgelorWorld.Zone.Instance.zone_entered(zone, guid, zone_id)

      # Another top-level zone can have another path episode.
      BezgelorWorld.Zone.Instance.path(zone, guid, {:zone, zone_id})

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

  @doc "A WorldZone's parents (parentZoneId), nearest first, not including itself."
  @spec ancestors(non_neg_integer()) :: [pos_integer()]
  def ancestors(zone_id), do: ancestors(parent(zone_id), [], 0)

  defp ancestors(nil, acc, _depth), do: Enum.reverse(acc)
  defp ancestors(_zone_id, acc, depth) when depth > 12, do: Enum.reverse(acc)
  defp ancestors(zone_id, acc, depth), do: ancestors(parent(zone_id), [zone_id | acc], depth + 1)

  defp parent(zone_id) do
    case Store.get(:zones, zone_id) do
      {:ok, %{parent_zone_id: parent}} when is_integer(parent) and parent > 0 -> parent
      _ -> nil
    end
  rescue
    _ -> nil
  end

  # How near (m, in three dimensions) a marker of an interior must be for the player to be in it.
  @marker_reach 10.0

  # Is the player at `position` within reach of a WorldLocation2 marker of WorldZone `zone_id` or of a
  # zone inside it, in world `world_id`? The map's zone is the terrain's; a marker is placed in the
  # interior itself, so this is how the server sees an interior the map does not show.
  defp marker_here?(world_id, zone_id, {px, py, pz})
       when is_integer(world_id) and is_integer(zone_id) do
    world_id
    |> Store.get_world_locations_for_world()
    |> Enum.any?(fn location ->
      distance =
        :math.sqrt(
          (location.position0 - px) ** 2 + (location.position1 - py) ** 2 +
            (location.position2 - pz) ** 2
        )

      distance <= @marker_reach and
        (location.worldZoneId == zone_id or zone_id in ancestors(location.worldZoneId))
    end)
  end

  defp marker_here?(_world_id, _zone_id, _position), do: false

  defp who(session) do
    name = session[:character_name] || get_in(session, [:character, Access.key(:name)])
    "#{name || "?"} (#{session[:entity_guid] || "?"})"
  end
end
