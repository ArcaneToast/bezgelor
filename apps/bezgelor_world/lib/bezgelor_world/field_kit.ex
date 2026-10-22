defmodule BezgelorWorld.FieldKit do
  @moduledoc """
  The server end of the Bezgelor Field Kit addon (`addons/BezgelorFieldKit/`, docs/design/field-kit.md):
  a private line between the addon and the server over the client's ICComm channels
  (docs/research/2026-10-22-addon-channel.md).

  * The addon joins the ICComm channel `channel_name/0`. `BezgelorWorld.Handler.FieldKitHandler`
    answers with a channel id of the player's own, remembers it in the connection's session
    (`:field_kit`) and registers the connection here, under the character id.
  * Each request is one JSON message (`BezgelorWorld.FieldKit.Protocol`), answered by
    `BezgelorWorld.FieldKit.Requests` with the same actions and permission checks as the typed
    `/c` commands.
  * `push/3` sends an unprompted update to a player whose addon has the channel open: a bug
    report's new status. A player without the addon never joined, so is never sent anything.

  This module is the registry of open channels (a `Registry`, so an entry goes away with its
  connection); it is started in the world application's supervision tree.
  """

  require Logger

  @registry BezgelorWorld.FieldKit.Registry
  @channel_name "BezgelorFieldKit"
  @sender "Bezgelor"
  @push_timeout_ms 5_000

  @doc false
  def child_spec(_opts), do: Registry.child_spec(keys: :unique, name: @registry)

  @doc "The ICComm channel name the addon joins (also in the addon's `FieldKitConfig.lua`)."
  @spec channel_name() :: String.t()
  def channel_name, do: @channel_name

  @doc "The sender name the server's messages carry."
  @spec sender() :: String.t()
  def sender, do: @sender

  @doc """
  Remember that the calling connection's character `character_id` has the channel open (called
  from the connection process). A connection holds one entry: one it held for another character
  (a character switch) is dropped.
  """
  @spec register(integer()) :: :ok
  def register(character_id) when is_integer(character_id) do
    if Process.whereis(@registry) do
      for key <- Registry.keys(@registry, self()),
          key != character_id,
          do: Registry.unregister(@registry, key)

      _ = Registry.register(@registry, character_id, nil)
    end

    :ok
  end

  def register(_), do: :ok

  @doc "The connection of a character whose addon has the channel open, or nil."
  @spec connection(integer()) :: pid() | nil
  def connection(character_id) do
    if Process.whereis(@registry) do
      case Registry.lookup(@registry, character_id) do
        [{pid, _}] -> pid
        [] -> nil
      end
    end
  end

  @doc """
  Push `event` with `data` to the character's addon, if it has the channel open: `:ok` when it was
  handed to the connection, `:offline` when it was not (no addon, logged out, another character).
  The connection checks again, in its own process, that the session is still that character's
  and the channel still open, then sends one ServerICCommDirectedMessage. Never blocks the
  caller: the hand-over runs in a task.
  """
  @spec push(integer() | nil, String.t(), map()) :: :ok | :offline
  def push(character_id, event, data) when is_integer(character_id) do
    case connection(character_id) do
      nil ->
        :offline

      pid ->
        message = BezgelorWorld.FieldKit.Protocol.push(event, data)

        Task.start(fn ->
          ref = make_ref()
          send(pid, {:run, self(), ref, &deliver(&1, character_id, message)})

          receive do
            {^ref, _} -> :ok
          after
            @push_timeout_ms -> :ok
          end
        end)

        :ok
    end
  end

  def push(_character_id, _event, _data), do: :offline

  # In the connection process: `{result, packets, state}` for Connection's `{:run, ...}`.
  @doc false
  def deliver(state, character_id, message) do
    session = state.session_data

    case {session[:field_kit], session[:character_id]} do
      {%{channel_id: channel_id}, ^character_id} ->
        case directed(channel_id, message) do
          {:ok, packet} -> {:sent, [packet], state}
          :error -> {:too_long, [], state}
        end

      _ ->
        {:not_open, [], state}
    end
  end

  @doc """
  The ServerICCommDirectedMessage packet (`{opcode, payload}`) carrying `message` on `channel_id`,
  or `:error` when the text is too long for the message.
  """
  @spec directed(non_neg_integer(), binary()) :: {:ok, {atom(), binary()}} | :error
  def directed(channel_id, message) do
    alias BezgelorProtocol.PacketWriter
    alias BezgelorProtocol.Packets.World.ICComm.ServerDirectedMessage

    packet = %ServerDirectedMessage{channel_id: channel_id, message: message, sender: @sender}

    case ServerDirectedMessage.write(packet, PacketWriter.new()) do
      {:ok, writer} ->
        {:ok, {ServerDirectedMessage.opcode(), PacketWriter.to_binary(writer)}}

      {:error, reason} ->
        Logger.warning(
          "[FieldKit] a message of #{byte_size(message)} bytes was not sent: #{reason}"
        )

        :error
    end
  end
end
