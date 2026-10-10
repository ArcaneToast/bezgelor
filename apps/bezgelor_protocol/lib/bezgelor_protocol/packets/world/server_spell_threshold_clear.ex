defmodule BezgelorProtocol.Packets.World.ServerSpellThresholdClear do
  @moduledoc """
  ServerSpellThresholdClear (0x0814): a threshold spell's window closed
  (NexusForever `ServerSpellThresholdClear`). The client stops its timers and,
  with `process_cooldown`, starts the root spell's cooldown display.

  `spell4_id` 18 bits, `process_cooldown` bit.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct spell4_id: 0, process_cooldown: true

  @impl true
  def opcode, do: :server_spell_threshold_clear

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.spell4_id, 18)
     |> PacketWriter.write_bits(if(p.process_cooldown, do: 1, else: 0), 1)}
  end
end
