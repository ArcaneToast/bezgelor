defmodule BezgelorProtocol.Packets.World.Chat.ClientCheat do
  @moduledoc """
  ClientCheat (0x03E0): the text after the client's own `/c` (or `/cc`) slash
  command. One wide string (`docs/community/protocol/families/options-ui.md`;
  NexusForever `ClientCheat`, which reads the same).

  The client registers `c` and `cc` as console commands when it enters the
  world (`FUN_14053b4a0`, both bound to `FUN_14063fb10`), and that handler
  sends this message with the command's arguments: `/c stuck` arrives as
  `"stuck"`. Unlike a chat line it has no channel and no ChatMessageId, so
  there is nothing to accept or echo. Research:
  `docs/research/2026-10-14-slash-commands.md`.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct message: ""

  @type t :: %__MODULE__{message: String.t()}

  @impl true
  def opcode, do: :client_cheat

  @impl true
  def read(reader) do
    with {:ok, message, reader} <- PacketReader.read_wide_string(reader) do
      {:ok, %__MODULE__{message: message}, reader}
    end
  end
end
