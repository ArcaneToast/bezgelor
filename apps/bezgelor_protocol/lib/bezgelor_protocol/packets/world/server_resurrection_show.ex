defmodule BezgelorProtocol.Packets.World.ServerResurrectionShow do
  @moduledoc """
  ServerResurrectionShow (0x01B3): the dead player's resurrection options
  (NexusForever `ResurrectionManager.ShowResurrection`).

  `ghost_id` uint32 (the ghost unit the player controls), `rez_cost` uint32,
  `time_until_rez_ms` uint32, `dead` 1 bit, `show_rez_flags` 8 bits
  (ResurrectionType: WakeHere 0x01, Holocrypt 0x02, SpellCasterLocation 0x04,
  ExitInstance 0x20, WakeHereServiceToken 0x40), `has_caster_rez_request` 1 bit,
  `time_until_wake_here_ms` uint32, `time_until_force_rez_ms` uint32.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct ghost_id: 0,
            rez_cost: 0,
            time_until_rez_ms: 0,
            dead: true,
            show_rez_flags: 0,
            has_caster_rez_request: false,
            time_until_wake_here_ms: 0,
            time_until_force_rez_ms: 0

  @impl true
  def opcode, do: :server_resurrection_show

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.ghost_id)
     |> PacketWriter.write_uint32(p.rez_cost)
     |> PacketWriter.write_uint32(p.time_until_rez_ms)
     |> PacketWriter.write_bits(bit(p.dead), 1)
     |> PacketWriter.write_bits(p.show_rez_flags, 8)
     |> PacketWriter.write_bits(bit(p.has_caster_rez_request), 1)
     |> PacketWriter.write_uint32(p.time_until_wake_here_ms)
     |> PacketWriter.write_uint32(p.time_until_force_rez_ms)}
  end

  defp bit(true), do: 1
  defp bit(_), do: 0
end
