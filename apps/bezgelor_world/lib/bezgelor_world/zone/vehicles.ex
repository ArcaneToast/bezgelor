defmodule BezgelorWorld.Zone.Vehicles do
  @moduledoc """
  The passenger path shared by every vehicle a player rides (a mount,
  `BezgelorWorld.Zone.Mounts`; a taxi, `BezgelorWorld.Zone.TaxiVehicle`),
  ported from NexusForever's `VehicleEntity.PassengerAdd` / `PassengerRemove`.

  Outbound items are `{:player, packet}` (the passenger), `{:all, packet}`
  (everyone in the zone, the passenger included) and `{:others, packet}`
  (everyone but the passenger), as the zone instance sends them.

  Boarding (NexusForever PassengerAdd), for a passenger in `seat_type`
  (VehicleSeatType: 0 Pilot, 1 Passenger, 2 Gunner) at `seat_position`:

    1. to the passenger: ServerPathScientistUnitScanParameters (vehicle, 0,
       scannable), ServerInteractionChange (0), Server089B (passenger,
       vehicle, seat): the client keeps the vehicle in the passenger's unit
       (WildStar64 0x14047b710: unit +0xc0, seat +0xc4 / +0xc8);
    2. to everyone: ServerVehiclePassengerAdd (0x14047b820 adds the seat to the
       vehicle and sets the passenger's vehicle too);
    3. what only a pilot gets (`pilot_extras`, NexusForever's `SeatType ==
       Pilot` branch: movement control and the pilot's faction);
    4. to everyone: the passenger's entity commands, SetPlatform(vehicle) with
       position and rotation reset (now relative to the vehicle), server
       controlled (NexusForever `player.SetPlatform(this)`).

  Leaving (NexusForever PassengerRemove: `player.SetPlatform(null)` first,
  then ServerVehiclePassengerRemove, then the vehicle's removal):

    1. the passenger's entity commands off the platform (SetPlatform 0, a
       world position), to the clients that move it by the server's commands;
    2. to everyone: ServerVehiclePassengerRemove;
    3. to everyone: the vehicle's ServerEntityDestroy, when it goes with its
       last passenger.

  The passenger must be off the platform before the vehicle is destroyed. A
  client destroying a unit (WildStar64 0x1404550d0) walks the units standing
  on it (+0xf08) and calls 0x1405b3fc0 for each: only the unit the client
  moves itself (+0x6490 with +0xd50 set, i.e. after ServerMovementControl) is
  put back in the world at its current position, by an entity command it also
  sends to the server. Any other unit is only unlinked (+0xf00 cleared): it
  keeps its platform-relative position and a SetPlatform naming a unit that
  is gone, and its movement update (0x1405b5070) stops evaluating it
  (+0xf20 = 0, platform missing). So a server-moved passenger gets its
  SetPlatform 0 first: ServerEntityCommand (0x14057a830) applies and
  evaluates it at once for a unit its client doesn't move (and ignores it for
  one it does). See docs/research/2026-10-10-taxis.md.
  """

  alias BezgelorProtocol.Packets.World.{
    Server089B,
    ServerEntityCommand,
    ServerEntityDestroy,
    ServerInteractionChange,
    ServerPathScientistUnitScanParameters,
    ServerVehiclePassengerAdd,
    ServerVehiclePassengerRemove
  }

  @type outbound :: [{:player | :all | :others, struct()}]

  @doc "VehicleSeatType.Pilot."
  def pilot, do: 0

  @doc "VehicleSeatType.Passenger."
  def passenger, do: 1

  @doc """
  The packets that seat `passenger` (a unit id) on `vehicle` (a unit id) in
  `seat_type` / `seat_position`; `pilot_extras` go between the passenger add
  and the platform command (NexusForever's order).
  """
  @spec board(
          non_neg_integer(),
          non_neg_integer(),
          non_neg_integer(),
          non_neg_integer(),
          outbound()
        ) ::
          outbound()
  def board(vehicle, passenger, seat_type, seat_position \\ 0, pilot_extras \\ []) do
    [
      {:player,
       %ServerPathScientistUnitScanParameters{
         unit_id: vehicle,
         scan_reward_flags: 0,
         scannable: true
       }},
      {:player, %ServerInteractionChange{unit_id: 0}},
      {:player,
       %Server089B{
         self: passenger,
         vehicle: vehicle,
         seat_type: seat_type,
         seat_position: seat_position
       }},
      {:all,
       %ServerVehiclePassengerAdd{
         self: vehicle,
         seat_type: seat_type,
         seat_position: seat_position,
         unit_id: passenger
       }}
    ] ++ pilot_extras ++ [{:all, on_vehicle_command(vehicle, passenger)}]
  end

  @doc """
  The passenger's entity commands while it rides: SetPlatform(vehicle),
  position and rotation reset (relative to the vehicle); the server controls
  the passenger's own unit, so the passenger is told too.
  """
  @spec on_vehicle_command(non_neg_integer(), non_neg_integer()) :: ServerEntityCommand.t()
  def on_vehicle_command(vehicle, passenger) do
    %ServerEntityCommand{
      guid: passenger,
      time: BezgelorCore.EntityClock.now(),
      server_controlled: true,
      commands: [
        %{type: :set_platform, unit_id: vehicle},
        %{type: :set_position, position: {0.0, 0.0, 0.0}, blend: false},
        %{type: :set_rotation, rotation: {0.0, 0.0, 0.0}, blend: false}
      ]
    }
  end

  @doc """
  The packets that take the last `passenger` off `vehicle` and remove the
  vehicle (NexusForever PassengerRemove; the last passenger leaving removes
  it): `off_platform` (the passenger's entity command off the platform with
  its recipients, or nil) first, then the passenger removed, then the vehicle.
  """
  @spec leave(non_neg_integer(), non_neg_integer(), {atom(), struct()} | nil) :: outbound()
  def leave(vehicle, passenger, off_platform \\ nil),
    do: off_vehicle(vehicle, passenger, off_platform) ++ [destroy(vehicle)]

  @doc """
  The packets that take `passenger` off `vehicle` while the vehicle stays:
  `off_platform` (or nil) first, then ServerVehiclePassengerRemove.
  """
  @spec off_vehicle(non_neg_integer(), non_neg_integer(), {atom(), struct()} | nil) ::
          outbound()
  def off_vehicle(vehicle, passenger, off_platform \\ nil) do
    List.wrap(off_platform) ++
      [{:all, %ServerVehiclePassengerRemove{self: vehicle, passenger: passenger}}]
  end

  @doc "The vehicle's removal, once nobody stands on it."
  @spec destroy(non_neg_integer()) :: {:all, struct()}
  def destroy(vehicle), do: {:all, %ServerEntityDestroy{guid: vehicle}}
end
