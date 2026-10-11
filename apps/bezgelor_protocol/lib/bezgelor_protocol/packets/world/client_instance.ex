defmodule BezgelorProtocol.Packets.World.ClientInstance do
  @moduledoc """
  The instance family's client messages (layouts from the client's pack
  functions, docs/community/protocol/families/instances.md):

  | Message | Sent by | Payload |
  |---|---|---|
  | ClientClosedInstanceSettings 0x00D2 | `GameLib.OnClosedInstanceSettings` (the dialog closed) | InstancePortalUnitId u32 |
  | ClientResetSingleInstance 0x0153 | `GameLib.ResetSingleInstance` (the dialog's Reset) | InstancePortalUnitId u32 (same pack function as 0x00D2) |
  | ClientSetInstanceSettings 0x0163 | `GameLib.SetInstanceSettings(eDifficulty, nRally, nPrimeLevel)` (Enter) | InstancePortalUnitId u32, Difficulty 2, PrimeLevel 8, Rally 11 |
  | ClientLeavePendingRemovalInstance 0x057C | `GameLib.LeavePendingRemovalInstance` (the removal warning's Leave) | none |
  | ClientRaidInfoRequest 0x0719 | `/raidinfo` | none |
  | ClientResetInstances 0x07B4 | `/resetinstances` (group frame "Reset instances") | none |

  The wire puts PrimeLevel before Rally (the Lua call's order is the other way).
  """

  alias BezgelorProtocol.PacketReader

  @empty [:client_leave_pending_removal_instance, :client_raid_info_request, :client_reset_instances]
  @portal_only [:client_closed_instance_settings, :client_reset_single_instance]

  @doc "Read an instance message: `{:ok, map}` or `{:error, reason}`."
  @spec read(atom(), binary()) :: {:ok, map()} | {:error, term()}
  def read(opcode, _payload) when opcode in @empty, do: {:ok, %{}}

  def read(opcode, payload) when opcode in @portal_only do
    case PacketReader.read_bits(PacketReader.new(payload), 32) do
      {:ok, unit_id, _reader} -> {:ok, %{instance_portal_unit_id: unit_id}}
      {:error, reason} -> {:error, reason}
    end
  end

  def read(:client_set_instance_settings, payload) do
    reader = PacketReader.new(payload)

    with {:ok, unit_id, reader} <- PacketReader.read_bits(reader, 32),
         {:ok, difficulty, reader} <- PacketReader.read_bits(reader, 2),
         {:ok, prime_level, reader} <- PacketReader.read_bits(reader, 8),
         {:ok, rally, _reader} <- PacketReader.read_bits(reader, 11) do
      {:ok,
       %{
         instance_portal_unit_id: unit_id,
         difficulty: difficulty,
         prime_level: prime_level,
         rally: rally
       }}
    end
  end

  def read(opcode, _payload), do: {:error, {:not_an_instance_message, opcode}}
end
