defmodule BezgelorProtocol.Packets.World.ServerSpellThresholdUpdate do
  @moduledoc """
  ServerSpellThresholdUpdate (0x0817): a threshold spell advanced
  (NexusForever `ServerSpellThresholdUpdate`). The client fires
  UpdateSpellThreshold(spell, current_threshold + 1).

  `spell4_id` 18 bits, `current_threshold` uint8.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct spell4_id: 0, current_threshold: 0

  @impl true
  def opcode, do: :server_spell_threshold_update

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.spell4_id, 18)
     |> PacketWriter.write_byte(p.current_threshold)}
  end
end
