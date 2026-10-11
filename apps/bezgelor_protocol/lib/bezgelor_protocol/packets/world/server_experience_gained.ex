defmodule BezgelorProtocol.Packets.World.ServerExperienceGained do
  @moduledoc """
  ServerExperienceGained (0x01AC): the player gained experience.

  Layout (NexusForever `ServerExperienceGained`, bit-packed):

  ```
  total_xp_gained     : uint32 - everything gained, including rest and signature bonus
  rest_xp_amount      : uint32
  signature_xp_amount : uint32
  reason              : uint32 - ExpReason (2 KillCreature, 3 Quest, ...)
  unit_target         : uint32
  ```
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  # NexusForever ExpReason
  @reason_cheat 1
  @reason_kill_creature 2
  @reason_quest 3

  def reason_cheat, do: @reason_cheat
  def reason_kill_creature, do: @reason_kill_creature
  def reason_quest, do: @reason_quest

  @type t :: %__MODULE__{
          total_xp_gained: non_neg_integer(),
          rest_xp_amount: non_neg_integer(),
          signature_xp_amount: non_neg_integer(),
          reason: non_neg_integer(),
          unit_target: non_neg_integer()
        }

  defstruct total_xp_gained: 0,
            rest_xp_amount: 0,
            signature_xp_amount: 0,
            reason: 0,
            unit_target: 0

  @impl true
  def opcode, do: :server_experience_gained

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.total_xp_gained)
     |> PacketWriter.write_uint32(p.rest_xp_amount)
     |> PacketWriter.write_uint32(p.signature_xp_amount)
     |> PacketWriter.write_uint32(p.reason)
     |> PacketWriter.write_uint32(p.unit_target)}
  end
end
