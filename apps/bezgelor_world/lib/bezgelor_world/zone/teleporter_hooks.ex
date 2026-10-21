defmodule BezgelorWorld.Zone.TeleporterHooks do
  @moduledoc """
  The zone's side of the Eldan Teleporters (`BezgelorWorld.Teleporters`): a player's movement
  is checked against the pads of the zone's world, and a player who steps into one is carried
  to its other end by its connection (the same message a spell's Teleport effect sends, so the
  teleport is the ordinary one: `BezgelorProtocol.Teleport`, packets, saved destination,
  events).

  The carry plays the Eldan Teleporter's own effects, through the zone's spell path (the
  cast a speed pad makes, `cast` below): stepping on the pad casts "Exo-Lab - Teleport Out -
  Fluff Spell" (Spell4 29073: the pad's green skin and beam on the player, Spell4Visual group
  4185, models `Art\\FX\\Model\\Props\\Teleporter_Eldan\\Teleporter_Eldan_SkinFX_GRN` and
  `..._GeoEmit_GRN`, sound 41025, and the player held in place: MoveSpeedMultiplier and
  MountSpeedMultiplier to 0 for 1650 ms), the teleport follows `Teleporters.carry_delay_ms/0`
  later, and the arrival casts "Exo-Lab - Teleport In - Fluff Spell" (Spell4 29569: the
  re-entry effect, group 4358, `Teleporter_Eldan_ReEntry_GRN`, sound 41024, 4333 ms). The
  client's own scripted teleport spells use the pair the same way: "Return to Entrance?"
  (Spell4 43116, Grimvault) proxies 29073 and teleports 500 ms later; the Datascape's Fire Room
  teleports (75962, 75963) proxy 29073 and 29569 around their Teleport effect.

  A move costs a lookup of the world's pads (none in most worlds) and, in a world with pads,
  a distance check per pad. The per-player state (`:teleporters` in `player_info`) is the set
  of pads the player may not fire yet (see `Teleporters.step/3`); it goes with the player's
  entry, so a player arriving by teleport starts disarmed in the pad it arrives on. A player
  on its way (`:teleporter_carry`) gets the arrival effect when it lands.

  Logs `[Teleporter]` (info when a player is carried); telemetry
  `[:bezgelor, :teleporter, :use]` with the pad's `id`, `rule` and `provenance`.
  """

  alias BezgelorWorld.Teleporters

  require Logger

  @typedoc "Casts a spell on the player: `(state, spell4_id) -> state` (the zone's cast path)."
  @type cast :: (map(), non_neg_integer() -> map())

  # How long after the pad fires the arrival effect is still the pad's (a refused teleport
  # leaves the mark behind; another teleport later must not play it).
  @carry_window_ms 15_000

  @doc "Player `guid` moved to `position`: carry it through a pad it stepped into."
  @spec moved(map(), non_neg_integer(), {float(), float(), float()}, cast()) :: map()
  def moved(state, guid, position, cast \\ fn state, _spell -> state end) do
    with [_ | _] = pads <- Teleporters.for_world(state.zone_id),
         %{} = info <- state.player_info[guid] do
      {fired, disarmed} = Teleporters.step(pads, position, Map.get(info, :teleporters))
      state = put_in(state.player_info[guid], Map.put(info, :teleporters, disarmed))
      if fired, do: use_pad(state, guid, info, fired, cast), else: state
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

  @doc """
  Player `guid` landed after an in-world teleport (at its new position): if a pad carried
  it, the pad's arrival effect plays on it (`Teleporters.arrive_spell/0`).
  """
  @spec landed(map(), non_neg_integer(), cast()) :: map()
  def landed(state, guid, cast) do
    case state.player_info[guid] do
      %{teleporter_carry: {pad_id, until}} = info ->
        state = put_in(state.player_info[guid], Map.delete(info, :teleporter_carry))

        if System.monotonic_time(:millisecond) <= until do
          Logger.debug("[Teleporter] #{guid} arrives through #{pad_id}")
          cast.(state, Teleporters.arrive_spell())
        else
          state
        end

      _ ->
        state
    end
  end

  defp use_pad(state, guid, info, pad, cast) do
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

        until = System.monotonic_time(:millisecond) + @carry_window_ms
        state = put_in(state.player_info[guid][:teleporter_carry], {pad.id, until})
        state = cast.(state, Teleporters.depart_spell())

        Process.send_after(
          connection,
          {:teleport_to, Map.put(Teleporters.destination(pad), :source, :teleporter)},
          Teleporters.carry_delay_ms()
        )

        state

      _ ->
        state
    end
  end
end
