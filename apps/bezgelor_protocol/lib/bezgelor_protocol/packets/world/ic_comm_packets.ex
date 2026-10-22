# The ICComm family (0x0546-0x054E): the client's addon-to-server channels.
#
# An addon opens one with `ICCommLib.JoinChannel(name, type)` and gets a `Game.ICComm` object back;
# `SendMessage` on it queues a ClientICCommMessage, and the server's messages for that channel reach
# only the Lua functions the addon registered on the object (`SetJoinResultFunction`,
# `SetReceivedMessageFunction`, `SetSendMessageResultFunction`). Nothing goes through the chat
# system. Research: docs/research/2026-10-22-addon-channel.md.
#
# Layouts are the client's (docs/community/protocol/families/chat.md, emulator-verified) and agree
# with NexusForever's models (Network.World/Message/Model/ICComm). The message text is a narrow
# string (1 + 7/15 bits of length in bytes, then the bytes), the names are wide strings. Every
# server message here is checked against the client's parser in
# test/client_oracle/ic_comm_packets_test.exs.

defmodule BezgelorProtocol.Packets.World.ICComm do
  @moduledoc """
  Shared values of the ICComm messages: the channel types and result codes (NexusForever
  `ICCommChannelType`, `ICCommJoinResult`, `ICCommMessageResult`; the client's
  `ICCommLib.CodeEnumICCommChannelType`, `CodeEnumICCommJoinResult` and
  `CodeEnumICCommMessageResult` name the same values).
  """

  @channel_types %{global: 1, group: 2, guild: 3}
  @join_results %{
    too_many_channels: 1,
    no_guild: 2,
    no_group: 3,
    bad_name: 4,
    join: 5,
    left: 6,
    missing_entitlement: 7
  }
  @message_results %{
    sent: 1,
    throttled: 2,
    not_in_channel: 3,
    invalid_text: 7,
    missing_entitlement: 8
  }

  @doc "The wire value of a channel type (`:global`, `:group`, `:guild`)."
  def channel_type(name), do: Map.fetch!(@channel_types, name)

  @doc "The wire value of a join result (`:join`, `:bad_name`, ...)."
  def join_result(name), do: Map.fetch!(@join_results, name)

  @doc "The wire value of a message result (`:sent`, `:throttled`, ...)."
  def message_result(name), do: Map.fetch!(@message_results, name)
end

defmodule BezgelorProtocol.Packets.World.ICComm.ClientChannelJoin do
  @moduledoc """
  ClientICCommChannelJoin (0x0546): an addon called `ICCommLib.JoinChannel(name, type)`.
  `type` 3 bits (1 global, 2 group, 3 guild), `guild_id` uint64 (the guild for a guild channel,
  else 0), `name` wide string. The client refuses names of 4 characters or fewer before sending
  (the JoinChannel binding, 0x140764050).
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct type: 1, guild_id: 0, name: ""

  @type t :: %__MODULE__{type: non_neg_integer(), guild_id: non_neg_integer(), name: String.t()}

  @impl true
  def opcode, do: :client_ic_comm_channel_join

  @impl true
  def read(reader) do
    with {:ok, type, reader} <- PacketReader.read_bits(reader, 3),
         {:ok, guild_id, reader} <- PacketReader.read_bits(reader, 64),
         {:ok, name, reader} <- PacketReader.read_wide_string(reader) do
      {:ok, %__MODULE__{type: type, guild_id: guild_id, name: name}, reader}
    end
  end
end

defmodule BezgelorProtocol.Packets.World.ICComm.ClientMessage do
  @moduledoc """
  ClientICCommMessage (0x054B): an addon's `SendMessage` (or `SendPrivateMessage`) on a joined
  channel. `channel_id` uint64 (the id the server gave in ServerICCommChannelJoin), `message_id`
  uint32 (the client's counter; ServerICCommMessageResult echoes it), `message` narrow string
  (the Lua string's bytes, written by 0x140335fb0 up to the first NUL), `recipient` wide string
  (empty unless private).
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct channel_id: 0, message_id: 0, message: "", recipient: ""

  @type t :: %__MODULE__{
          channel_id: non_neg_integer(),
          message_id: non_neg_integer(),
          message: binary(),
          recipient: String.t()
        }

  @impl true
  def opcode, do: :client_ic_comm_message

  @impl true
  def read(reader) do
    with {:ok, channel_id, reader} <- PacketReader.read_bits(reader, 64),
         {:ok, message_id, reader} <- PacketReader.read_bits(reader, 32),
         {:ok, message, reader} <- PacketReader.read_string(reader),
         {:ok, recipient, reader} <- PacketReader.read_wide_string(reader) do
      {:ok,
       %__MODULE__{
         channel_id: channel_id,
         message_id: message_id,
         message: message,
         recipient: recipient
       }, reader}
    end
  end
end

defmodule BezgelorProtocol.Packets.World.ICComm.ClientChannelNotJoined do
  @moduledoc """
  ClientICCommChannelNotJoined (0x0549): the client got a message for a channel id it has no
  channel for (0x140630850 answers ServerICCommDirectedMessage with it) and dropped the message.
  `channel_id` uint64.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct channel_id: 0

  @type t :: %__MODULE__{channel_id: non_neg_integer()}

  @impl true
  def opcode, do: :client_ic_comm_channel_not_joined

  @impl true
  def read(reader) do
    with {:ok, channel_id, reader} <- PacketReader.read_bits(reader, 64) do
      {:ok, %__MODULE__{channel_id: channel_id}, reader}
    end
  end
end

defmodule BezgelorProtocol.Packets.World.ICComm.ServerChannelJoin do
  @moduledoc """
  ServerICCommChannelJoin (0x0548): the channel the addon asked for is open. `type` 3 bits and
  `name` wide string must be the ones the client asked with (0x140630930 finds the pending channel
  by both), `channel_id` uint64 is the id later messages carry. The client marks the channel ready
  (only then does `SendMessage` queue anything) and calls the addon's join-result function with
  `Join` (5).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct type: 1, channel_id: 0, name: ""

  @type t :: %__MODULE__{type: non_neg_integer(), channel_id: non_neg_integer(), name: String.t()}

  @impl true
  def opcode, do: :server_ic_comm_channel_join

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.type, 3)
     |> PacketWriter.write_bits(p.channel_id, 64)
     |> PacketWriter.write_wide_string(p.name)}
  end
