defmodule BezgelorWorld.Handler.FieldKitHandler do
  @moduledoc """
  The ICComm messages (docs/research/2026-10-22-addon-channel.md), where the Field Kit addon's
  channel arrives (`BezgelorWorld.FieldKit`, docs/design/field-kit.md).

    * `FieldKitHandler.Join` - ClientICCommChannelJoin. The Field Kit's channel (a Global channel
      named `BezgelorFieldKit`) is opened: ServerICCommChannelJoin with a channel id of this player's
      own, kept in the session as `:field_kit` (the same id again when the addon rejoins, after a
      `/reloadui`), and the connection registered for pushes. Any other channel is refused with
      `BadName`: the server does not relay ICComm between players, so no player can read another's.
    * `FieldKitHandler.Message` - ClientICCommMessage. On the player's Field Kit channel: one JSON
      request (`BezgelorWorld.FieldKit.Protocol`), answered by `BezgelorWorld.FieldKit.Requests`
      with ServerICCommDirectedMessage to this player only. Every message is acknowledged with
      ServerICCommMessageResult (`Sent`, `Throttled`, or `NotInChannel` for another id). A Field
      Kit channel id this server handed out on an earlier connection (the client kept the channel
      and sent no join) is taken up again for the connection's character.
    * `FieldKitHandler.NotJoined` - ClientICCommChannelNotJoined: the client no longer has the
      channel (the addon was turned off and the UI reloaded): the session forgets it.

  A player may send at most 30 requests in 10 seconds; more are answered `throttled`.
  """

  alias BezgelorProtocol.{PacketReader, PacketWriter}
  alias BezgelorProtocol.Packets.World.ICComm

  alias BezgelorProtocol.Packets.World.ICComm.{
    ClientChannelJoin,
    ClientChannelNotJoined,
    ClientMessage,
    ServerChannelJoin,
    ServerChannelJoinResult,
    ServerMessageResult
  }

  alias BezgelorWorld.FieldKit
  alias BezgelorWorld.FieldKit.{Protocol, Requests}

  require Logger

  @key :field_kit
  @window_ms 10_000
  @max_per_window 30
  # The channel ids the server hands out: "FK" in the top bytes, so they are easy to spot in a log.
  @id_tag 0x464B_0000_0000_0000

  defmodule Join do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler

    @impl true
    def handle(payload, state), do: BezgelorWorld.Handler.FieldKitHandler.join(payload, state)
  end

  defmodule Message do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler

    @impl true
    def handle(payload, state), do: BezgelorWorld.Handler.FieldKitHandler.message(payload, state)
  end

  defmodule NotJoined do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler

    @impl true
    def handle(payload, state),
      do: BezgelorWorld.Handler.FieldKitHandler.not_joined(payload, state)
  end

  # -- join -----------------------------------------------------------------------------------

  @doc false
  def join(payload, state) do
    case ClientChannelJoin.read(PacketReader.new(payload)) do
      {:ok, %ClientChannelJoin{} = join, _reader} ->
        do_join(join, state)

      {:error, reason} ->
        Logger.warning(
          "[FieldKit] ClientICCommChannelJoin refused: cannot read it (#{inspect(reason)})"
        )

        {:ok, state}
    end
  end

  defp do_join(%ClientChannelJoin{name: name, type: type} = join, state) do
    global = ICComm.channel_type(:global)
    character_id = state.session_data[:character_id]

    cond do
      name != FieldKit.channel_name() or type != global ->
        Logger.debug(
          "[FieldKit] ICComm channel #{inspect(join.name)} (type #{type}) refused: not relayed"
        )

        result = %ServerChannelJoinResult{
          type: type,
          result: ICComm.join_result(:bad_name),
          name: name
        }

        {:reply_world_encrypted, :server_ic_comm_channel_join_result, encode(result), state}

      not is_integer(character_id) ->
        {:ok, state}

      true ->
        channel_id =
          case state.session_data[@key] do
            %{channel_id: id} -> id
            _ -> new_channel_id()
          end

        open =
          (state.session_data[@key] || %{window: nil})
          |> Map.merge(%{channel_id: channel_id, opened_at: System.system_time(:second)})

        state = put_in(state.session_data[@key], open)
        FieldKit.register(character_id)
        Logger.debug("[FieldKit] channel open for character #{character_id} (#{channel_id})")

        joined = %ServerChannelJoin{type: global, channel_id: channel_id, name: name}
        {:reply_world_encrypted, :server_ic_comm_channel_join, encode(joined), state}
    end
  end

  defp new_channel_id,
    do:
      Bitwise.bor(
        @id_tag,
        Bitwise.band(System.unique_integer([:positive, :monotonic]), 0xFFFF_FFFF_FFFF)
      )

  # -- messages -------------------------------------------------------------------------------

  @doc false
  def message(payload, state) do
    case ClientMessage.read(PacketReader.new(payload)) do
      {:ok, %ClientMessage{} = message, _reader} ->
        do_message(message, state)

      {:error, reason} ->
        Logger.warning(
          "[FieldKit] ClientICCommMessage refused: cannot read it (#{inspect(reason)})"
        )

        {:ok, state}
    end
  end

  defp do_message(%ClientMessage{channel_id: channel_id} = message, state) do
    state = adopt(channel_id, state)

    case state.session_data[@key] do
      %{channel_id: ^channel_id} = open ->
        now = System.monotonic_time(:millisecond)

        case allow(open.window, now) do
          {:ok, window} ->
            state = put_in(state.session_data[@key], %{open | window: window})
            answer(message, state)

          :throttled ->
            throttled(message, state)
        end

      _ ->
        result = %ServerMessageResult{
          channel_id: channel_id,
          message_id: message.message_id,
          result: ICComm.message_result(:not_in_channel)
        }

        {:reply_world_encrypted, :server_ic_comm_message_result, encode(result), state}
    end
  end

  defp answer(%ClientMessage{channel_id: channel_id} = message, state) do
    {messages, packets, state} =
      case Protocol.decode(message.message) do
        {:ok, request} ->
          Logger.debug(
            "[FieldKit] #{request.op} (#{request.id}) from character #{state.session_data[:character_id]}"
          )

          Requests.handle(request, state)

        {:error, id, code, text, extra} ->
          {[Protocol.error(id, code, text, extra)], [], state}
      end

    sent = %ServerMessageResult{
      channel_id: channel_id,
      message_id: message.message_id,
      result: ICComm.message_result(:sent)
    }

    replies =
      Enum.flat_map(messages, fn text ->
        case FieldKit.directed(channel_id, text) do
          {:ok, packet} -> [packet]
          :error -> []
        end
      end)

    {:reply_multi_world_encrypted,
     [{:server_ic_comm_message_result, encode(sent)} | replies] ++ packets, state}
  end

  defp throttled(%ClientMessage{channel_id: channel_id} = message, state) do
    id =
      case Protocol.decode(message.message) do
        {:ok, %{id: id}} -> id
        {:error, id, _, _, _} -> id
      end

    result = %ServerMessageResult{
      channel_id: channel_id,
      message_id: message.message_id,
      result: ICComm.message_result(:throttled)
    }

    error = Protocol.error(id, "throttled", "Too many requests; wait a few seconds.", %{})

    packets =
      case FieldKit.directed(channel_id, error) do
        {:ok, packet} -> [packet]
        :error -> []
      end

    {:reply_multi_world_encrypted, [{:server_ic_comm_message_result, encode(result)} | packets],
     state}
  end

  # The client keeps a channel it joined, and the flag that says it is open (0x140631010 sends the
  # join only the first time a name and type are joined; the channel outlives a /reloadui). Should
  # it also outlive a character switch (not traced; the owner's log shows sessions after a switch
  # with no join at all), the add-on speaks on a Field Kit channel this connection never opened.
  # The id is one this server handed out (its tag) and answers go to this connection only, so the
  # channel is opened again for this character instead of the message being refused.
  defp adopt(channel_id, state) do
    character_id = state.session_data[:character_id]

    if state.session_data[@key] == nil and is_integer(character_id) and
         Bitwise.band(channel_id, 0xFFFF_0000_0000_0000) == @id_tag do
      FieldKit.register(character_id)

      Logger.debug(
        "[FieldKit] channel #{channel_id} taken up again for character #{character_id} (no join on this connection)"
      )

      put_in(state.session_data[@key], %{
        channel_id: channel_id,
        opened_at: System.system_time(:second),
        window: nil
      })
    else
      state
    end
  end

  # A fixed window: at most @max_per_window requests per @window_ms.
  defp allow(nil, now), do: {:ok, {now, 1}}
  defp allow({start, _count}, now) when now - start >= @window_ms, do: {:ok, {now, 1}}
  defp allow({start, count}, _now) when count < @max_per_window, do: {:ok, {start, count + 1}}
  defp allow(_window, _now), do: :throttled

  # -- not joined -----------------------------------------------------------------------------

  @doc false
  def not_joined(payload, state) do
    case ClientChannelNotJoined.read(PacketReader.new(payload)) do
      {:ok, %ClientChannelNotJoined{channel_id: channel_id}, _reader} ->
        case state.session_data[@key] do
          %{channel_id: ^channel_id} ->
            Logger.debug("[FieldKit] the client closed channel #{channel_id}")
            {:ok, %{state | session_data: Map.delete(state.session_data, @key)}}

          _ ->
            {:ok, state}
        end

      {:error, _reason} ->
        {:ok, state}
    end
  end

  defp encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end
end
