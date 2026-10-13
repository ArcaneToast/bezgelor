defmodule BezgelorProtocol.Packets.World.ClientReportBug do
  @moduledoc """
  ClientReportBug (0x0830): the client's own "Report a Bug" window (Interface menu, addon
  `ErrorDialog`). The window's Report button calls
  `GameLib.ReportBug(subcategory_id, unit, quest_id, description)`; the client packs the four
  values with `Msg_0830_ClientReportBug_pack` (0x14007c990, struct size 24).

  ## Layout (bit-packed, no byte alignment; from the decompiled pack function)

  ```
  subcategory_id : 16 bits   BugSubcategory row id (DB\\BugSubcategory.tbl, 38 rows)
  unit_id        : 32 bits   the unit the player picked in the window (0 = none)
  quest_id       : 32 bits   the Quest2 id picked in the window (0 = "None")
  description    : wide string (1 flag bit, 7 or 15 bits of length in characters, UTF-16LE)
  ```

  The window limits the description to 500 characters (it disables the button above that).

  The two 32-bit fields follow the Lua call's argument order (unit, then quest) and the
  struct offsets (+4, +8); which is which has not been seen on the wire, so the handler logs
  both raw values (docs/design/bug-reports.md, "Open questions").

  There is no server-to-client acknowledgement for this message (no message of the client's
  table answers it); the window just closes. We tell the player with a system chat line.
  """

  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct subcategory_id: 0, unit_id: 0, quest_id: 0, description: ""

  @type t :: %__MODULE__{
          subcategory_id: non_neg_integer(),
          unit_id: non_neg_integer(),
          quest_id: non_neg_integer(),
          description: String.t()
        }

  @impl true
  def opcode, do: :client_report_bug

  @impl true
  @spec read(PacketReader.t()) :: {:ok, t(), PacketReader.t()} | {:error, term()}
  def read(reader) do
    with {:ok, subcategory_id, reader} <- PacketReader.read_bits(reader, 16),
         {:ok, unit_id, reader} <- PacketReader.read_bits(reader, 32),
         {:ok, quest_id, reader} <- PacketReader.read_bits(reader, 32),
         {:ok, description, reader} <- PacketReader.read_wide_string(reader) do
      {:ok,
       %__MODULE__{
         subcategory_id: subcategory_id,
         unit_id: unit_id,
         quest_id: quest_id,
         description: description
       }, reader}
    end
  end
end
