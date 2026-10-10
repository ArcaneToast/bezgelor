defmodule BezgelorProtocol.Packets.World.ServerAbilityPoints do
  @moduledoc """
  ServerAbilityPoints (0x0169): unspent and total ability tier points.

  ```
  ability_points       : uint32
  total_ability_points : uint32
  ```
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @type t :: %__MODULE__{
          ability_points: non_neg_integer(),
          total_ability_points: non_neg_integer()
        }

  defstruct ability_points: 0, total_ability_points: 0

  @impl true
  def opcode, do: :server_ability_points

  @impl true
  def write(%__MODULE__{} = packet, writer) do
    writer =
      writer
      |> PacketWriter.write_uint32(packet.ability_points)
      |> PacketWriter.write_uint32(packet.total_ability_points)

    {:ok, writer}
  end
end
