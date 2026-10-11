defmodule BezgelorProtocol.Packets.World.ServerSpecChanged do
  @moduledoc """
  ServerSpecChanged (0x0175): the answer to ClientSetSpec (NexusForever
  `ClientSetSpecHandler`).

  ```
  action_set_index : 3 bits   the active action set after the request
  spec_error       : 32 bits  SpecError (0 Ok, 1 InvalidIndex, 2 NoChange, 3 InCombat,
                              4 InvalidPlayer, 5 IndexLocked, 6 PvPRestricted, 7 InVoid)
  ```

  On Ok the client switches its active set to `action_set_index`, clears its
  cached edits and fires `SpecChanged`; on an error it keeps its set and the
  builder shows the error text (decompiled handler at 0x1403f0eea).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct action_set_index: 0, spec_error: 0

  @impl true
  def opcode, do: :server_spec_changed

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.action_set_index, 3)
     |> PacketWriter.write_bits(p.spec_error, 32)}
  end
end
