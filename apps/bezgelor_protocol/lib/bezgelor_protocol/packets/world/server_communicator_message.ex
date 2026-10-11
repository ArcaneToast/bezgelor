defmodule BezgelorProtocol.Packets.World.ServerCommunicatorMessage do
  @moduledoc """
  ServerCommunicatorMessage (0x0757): start a communicator call.

  Layout (NexusForever `ServerCommunicatorMessage`; the client's unpack
  0x14007c0c0 reads the same): `communicator_messages_id` 15 bits,
  `check_conditions` 1 bit.

  The client only plays rows with CommunicatorMessages Flags & 1 (server
  started) and, with `check_conditions`, re-checks the row's conditions itself.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @type t :: %__MODULE__{communicator_messages_id: non_neg_integer(), check_conditions: boolean()}

  defstruct communicator_messages_id: 0, check_conditions: true

  @impl true
  def opcode, do: :server_communicator_message

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.communicator_messages_id, 15)
     |> PacketWriter.write_bits(if(p.check_conditions, do: 1, else: 0), 1)}
  end
end
