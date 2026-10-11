defmodule BezgelorProtocol.Packets.World.ServerSetUnitPathType do
  @moduledoc """
  ServerSetUnitPathType (0x08B8): a player unit's path (NexusForever
  `ServerSetUnitPathType`), sent to the player and everyone who sees it after
  the entity is created and when the path changes.

  Layout (client unpack `0x140098220`):

  ```
  unit_id : 32 bits
  path    : 3 bits  (0 Soldier, 1 Settler, 2 Scientist, 3 Explorer)
  ```
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @path_soldier 0
  @path_settler 1
  @path_scientist 2
  @path_explorer 3

  defstruct unit_id: 0, path: @path_soldier

  @type t :: %__MODULE__{unit_id: non_neg_integer(), path: 0..3}

  @impl true
  def opcode, do: :server_set_unit_path_type

  @impl true
  @spec write(t(), PacketWriter.t()) :: {:ok, PacketWriter.t()}
  def write(%__MODULE__{} = packet, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(packet.unit_id, 32)
     |> PacketWriter.write_bits(packet.path, 3)}
  end

  def path_soldier, do: @path_soldier
  def path_settler, do: @path_settler
  def path_scientist, do: @path_scientist
  def path_explorer, do: @path_explorer
end
