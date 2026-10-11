defmodule BezgelorWorld.Handler.ClientChatHandler do
  @moduledoc """
  ClientChat (NexusForever `ClientChatHandler`): lines starting with `!` are
  commands; everything else would go to the chat channels, which aren't ported
  yet (logged and dropped, as before this handler existed).

  For a command NexusForever first sends ServerChatAccept (echoing the line's
  ChatMessageId), then runs it; replies are System-channel ServerChat lines.

  Commands (NexusForever `TeleportCommandCategory`, aliases teleport/port/tele):

    * `!teleport coordinates <x> <y> <z> [worldId]` - to a position, in the
      current world unless a world id is given
    * `!teleport location <worldLocation2Id>` - to a WorldLocation2 entry,
      facing as it says

  `!teleport name <zone>` (a localized text search in NexusForever) isn't
  ported. NexusForever gates commands by RBAC permission; here the account
  needs the portal's `characters.teleport` permission unless
  `config :bezgelor_world, gm_commands_for_all: true` (set in dev).
  """
  @behaviour BezgelorProtocol.Handler

  alias BezgelorDb.Authorization
  alias BezgelorProtocol.{PacketReader, PacketWriter, Teleport}
  alias BezgelorProtocol.Packets.World.Chat.{ClientChat, ServerChat, ServerChatAccept}

  require Logger

  @command_prefix "!"

  @impl true
  def handle(payload, state) do
    case ClientChat.read(PacketReader.new(payload)) do
      {:ok, chat, _reader} ->
        handle_chat(chat, state)

      {:error, reason} ->
        Logger.warning("Failed to parse ClientChat: #{inspect(reason)}")
        {:ok, state}
    end
  end

  defp handle_chat(%ClientChat{message: @command_prefix <> command} = chat, state) do
    accept =
      encode(%ServerChatAccept{
        chat_message_id: chat.chat_message_id || 0,
        sender_name: state.session_data[:character_name] || "",
        unit_id: state.session_data[:entity_guid] || 0
      })

    {packets, state} = command(command, state)
    {:reply_multi_world_encrypted, [{:server_chat_accept, accept} | packets], state}
  end

  defp handle_chat(%ClientChat{} = chat, state) do
    Logger.debug(
      "Chat not delivered (chat channels not ported): channel #{chat.channel_type}: #{inspect(chat.message)}"
    )

    {:ok, state}
  end

  @doc """
  Run a command line (without the `!`). Returns the packets to send and the
  new connection state.
  """
  @spec command(String.t(), map()) :: {[{atom(), binary()}], map()}
  def command(line, state) do
    case String.split(line) do
      [category | args] when category in ["teleport", "port", "tele"] ->
        if allowed?(state), do: teleport(args, state), else: reply(state, "You don't have permission to use this command.")

      [] ->
        {[], state}

      [name | _] ->
        reply(state, "Unknown command: #{name}")
    end
  end

  # -- teleport -----------------------------------------------------------------

  defp teleport(["coordinates", x, y, z | rest], state) do
    with {:ok, position} <- floats([x, y, z]),
         {:ok, world_id} <- world_arg(rest, state) do
      start_teleport(state, %{world_id: world_id, position: List.to_tuple(position)})
    else
      _ -> reply(state, "Usage: !teleport coordinates <x> <y> <z> [worldId]")
    end
  end

  defp teleport(["location", arg], state) do
    case Integer.parse(arg) do
      {id, ""} ->
        case Teleport.world_location(id) do
          {:ok, location} -> start_teleport(state, location)
          :error -> reply(state, "WorldLocation2 entry not found: #{id}")
        end

      _ ->
        reply(state, "Usage: !teleport location <worldLocation2Id>")
    end
  end

  defp teleport(["name" | _], state),
    do: reply(state, "!teleport name isn't supported yet; use !teleport location <id>.")

  defp teleport(_args, state) do
    reply(
      state,
      "Usage: !teleport coordinates <x> <y> <z> [worldId] | !teleport location <worldLocation2Id>"
    )
  end

  defp start_teleport(state, location) do
    case Teleport.teleport_to(state, location) do
      {:ok, packets, state} ->
        {packets, state}

      {:error, :pending, packets, state} ->
        {packets ++ system("You have a pending teleport! Please wait to use this command."), state}

      {:error, :dead, packets, state} ->
        {packets ++ system("You can't teleport while dead."), state}

      {:error, :invalid_world, packets, state} ->
        {packets ++ system("#{location.world_id} is not a valid world id!"), state}

      {:error, _reason, packets, state} ->
        {packets, state}
    end
  end

  defp world_arg([], state) do
    case get_in(state.session_data, [:spawn_location, :world_id]) || state.session_data[:world_id] do
      nil -> :error
      world_id -> {:ok, world_id}
    end
  end

  defp world_arg([world_id], _state) do
    case Integer.parse(world_id) do
      {id, ""} when id >= 0 -> {:ok, id}
      _ -> :error
    end
  end

  defp world_arg(_, _state), do: :error

  defp floats(strings) do
    Enum.reduce_while(strings, {:ok, []}, fn s, {:ok, acc} ->
      case Float.parse(s) do
        {f, ""} -> {:cont, {:ok, acc ++ [f]}}
        _ -> {:halt, :error}
      end
    end)
  end

  # -- helpers -----------------------------------------------------------------

  defp allowed?(state) do
    Application.get_env(:bezgelor_world, :gm_commands_for_all, false) or
      has_permission?(state.session_data[:account_id])
  end

  defp has_permission?(account_id) when is_integer(account_id) do
    Authorization.has_permission?(account_id, "characters.teleport")
  rescue
    _ -> false
  end

  defp has_permission?(_), do: false

  defp reply(state, text), do: {system(text), state}

  defp system(text), do: [{:server_chat, encode(ServerChat.system(text))}]

  defp encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end
end
