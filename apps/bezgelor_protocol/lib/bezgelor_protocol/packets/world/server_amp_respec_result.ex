defmodule BezgelorProtocol.Packets.World.ServerAmpRespecResult do
  @moduledoc """
  ServerAmpRespecResult (0x0152): the AMPs of some action sets were reset.

  ```
  count   : 7 bits
  specs   : uint8 * count   action set indexes
  results : uint8 * count   LimitedActionSetResult for each (1 = Ok)
  ```

  The client empties its AMP list for every set named (whatever the result)
  and fires `CharacterEldanAugmentationsReset` (handler at 0x1403f0f9e), so a
  refused respec is not answered with this message; the server sends the
  set's ServerAmpList again instead.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct results: []

  @type t :: %__MODULE__{results: [{spec_index :: 0..3, result :: non_neg_integer()}]}

  @impl true
  def opcode, do: :server_amp_respec_result

  @impl true
  def write(%__MODULE__{results: results}, writer) do
    writer = PacketWriter.write_bits(writer, length(results), 7)
    writer = Enum.reduce(results, writer, fn {spec, _}, w -> PacketWriter.write_bits(w, spec, 8) end)
    {:ok, Enum.reduce(results, writer, fn {_, result}, w -> PacketWriter.write_bits(w, result, 8) end)}
  end
end
