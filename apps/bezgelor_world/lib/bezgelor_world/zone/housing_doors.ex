defmodule BezgelorWorld.Zone.HousingDoors do
  @moduledoc """
  The house door in a residence's zone instance (`BezgelorWorld.Housing.Doors`
  has the reasoning).

  * `report/4`: ClientHousingPlaceDecor for the house's door decor: the zone
    spawns the decor's active prop (Creature2 72338, an invisible character)
    at the reported place, passive, and tells every player in the residence
    which decor it belongs to (ServerHousingAttachUnitToDecorItem). That is
    what makes the client show the door's interact marker. A player entering
    later is told by `introduce/2`. A different door (a remodel) replaces the
    units.
  * `interact/3`: ClientHousingDoorInteraction: the player moves to the
    other side of the door (the zone tells its connection to teleport; same
    instance, so only the map entry repeats).

  Logs `[Housing]`; telemetry `[:bezgelor, :housing, :door]` (`action: :spawn |
  :use | :refused`).
  """

  alias BezgelorWorld.Housing.Doors
  alias BezgelorWorld.Housing.Props
  alias BezgelorWorld.Zone.{Creatures, HousingProps}

  require Logger

  @doc "The doors the residence zone knows (reported by clients)."
  @spec doors(map()) :: [Doors.door()]
  def doors(state), do: get_in(state, [:housing, :doors]) || []

  @doc "A client reported a decor of the house (ClientHousingPlaceDecor)."
  @spec report(map(), map(), map(), map()) :: map()
  def report(state, r, ctx, request) do
    case Doors.validate(r, request) do
      {:ok, door} -> add(state, r, ctx, door)
      {:error, reason} -> ignored(state, ctx, request, reason)
    end
  end

  # Not every decor the client reports is a door (the other parts have no active prop).
  defp ignored(state, ctx, request, reason) do
    level = if reason in [:not_the_door, :no_active_prop], do: :debug, else: :warning

    Logger.log(
      level,
      "[Housing] #{ctx.character.name}: ClientHousingPlaceDecor of decor #{inspect(request[:decor_info_id])} ignored (#{reason})"
    )

    state
  end

  defp add(state, r, ctx, door) do
    existing = doors(state)

    # A new door decor (a remodel): the old units go.
    state =
      if existing != [] and Enum.any?(existing, &(&1.decor_info_id != door.decor_info_id)),
        do: clear(state),
        else: state

    existing = doors(state)

    cond do
      Enum.any?(existing, &same?(&1, door)) ->
        state

      length(existing) >= 2 ->
        Logger.warning("[Housing] a third door place reported by #{ctx.character.name}: ignored")
        state

      true ->
        spawn_door(state, r, ctx, door)
    end
  end

  defp same?(a, b), do: a.decor_id == b.decor_id and close?(a.position, b.position)

  defp close?({ax, ay, az}, {bx, by, bz}),
    do: abs(ax - bx) < 0.5 and abs(ay - by) < 0.5 and abs(az - bz) < 0.5

  defp spawn_door(state, r, ctx, door) do
    creature = Doors.active_prop(door.decor_info_id)
    {x, y, z} = door.position

    spawn_def = %{
      entity_type: 0,
      creature_id: creature,
      position: [x, y, z],
      rotation: {elem(BezgelorProtocol.Teleport.to_euler(door.rotation), 0), 0.0, 0.0},
      area_id: 0,
      display_info: Props.display_info(creature),
      outfit_info: 0,
      faction1: 0,
      faction2: 0,
      respawn_time_ms: 0,
      designed: true,
      housing: %{residence_id: r.id, decor: door.decor_id, kind: :door}
    }

    case Creatures.spawn_dynamic(state.zone_creatures, spawn_def) do
      {{:ok, guid}, cs} ->
        cs =
          Creatures.update(cs, guid, fn c ->
            Map.update(c, :script_flags, %{passive: true}, &Map.put(&1, :passive, true))
          end)

        Logger.info(
          "[Housing] door of residence #{r.id} reported by #{ctx.character.name}: decor #{door.decor_id} " <>
            "(#{door.decor_info_id}) at #{inspect(door.position)}, unit #{guid}",
          residence_id: r.id
        )

        :telemetry.execute([:bezgelor, :housing, :door], %{count: 1}, %{action: :spawn})

        if attach?() do
          for {_g, %{connection: pid}} <- state.player_info,
              do: HousingProps.send_attach(pid, r.id, door.decor_id, guid)
        end

        door = %{door | guid: guid}
        %{state | zone_creatures: cs, housing: Map.put(state.housing, :doors, doors(state) ++ [door])}

      {{:error, reason}, cs} ->
        Logger.warning("[Housing] door unit #{creature} not spawned: #{inspect(reason)}")
        %{state | zone_creatures: cs}
    end
  end

  defp clear(state) do
    cs = Enum.reduce(doors(state), state.zone_creatures, fn %{guid: guid}, cs -> Creatures.remove(cs, guid) end)
    %{state | zone_creatures: cs, housing: Map.put(state.housing, :doors, [])}
  end

  @doc "Tell a player entering the residence which units are the doors."
  @spec introduce(map(), pid()) :: :ok
  def introduce(%{housing: %{residence: r}} = state, connection) do
    if attach?() do
      for %{decor_id: decor_id, guid: guid} <- doors(state),
          do: HousingProps.send_attach(connection, r.id, decor_id, guid)
    end

    :ok
  end

  def introduce(_state, _connection), do: :ok

  # An attached unit is a decor's prop to the client: its flags become 0x40A3 and its
  # activations (the door marker among them) are recomputed to none (`0x1405aea60` sets them,
  # `0x140479560` returns early on 0x4000). So the door units are not attached
  # unless `config :bezgelor_world, :housing_door_attach, true`.
  defp attach?, do: Application.get_env(:bezgelor_world, :housing_door_attach, false)

  @doc """
  Player `guid` activated unit `unit_id` (ClientActivateUnit / ClientActivateUnitCast): if it is
  a door's unit, the player goes through, as with ClientHousingDoorInteraction (the client
  sends that for the door marker; this is the same when it uses the plain activation).
  """
  @spec used(map(), non_neg_integer(), non_neg_integer()) :: map()
  def used(state, guid, unit_id) do
    with true <- Enum.any?(doors(state), &(&1.guid == unit_id)),
         %{character: _, connection: _} = ctx <- get_in(state, [:player_info, guid]) do
      interact(state, ctx, guid)
    else
      _ -> state
    end
  end

  @doc "The player used the door (ClientHousingDoorInteraction): move it to the other side."
  @spec interact(map(), map(), non_neg_integer()) :: map()
  def interact(state, ctx, guid) do
    position = get_in(state, [:entities, guid, Access.key(:position)])

    case position && Doors.destination(doors(state), position) do
      {:ok, %{position: destination, rotation: rotation, side: side}} ->
        Logger.info("[Housing] #{ctx.character.name} uses the house door, to the #{side}")
        :telemetry.execute([:bezgelor, :housing, :door], %{count: 1}, %{action: :use})
        send(ctx.connection, {:teleport_to, %{world_id: state.zone_id, position: destination, rotation: rotation, zone_id: nil}})

      other ->
        Logger.warning("[Housing] #{ctx.character.name}: house door refused (#{inspect(other)})")
        :telemetry.execute([:bezgelor, :housing, :door], %{count: 1}, %{action: :refused})
    end

    state
  end
end