end

defmodule BezgelorProtocol.Packets.World.ICComm.ServerChannelJoinResult do
  @moduledoc """
  ServerICCommChannelJoinResult (0x0547): a join that did not open a channel. `type` 3 bits,
  `result` 4 bits (`BezgelorProtocol.Packets.World.ICComm.join_result/1`), `name` wide string.
  The client passes the result to the addon's join-result function.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct type: 1, result: 4, name: ""

  @type t :: %__MODULE__{type: non_neg_integer(), result: non_neg_integer(), name: String.t()}

  @impl true
  def opcode, do: :server_ic_comm_channel_join_result

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.type, 3)
     |> PacketWriter.write_bits(p.result, 4)
     |> PacketWriter.write_wide_string(p.name)}
  end
end

defmodule BezgelorProtocol.Packets.World.ICComm.ServerMessageResult do
  @moduledoc """
  ServerICCommMessageResult (0x054C): what became of a ClientICCommMessage. `channel_id` uint64,
  `message_id` uint32 (the client's), `result` 4 bits
  (`BezgelorProtocol.Packets.World.ICComm.message_result/1`). The client passes it to the addon's
  send-result function.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct channel_id: 0, message_id: 0, result: 1

  @type t :: %__MODULE__{
          channel_id: non_neg_integer(),
          message_id: non_neg_integer(),
          result: non_neg_integer()
        }

  @impl true
  def opcode, do: :server_ic_comm_message_result

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.channel_id, 64)
     |> PacketWriter.write_bits(p.message_id, 32)
     |> PacketWriter.write_bits(p.result, 4)}
  end
end

defmodule BezgelorProtocol.Packets.World.ICComm.ServerDirectedMessage do
  @moduledoc """
  ServerICCommDirectedMessage (0x054E): a message for one player on one of their channels.
  `channel_id` uint64, `message` narrow string (bytes; at most 32767), `sender` wide string. The
  client looks the channel up by id (0x140630850): found, it calls the addon's received-message
  function with `(channel, message, sender)` (argument types `LsS`); not found, it answers
  ClientICCommChannelNotJoined and drops it. It fires no event and shows nothing.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @max_bytes 0x7FFF

  defstruct channel_id: 0, message: "", sender: ""

  @type t :: %__MODULE__{channel_id: non_neg_integer(), message: binary(), sender: String.t()}

  @doc "The longest message the 15-bit length can carry, in bytes."
  def max_bytes, do: @max_bytes

  @impl true
  def opcode, do: :server_ic_comm_directed_message

  @impl true
  def write(%__MODULE__{message: message}, _writer) when byte_size(message) > @max_bytes,
    do: {:error, :message_too_long}

  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.channel_id, 64)
     |> PacketWriter.write_string(p.message)
     |> PacketWriter.write_wide_string(p.sender)}
  end
end
