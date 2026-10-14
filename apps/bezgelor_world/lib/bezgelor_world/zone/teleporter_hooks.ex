defmodule BezgelorWorld.Zone.TeleporterHooks do
  @moduledoc """
  The zone's side of the Eldan Teleporters (`BezgelorWorld.Teleporters`): a player's movement
  is checked against the pads of the zone's world, and a player who steps into one is carried
  to its other end by its connection (the same message a spell's Teleport effect sends, so the
  teleport is the ordinary one: `BezgelorProtocol.Teleport`, packets, saved destination,
  events).

  A move costs a lookup of the world's pads (none in most worlds) and, in a world with pads,
  a distance check per pad. The per-player state (`:teleporters` in `player_info`) is the set
  of pads the player may not fire yet (see `Teleporters.step/3`); it goes with the player's
  entry, so a player arriving by teleport starts disarmed in the pad it arrives on.

  Logs `[Teleporter]` (info when a player is carried); telemetry
  `[:bezgelor, :teleporter, :use]` with the pad's `id`, `rule` and `provenance`.
  """

  alias BezgelorWorld.Teleporters

  require Logger

  @doc "Player `guid` moved to `position`: carry it through a pad it stepped into."
  @spec moved(map(), non_neg_integer(), {float(), float(), float()}) :: map()
  def moved(state, guid, position) do
    with [_ | _] = pads <- Teleporters.for_world(state.zone_id),
         %{} = info <- state.player_info[guid] do
      {fired, disarmed} = Teleporters.step(pads, position, Map.get(info, :teleporters))
      state = put_in(state.player_info[guid], Map.put(info, :teleporters, disarmed))
      if fired, do: use_pad(state, guid, info, fired)
      state
    else
      _ -> state
    end
  end

  @doc """
  Player `guid` was carried within the zone (an in-world teleport): it arrives as at a
  world entry, so the next move disarms the pads it stands in instead of firing them.
  """
  @spec arrived(map(), non_neg_integer()) :: map()
  def arrived(state, guid) do
    case state.player_info[guid] do
      %{} = info -> put_in(state.player_info[guid], Map.delete(info, :teleporters))
      _ -> state
    end
  end

  defp use_pad(state, guid, info, pad) do
    case info do
      %{connection: connection} when is_pid(connection) ->
        name = Map.get(info.character || %{}, :name) || guid
        Logger.metadata(teleporter: pad.id)

        Logger.info(
          "[Teleporter] #{name} steps onto #{pad.id} (#{pad.name}) in world #{state.zone_id}"
        )

        :telemetry.execute(
          [:bezgelor, :teleporter, :use],
          %{count: 1},
          %{id: pad.id, rule: pad.rule, provenance: pad.provenance, world_id: state.zone_id}
        )

        send(
          connection,
          {:teleport_to, Map.put(Teleporters.destination(pad), :source, :teleporter)}
        )

      _ ->
        :ok
    end
  end
end
