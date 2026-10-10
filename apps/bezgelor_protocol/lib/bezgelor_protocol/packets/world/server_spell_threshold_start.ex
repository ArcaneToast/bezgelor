defmodule BezgelorProtocol.Packets.World.ServerSpellThresholdStart do
  @moduledoc """
  ServerSpellThresholdStart (0x0816): a threshold (multi-tap) spell's window
  opened (NexusForever `ServerSpellThresholdStart`). The client starts the
  spell's `thresholdTime` timer and fires StartSpellThreshold.

  `spell4_id`, `root_spell4_id`, `parent_spell4_id` 18 bits each, `server_unique_id` uint32.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct spell4_id: 0, root_spell4_id: 0, parent_spell4_id: 0, server_unique_id: 0

  @impl true
  def opcode, do: :server_spell_threshold_start

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.spell4_id, 18)
     |> PacketWriter.write_bits(p.root_spell4_id, 18)
     |> PacketWriter.write_bits(p.parent_spell4_id, 18)
     |> PacketWriter.write_uint32(p.server_unique_id)}
  end
end
