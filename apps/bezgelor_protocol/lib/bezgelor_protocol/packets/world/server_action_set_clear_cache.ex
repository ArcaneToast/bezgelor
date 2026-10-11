defmodule BezgelorProtocol.Packets.World.ServerActionSetClearCache do
  @moduledoc """
  ServerActionSetClearCache (0x00B2): drop the client's unsaved Limited Action
  Set edits (tiers, AMPs) and redraw the builder (`AbilityBookChange`).

  ```
  generate_chat_log_message : 1 bit
  ```
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct generate_chat_log_message: false

  @impl true
  def opcode, do: :server_action_set_clear_cache

  @impl true
  def write(%__MODULE__{generate_chat_log_message: flag}, writer),
    do: {:ok, PacketWriter.write_bits(writer, if(flag, do: 1, else: 0), 1)}
end
