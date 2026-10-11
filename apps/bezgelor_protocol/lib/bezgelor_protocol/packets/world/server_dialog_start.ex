defmodule BezgelorProtocol.Packets.World.ServerDialogStart do
  @moduledoc """
  Server packet to open dialogue UI for an NPC.

  ## Overview

  The client receives the NPC's entity GUID and looks up the creature's
  gossipSetId from its local game tables to display dialogue text.

  ## Wire Format (NexusForever `ServerDialogStart`, bit-packed)

  ```
  dialog_unit_id : uint32 - NPC unit id
  unused         : 1 bit  - always false
  ```

  NexusForever sends this for `ClientEntityInteract` with InteractionType
  TalkTo (0x25). There is no quest-offer packet: the client builds the quest
  giver/receiver dialog itself from Creature2 questIdGiven/questIdReceive.

  Opcode: 0x0357
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @type t :: %__MODULE__{
          dialog_unit_id: non_neg_integer(),
          unused: boolean()
        }

  defstruct dialog_unit_id: 0,
            unused: false

  @impl true
  def opcode, do: :server_dialog_start

  @impl true
  @spec write(t(), PacketWriter.t()) :: {:ok, PacketWriter.t()}
  def write(%__MODULE__{} = packet, writer) do
    writer =
      writer
      |> PacketWriter.write_uint32(packet.dialog_unit_id)
      |> PacketWriter.write_bits(if(packet.unused, do: 1, else: 0), 1)

    {:ok, writer}
  end
end
