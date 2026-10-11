defmodule BezgelorProtocol.Packets.World.ServerShowInstanceGameModeDialog do
  @moduledoc """
  ServerShowInstanceGameModeDialog (0x0164): open the instance settings window
  for an instance portal (the InstanceSettings addon's
  `ShowInstanceGameModeDialog(tData)`).

  82 bits, in order (client unpack 0x0164, NexusForever model):
  InstancePortalUnitId u32, Difficulty 2 (a **bitmask**: 1 Normal, 2 Veteran;
  the client's table builder at 0x4259d0 tests `& 1` and `& 2`, NF types it as
  the WorldDifficulty enum), Parameters 11 (Scaling 0x001, HasPrimeLevels
  0x200), ExistingDifficulty 2 (2 = no existing instance), MaxPrimeLevelWorld
  u8, MaxPrimeLevelGroup u8, ScalingLevel u8, ExistingScaling 1,
  ExistingPrimeLevel u8, IsRaid 1, PrimeAllowed 1.
  """
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter

  defstruct instance_portal_unit_id: 0,
            difficulty: 3,
            parameters: 1,
            existing_difficulty: 2,
            max_prime_level_world: 0,
            max_prime_level_group: 0,
            scaling_level: 0,
            existing_scaling: false,
            existing_prime_level: 0,
            is_raid: false,
            prime_allowed: false

  @impl true
  def opcode, do: :server_show_instance_game_mode_dialog

  @impl true
  def write(%__MODULE__{} = p, writer) do
    writer =
      writer
      |> PacketWriter.write_bits(p.instance_portal_unit_id, 32)
      |> PacketWriter.write_bits(p.difficulty, 2)
      |> PacketWriter.write_bits(p.parameters, 11)
      |> PacketWriter.write_bits(p.existing_difficulty, 2)
      |> PacketWriter.write_bits(p.max_prime_level_world, 8)
      |> PacketWriter.write_bits(p.max_prime_level_group, 8)
      |> PacketWriter.write_bits(p.scaling_level, 8)
      |> PacketWriter.write_bits(bit(p.existing_scaling), 1)
      |> PacketWriter.write_bits(p.existing_prime_level, 8)
      |> PacketWriter.write_bits(bit(p.is_raid), 1)
      |> PacketWriter.write_bits(bit(p.prime_allowed), 1)
      |> PacketWriter.flush_bits()

    {:ok, writer}
  end

  defp bit(true), do: 1
  defp bit(_), do: 0
end

defmodule BezgelorProtocol.Packets.World.ServerHideInstanceGameModeDialog do
  @moduledoc """
  ServerHideInstanceGameModeDialog (0x00D3): close the instance settings
  window (`HideInstanceGameModeDialog(false)`). The client reads a u32 it
  ignores (NexusForever's model has no payload; the client unpack reads 32
  bits).
  """
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter

  defstruct field0: 0

  @impl true
  def opcode, do: :server_hide_instance_game_mode_dialog

  @impl true
  def write(%__MODULE__{field0: f}, writer),
    do: {:ok, writer |> PacketWriter.write_bits(f, 32) |> PacketWriter.flush_bits()}
end

defmodule BezgelorProtocol.Packets.World.ServerInstanceResetResult do
  @moduledoc """
  ServerInstanceResetResult (0x0155): the answer to a reset
  (`OnInstanceResetResult(bSuccess)`; on success the dialog offers a new
  instance). 16 bits: Unused 15 (NF: probably the world id; we send it) and
  Success 1.
  """
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter

  defstruct world_id: 0, success: false

  @impl true
  def opcode, do: :server_instance_reset_result

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.world_id, 15)
     |> PacketWriter.write_bits(if(p.success, do: 1, else: 0), 1)
     |> PacketWriter.flush_bits()}
  end
end

defmodule BezgelorProtocol.Packets.World.ServerInstanceResetFailed do
  @moduledoc """
  ServerInstanceResetFailed (0x0154): a reset was refused
  (`OnInstanceResetResult(false)`). The client reads a u32 it ignores (NF has
  no payload).
  """
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter

  defstruct field0: 0

  @impl true
  def opcode, do: :server_instance_reset_failed

  @impl true
  def write(%__MODULE__{field0: f}, writer),
    do: {:ok, writer |> PacketWriter.write_bits(f, 32) |> PacketWriter.flush_bits()}
end

defmodule BezgelorProtocol.Packets.World.ServerPendingWorldRemoval do
  @moduledoc """
  ServerPendingWorldRemoval (0x0689): the player will be removed from the
  instance (`PendingWorldRemovalWarning(eReason)`); the client counts down
  GameFormula 1123 (30 s) and offers a Leave button
  (ClientLeavePendingRemovalInstance). The server teleports the player out
  when it runs out. Reason 3 bits: GameLib.WorldRemovalReason
  (GroupMembership 0, KickedFromCommunity 1, CommunityDisband 2, LeftCommunity 3).
  """
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter

  defstruct reason: 0

  @impl true
  def opcode, do: :server_pending_world_removal

  @impl true
  def write(%__MODULE__{reason: r}, writer),
    do: {:ok, writer |> PacketWriter.write_bits(r, 3) |> PacketWriter.flush_bits()}
end

defmodule BezgelorProtocol.Packets.World.ServerPendingWorldRemovalCancel do
  @moduledoc """
  ServerPendingWorldRemovalCancel (0x0688): the pending removal is off (the
  player rejoined the group). No payload.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  defstruct []

  @impl true
  def opcode, do: :server_pending_world_removal_cancel

  @impl true
  def write(%__MODULE__{}, writer), do: {:ok, writer}
end

defmodule BezgelorProtocol.Packets.World.ServerRaidInfoResponse do
  @moduledoc """
  ServerRaidInfoResponse (0x071A): the character's lockouts, for `/raidinfo`
  (GroupDisplay's `OnRaidInfoResponse` prints each to the System channel).

  RaidsCount u32, then per lockout (207 bits): SavedInstanceId u64, WorldId 15,
  DateExpireUTC u64 (Unix seconds), DaysUntilExpire float32, PrimeLevel u32.
  """
  @behaviour BezgelorProtocol.Packet.Writable
  alias BezgelorProtocol.PacketWriter

  defstruct raids: []

  @impl true
  def opcode, do: :server_raid_info_response

  @impl true
  def write(%__MODULE__{raids: raids}, writer) do
    writer = PacketWriter.write_bits(writer, length(raids), 32)

    writer =
      Enum.reduce(raids, writer, fn r, w ->
        w
        |> PacketWriter.write_uint64_bits(r.saved_instance_id)
        |> PacketWriter.write_bits(r.world_id, 15)
        |> PacketWriter.write_uint64_bits(r.date_expire_utc)
        |> PacketWriter.write_float32_bits(r.days_until_expire / 1)
        |> PacketWriter.write_bits(r.prime_level, 32)
      end)

    {:ok, PacketWriter.flush_bits(writer)}
  end
end
