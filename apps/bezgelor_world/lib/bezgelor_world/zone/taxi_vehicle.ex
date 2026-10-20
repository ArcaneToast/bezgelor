defmodule BezgelorWorld.Zone.TaxiVehicle do
  @moduledoc """
  The taxi a player rides on a flight-path taxi flight, in its zone instance
  (`info.taxi`). Not in NexusForever (its `TaxiEntity` is empty); designed from
  the client (docs/research/2026-10-10-taxis.md). The zone sends the packets
  built here; the flight itself (timing, splines) runs in the player's
  connection (`BezgelorProtocol.TaxiFlight`), which moves the taxi.

  **Boarding**, at the player's position:

    1. to everyone: ServerEntityCreate of an EntityType 9 (Taxi) unit, the
       creature and its UnitVehicle (`BezgelorWorld.Taxi.vehicle/1`), with its
       creature's faction, UseDefaultBirthSequence;
    2. the player boards in the passenger seat (VehicleSeatType 1, seat 0;
       UnitVehicle 335 has no pilot seat and one passenger seat), by the
       shared passenger path (`BezgelorWorld.Zone.Vehicles`): Server089B,
       ServerVehiclePassengerAdd, SetPlatform(taxi). Nobody gets movement
       control: the server flies the taxi. Seated in a Taxi unit, the client
       plays the UnitVehicle's takeoff sound on the player by itself
       (0x14039e4d0 -> 0x14039e9f7): the driver's greeting.

  **Landing**, at the destination: ServerTaxiLanding (0x083A) to the player
  while it still sits in the taxi (the client plays the UnitVehicle's landing
  sound: the driver's goodbye), the passenger leaves and the taxi goes
  (ServerVehiclePassengerRemove, ServerEntityDestroy), the player's commands
  put it at the destination off the platform, and the player's movement
  control comes back (ServerMovementControl).

  A player who arrives mid-flight gets the taxi with its passenger
  (`introduce/1`); a passenger who leaves the zone (logout) takes the taxi
  with it (`removed/1`).
  """

  alias BezgelorProtocol.Packets.World.{
    ServerEntityCommand,
    ServerEntityCreate,
    ServerMovementControl,
    ServerTaxiLanding
  }

  alias BezgelorProtocol.TaxiFlight
  alias BezgelorWorld.Zone.Vehicles

  @type t :: %{
          guid: non_neg_integer(),
          passenger: non_neg_integer(),
          creature_id: non_neg_integer(),
          vehicle_id: non_neg_integer(),
          display_info: non_neg_integer(),
          faction: non_neg_integer(),
          passenger_spell4_id: non_neg_integer() | nil,
          position: {float(), float(), float()},
          rotation: {float(), float(), float()}
        }

  @type outbound :: Vehicles.outbound()

  @doc """
  A taxi `guid` for `player` (`%{guid, position, rotation}`) from a vehicle
  (`BezgelorWorld.Taxi.vehicle/1`), and the packets that create it and seat
  the player.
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
     [
       {:all, create_packet(taxi, [], 0x01)}
       | Vehicles.board(guid, player.guid, Vehicles.passenger())
     ]}
  end

  @doc """
  The packets that land the passenger at `position` facing `rotation` and
  remove the taxi.
  """
  @spec land(t(), tuple(), tuple() | nil) :: outbound()
  def land(taxi, position, rotation) do
    player = taxi.passenger

    [{:player, %ServerTaxiLanding{}}] ++
      Vehicles.leave(taxi.guid, player) ++
      [
        {:all,
         %ServerEntityCommand{
           guid: player,
           time: BezgelorCore.EntityClock.now(),
           server_controlled: true,
           commands: TaxiFlight.off_vehicle_commands(position, rotation || taxi.rotation)
         }},
        {:player, %ServerMovementControl{ticket: 1, immediate: true, unit_id: player}}
      ]
  end

  @doc """
  The packets for the others when the passenger leaves the zone mid-flight:
  the taxi goes with it.
  """
  @spec removed(t()) :: outbound()
  def removed(taxi), do: Vehicles.leave(taxi.guid, taxi.passenger)

  @doc """
  The packets for a player who arrives while `taxi` flies: the taxi with its
  passenger (Immediate) and the passenger's platform command. It stands where
  it was last seen until its next hop starts.
  """
  @spec introduce(t()) :: [struct()]
  def introduce(taxi) do
    [
      create_packet(
        taxi,
        [%{seat_type: Vehicles.passenger(), seat_position: 0, unit_id: taxi.passenger}],
        0x02
      ),
      Vehicles.on_vehicle_command(taxi.guid, taxi.passenger)
    ]
  end

  @doc "The taxi moved (its passenger's position follows the flight)."
  @spec moved(t(), tuple(), tuple() | nil) :: t()
  def moved(taxi, position, rotation),
    do: %{taxi | position: position, rotation: rotation || taxi.rotation}

  defp create_packet(taxi, passengers, flags) do
    ServerEntityCreate.taxi(%{
      guid: taxi.guid,
      creature_id: taxi.creature_id,
      vehicle_id: taxi.vehicle_id,
      display_info: taxi.display_info,
      faction: taxi.faction,
      position: taxi.position,
      rotation: taxi.rotation,
      passengers: passengers,
      create_flags: flags
    })
  end
end
