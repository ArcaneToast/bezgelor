# Mounts and vehicles (NexusForever VehicleEntity / MountEntity and their
# messages). Layouts are NexusForever's, bit-packed with no alignment; each is
# checked against the client's parser (test/client_oracle/mount_packets_test.exs).

defmodule BezgelorProtocol.Packets.World.ServerVehiclePassengerAdd do
  @moduledoc """
  ServerVehiclePassengerAdd (0x086F), to everyone who sees the vehicle: `unit_id`
  sits in the vehicle `self` at `seat_type` (VehicleSeatType: 0 Pilot,
  1 Passenger, 2 Gunner; 2 bits) and `seat_position` (3 bits).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct self: 0, seat_type: 0, seat_position: 0, unit_id: 0

  @impl true
  def opcode, do: :server_vehicle_passenger_add

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.self)
     |> PacketWriter.write_bits(p.seat_type, 2)
     |> PacketWriter.write_bits(p.seat_position, 3)
     |> PacketWriter.write_uint32(p.unit_id)}
  end
end

defmodule BezgelorProtocol.Packets.World.ServerVehiclePassengerRemove do
  @moduledoc "ServerVehiclePassengerRemove (0x08C7): `passenger` left the vehicle `self`."
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct self: 0, passenger: 0

  @impl true
  def opcode, do: :server_vehicle_passenger_remove

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok, writer |> PacketWriter.write_uint32(p.self) |> PacketWriter.write_uint32(p.passenger)}
  end
end

defmodule BezgelorProtocol.Packets.World.Server089B do
  @moduledoc """
  Server089B (0x089B), to the passenger only: its own unit `self` is in
  `vehicle` at `seat_type` (2 bits) and `seat_position` (3 bits). NexusForever:
  "sets vehicle guid, seat type and seat position to local self entity at client".
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct self: 0, vehicle: 0, seat_type: 0, seat_position: 0

  @impl true
  def opcode, do: :server089b

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.self)
     |> PacketWriter.write_uint32(p.vehicle)
     |> PacketWriter.write_bits(p.seat_type, 2)
     |> PacketWriter.write_bits(p.seat_position, 3)}
  end
end

defmodule BezgelorProtocol.Packets.World.ServerPathScientistUnitScanParameters do
  @moduledoc """
  ServerPathScientistUnitScanParameters (0x08B3): `unit_id`, scan reward flags
  (32 bits), scannable bit. NexusForever sends it for a mount when its pilot
  boards ("TODO: research this").
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, scan_reward_flags: 0, scannable: false

  @impl true
  def opcode, do: :server_path_scientist_unit_scan_parameters

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_bits(p.scan_reward_flags, 32)
     |> PacketWriter.write_bits(if(p.scannable, do: 1, else: 0), 1)}
  end
end

defmodule BezgelorProtocol.Packets.World.ServerEntityFaction do
  @moduledoc "ServerEntityFaction (0x0934): `unit_id`'s faction becomes `faction` (14 bits)."
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, faction: 0

  @impl true
  def opcode, do: :server_entity_faction

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok, writer |> PacketWriter.write_uint32(p.unit_id) |> PacketWriter.write_bits(p.faction, 14)}
  end
end

defmodule BezgelorProtocol.Packets.World.ServerUnlockMount do
  @moduledoc """
  ServerUnlockMount (0x0129): the player unlocked the mount (or vanity pet)
  summoned by `spell4_id` (18 bits). NexusForever's UnlockMount effect sends it
  after adding the spell to the player's spells.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct spell4_id: 0

  @impl true
  def opcode, do: :server_unlock_mount

  @impl true
  def write(%__MODULE__{} = p, writer), do: {:ok, PacketWriter.write_bits(writer, p.spell4_id, 18)}
end

defmodule BezgelorProtocol.Packets.World.ClientVehicleBoard do
  @moduledoc """
  ClientVehicleBoard (0x01B0, not named by NexusForever): the player boards the vehicle
  `unit_id`. Sent by the client's "Vehicle" activation (WildStar64.exe 0x14039e260, entry 27 of
  the activation table 0x140c48150) when the player uses a vehicle unit with a free seat.
  Layout, from the pack function 0x140089250 (37 bits, size function 0x140089240): `unit_id`
  32 bits, `seat_type` 2 bits (the client always sends 3: any seat), `seat_position` 3 bits
  (always 0). See `BezgelorWorld.Zone.VehicleSeats`.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct unit_id: 0, seat_type: 3, seat_position: 0

  @type t :: %__MODULE__{unit_id: non_neg_integer(), seat_type: 0..3, seat_position: 0..7}

  @impl true
  def opcode, do: :client_vehicle_board

  @impl true
  def read(reader) do
    with {:ok, unit_id, reader} <- PacketReader.read_bits(reader, 32),
         {:ok, seat_type, reader} <- PacketReader.read_bits(reader, 2),
         {:ok, seat_position, reader} <- PacketReader.read_bits(reader, 3) do
      {:ok, %__MODULE__{unit_id: unit_id, seat_type: seat_type, seat_position: seat_position},
       reader}
    end
  end
end

defmodule BezgelorProtocol.Packets.World.ClientVehicleDisembark do
  @moduledoc """
  ClientVehicleDisembark (0x01AF): the player leaves its vehicle (the dismount
  button, or summoning another mount). No fields.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  defstruct []

  @impl true
  def opcode, do: :client_vehicle_disembark

  @impl true
  def read(reader), do: {:ok, %__MODULE__{}, reader}
end
