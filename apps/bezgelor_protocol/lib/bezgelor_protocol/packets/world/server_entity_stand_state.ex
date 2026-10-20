defmodule BezgelorProtocol.Packets.World.ServerEntityStandState do
  @moduledoc """
  ServerEntityStandState (0x093C): a unit's stand state (Stat StandState, 12)
  changed (NexusForever `WorldEntity.SetStandState`, sent to everyone who sees
  the unit).

  StandState: 0 Stand (the combat pose), 1 Sit, 2 LyingDown, 3 State0 (idle
  standing), ... NexusForever `UnitEntity.UpdateCombatState` sets Stand on
  entering combat and State0 on leaving it.

  `unit_id` uint32, `stand_state` 4 bits, `emote_id` 14 bits.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, stand_state: 0, emote_id: 0

  @doc "StandState Stand: the combat pose."
  def stand, do: 0

  @doc "StandState State0: standing idle."
  def state0, do: 3

  @doc "StandState State1: an animated prop's second state (a taxi flying)."
  def state1, do: 4

  @impl true
  def opcode, do: :server_entity_stand_state

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_bits(p.stand_state, 4)
     |> PacketWriter.write_bits(p.emote_id, 14)}
  end
end
