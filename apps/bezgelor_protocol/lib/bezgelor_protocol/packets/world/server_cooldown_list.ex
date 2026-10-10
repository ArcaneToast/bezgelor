defmodule BezgelorProtocol.Packets.World.ServerCooldownList do
  @moduledoc """
  ServerCooldownList (0x091B): active spell cooldowns at login.

  ```
  count     : uint32
  cooldowns : [Type(3), SpellId(18), TypeId uint32, TimeRemaining uint32 (ms)] * count
  ```
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @type cooldown :: %{spell_id: non_neg_integer(), time_remaining_ms: non_neg_integer()}
  @type t :: %__MODULE__{cooldowns: [cooldown()]}

  defstruct cooldowns: []

  @impl true
  def opcode, do: :server_cooldown_list

  @impl true
  def write(%__MODULE__{cooldowns: cooldowns}, writer) do
    writer = PacketWriter.write_uint32(writer, length(cooldowns))

    writer =
      Enum.reduce(cooldowns, writer, fn cd, w ->
        # NexusForever sends Type 1 with TypeId = SpellId for spell cooldowns.
        w
        |> PacketWriter.write_bits(1, 3)
        |> PacketWriter.write_bits(cd.spell_id, 18)
        |> PacketWriter.write_uint32(cd.spell_id)
        |> PacketWriter.write_uint32(cd.time_remaining_ms)
      end)

    {:ok, writer}
  end
end
