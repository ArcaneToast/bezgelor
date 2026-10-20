defmodule BezgelorWorld.Zone.TaxiVehicle do
  @moduledoc """
  The taxi a player rides on a flight-path taxi flight, in its zone instance
  (`info.taxi`). Not in NexusForever (its `TaxiEntity` is empty); designed from
  the client (docs/research/2026-10-10-taxis.md). The zone sends the packets
  built here; the flight itself (timing, splines) runs in the player's
  connection (`BezgelorProtocol.TaxiFlight`), which moves the taxi.

  The taxi model (Mount_Taxi.m3) animates by the unit's StandState, as an
  animated prop: State0 (3) is on the ground (AP_State0_Idle), State1 (4)
  flying (AP_State1_Idle); State0 -> State1 plays AP_State0_State1 (the
  takeoff, 2 s) and State1 -> State0 AP_State1_State0 (the landing: the jets
  turn down, 3.3 s). The client picks those sequences from the stand state it
  had and the one it is given (WildStar64 0x14046e720; ServerEntityStandState,
  0x14045bf30, keeps the old one in +0x1bc). A dead taxi plays the model's
  Default_Death (1.2 s), its exit.

  **Boarding**, at the player's position:

    1. to everyone: ServerEntityCreate of an EntityType 9 (Taxi) unit, the
       creature and its UnitVehicle (`BezgelorWorld.Taxi.vehicle/1`), with its
       creature's faction, UseDefaultBirthSequence, on the ground (State0);
    2. the player boards in the passenger seat (VehicleSeatType 1, seat 0;
       UnitVehicle 335 has no pilot seat and one passenger seat), by the
       shared passenger path (`BezgelorWorld.Zone.Vehicles`): Server089B,
       ServerVehiclePassengerAdd, SetPlatform(taxi). Nobody gets movement
       control: the server flies the taxi. Seated in a Taxi unit, the client
       plays the UnitVehicle's takeoff sound on the player by itself
       (0x14039e4d0 -> 0x14039e9f7): the driver's greeting;
    3. to everyone: StandState State1, the takeoff.

  **Landing**, at the end of the last hop (the spline ends above the pad):

    1. `touchdown/1`: ServerTaxiLanding (0x083A) to the player while it still
       sits in the taxi (the client plays the UnitVehicle's landing sound: the
       driver's goodbye), and StandState State0 to everyone: the landing;
    2. `land/3`, once the landing has played (`landing_ms/0`): the player's
       commands put it at the destination off the platform (to everyone: the
       player's own client moves it by the server's commands until it gets
       control back), the passenger leaves (ServerVehiclePassengerRemove), the
       taxi dies (ServerEntityDeathState: its exit) and the player's movement
       control comes back (ServerMovementControl);
    3. `vanish/1`, once the exit has played (`vanish_ms/0`): the taxi's
       ServerEntityDestroy, nobody standing on it any more.

  A player who arrives mid-flight gets the taxi with its passenger
  (`introduce/1`); a passenger who leaves the zone (logout) takes the taxi
  with it (`removed/1`).
  """

  alias BezgelorProtocol.Packets.World.{
    ServerEntityCommand,
    ServerEntityCreate,
    ServerEntityDeathState,
    ServerEntityStandState,
    ServerMovementControl,
    ServerTaxiLanding
  }

  alias BezgelorProtocol.TaxiFlight
  alias BezgelorWorld.Zone.Vehicles

  # Mount_Taxi.m3: AP_State1_State0 (= Default_Landing) runs 10000-13333 ms of
  # the model's timeline, Default_Death 30000-31233 ms.
  @landing_ms 3_400
  @vanish_ms 1_300

  @type t :: %{
          required(:guid) => non_neg_integer(),
          required(:passenger) => non_neg_integer(),
          required(:creature_id) => non_neg_integer(),
          required(:vehicle_id) => non_neg_integer(),
          required(:display_info) => non_neg_integer(),
          required(:faction) => non_neg_integer(),
          required(:passenger_spell4_id) => non_neg_integer() | nil,
          required(:position) => {float(), float(), float()},
          required(:rotation) => {float(), float(), float()},
          optional(:landing) => %{position: tuple(), rotation: tuple() | nil}
        }

  @type outbound :: Vehicles.outbound()

  @doc """
  How long the landing plays before the passenger gets off (config
  `taxi_landing_ms`; the model's AP_State1_State0 lasts 3.3 s).
  """
  @spec landing_ms() :: non_neg_integer()
  def landing_ms, do: Application.get_env(:bezgelor_world, :taxi_landing_ms, @landing_ms)

  @doc """
  How long the taxi's exit plays before it is removed (config
  `taxi_vanish_ms`; the model's Default_Death lasts 1.2 s).
  """
  @spec vanish_ms() :: non_neg_integer()
  def vanish_ms, do: Application.get_env(:bezgelor_world, :taxi_vanish_ms, @vanish_ms)

  @doc """
  A taxi `guid` for `player` (`%{guid, position, rotation}`) from a vehicle
  (`BezgelorWorld.Taxi.vehicle/1`), and the packets that create it, seat
  the player and take off.
  """
  @spec board(map(), map(), non_neg_integer()) :: {t(), outbound()}
  def board(player, vehicle, guid) do
    taxi = %{
      guid: guid,
      passenger: player.guid,
      creature_id: vehicle.creature_id,
      vehicle_id: vehicle.vehicle_id,
      display_info: Map.get(vehicle, :display_info) || 0,
      faction: Map.get(vehicle, :faction) || 0,
      passenger_spell4_id: Map.get(vehicle, :passenger_spell4_id),
      position: player.position,
      rotation: player.rotation || {0.0, 0.0, 0.0}
    }

    {taxi,
     [{:all, create_packet(taxi, [], 0x01, ServerEntityStandState.state0())}] ++
       Vehicles.board(guid, player.guid, Vehicles.passenger()) ++
       [{:all, stand_state(taxi, ServerEntityStandState.state1())}]}
  end

  @doc """
  The taxi reached the end of its route: the driver's goodbye to the
  passenger, still seated, and the landing for everyone. The taxi remembers
  where its passenger gets off (`position`, `rotation`) for `land/1`.
  """
  @spec touchdown(t(), tuple(), tuple() | nil) :: {t(), outbound()}
  def touchdown(taxi, position, rotation) do
    {Map.put(taxi, :landing, %{position: position, rotation: rotation}),
     [
       {:player, %ServerTaxiLanding{}},
       {:all, stand_state(taxi, ServerEntityStandState.state0())}
     ]}
  end

  @doc "Is the taxi landing (`touchdown/3` done)?"
  @spec landing?(t()) :: boolean()
  def landing?(taxi), do: Map.has_key?(taxi, :landing)

  @doc """
  The landing has played: the passenger off the platform at its destination
  (`touchdown/3`'s, else the taxi's position), out of its seat, the taxi's
  exit, and the passenger's movement control back. The taxi itself goes with
  `vanish/1`.
  """
  @spec land(t()) :: outbound()
  def land(taxi) do
    player = taxi.passenger
    %{position: position, rotation: rotation} = Map.get(taxi, :landing, taxi)

    off_platform =
      {:all,
       %ServerEntityCommand{
         guid: player,
         time: BezgelorCore.EntityClock.now(),
         server_controlled: true,
         commands: TaxiFlight.off_vehicle_commands(position, rotation || taxi.rotation)
       }}

    Vehicles.off_vehicle(taxi.guid, player, off_platform) ++
      [
        {:all, %ServerEntityDeathState{unit_id: taxi.guid, dead: true}},
        {:player, %ServerMovementControl{ticket: 1, immediate: true, unit_id: player}}
      ]
  end

  @doc "The taxi's removal after its exit (`land/1`)."
  @spec vanish(non_neg_integer()) :: outbound()
  def vanish(taxi_guid), do: [Vehicles.destroy(taxi_guid)]

  @doc """
  The packets for the others when the passenger leaves the zone mid-flight:
  the taxi goes with it.
  """
  @spec removed(t()) :: outbound()
  def removed(taxi), do: Vehicles.leave(taxi.guid, taxi.passenger)

  @doc """
  The packets for a player who arrives while `taxi` flies: the taxi with its
  passenger (Immediate, flying or landed) and the passenger's platform
  command. It stands where it was last seen until its next hop starts.
  """
  @spec introduce(t()) :: [struct()]
  def introduce(taxi) do
    stand_state =
      if landing?(taxi),
        do: ServerEntityStandState.state0(),
        else: ServerEntityStandState.state1()

    [
      create_packet(
        taxi,
        [%{seat_type: Vehicles.passenger(), seat_position: 0, unit_id: taxi.passenger}],
        0x02,
        stand_state
      ),
      Vehicles.on_vehicle_command(taxi.guid, taxi.passenger)
    ]
  end

  @doc "The taxi moved (its passenger's position follows the flight)."
  @spec moved(t(), tuple(), tuple() | nil) :: t()
  def moved(taxi, position, rotation),
    do: %{taxi | position: position, rotation: rotation || taxi.rotation}

  defp stand_state(taxi, stand_state),
    do: %ServerEntityStandState{unit_id: taxi.guid, stand_state: stand_state}

  defp create_packet(taxi, passengers, flags, stand_state) do
    ServerEntityCreate.taxi(%{
      guid: taxi.guid,
      creature_id: taxi.creature_id,
      vehicle_id: taxi.vehicle_id,
      display_info: taxi.display_info,
      faction: taxi.faction,
      position: taxi.position,
      rotation: taxi.rotation,
      passengers: passengers,
      create_flags: flags,
      stand_state: stand_state
    })
  end
end
