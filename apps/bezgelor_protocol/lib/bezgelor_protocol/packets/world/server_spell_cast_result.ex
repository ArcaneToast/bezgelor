defmodule BezgelorProtocol.Packets.World.ServerSpellCastResult do
  @moduledoc """
  ServerSpellCastResult (0x07FC): a cast was rejected.

  ```
  client_spell_cast_unique_id : uint32 (from ClientCastSpell; 0 for continuous casts)
  spell4_id                   : 18 bits
  cast_result                 : 9 bits (CastResult)
  ```
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @type t :: %__MODULE__{
          client_spell_cast_unique_id: non_neg_integer(),
          spell4_id: non_neg_integer(),
          cast_result: non_neg_integer()
        }

  defstruct client_spell_cast_unique_id: 0, spell4_id: 0, cast_result: 0

  @impl true
  def opcode, do: :server_spell_cast_result

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.client_spell_cast_unique_id)
     |> PacketWriter.write_bits(p.spell4_id, 18)
     |> PacketWriter.write_bits(p.cast_result, 9)}
  end
end
