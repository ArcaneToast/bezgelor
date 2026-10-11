defmodule BezgelorWorld.Guild.Chat do
  @moduledoc """
  Guild chat: the Guild (15), Guild Officer (16), Society (circle, 17), War
  Party (29), War Party Officer (30) and Community (47) channels.

  NexusForever's ChatServer keeps one channel per guild (reference type Guild,
  the guild id) whose members are the members whose rank has the
  `MemberChat` permission (or `OfficerChat` for the officer channel). The
  client knows these channel types itself (ChatChannel.tbl flags 4, not the
  server-side flag 0x80), so no `ServerChatJoin` is sent: a line carries the
  channel type and the guild id as the chat id, and the client files it in the
  channel of the guild it belongs to.

  The recipients come from the manager's ETS mirror, so sending reads one
  table and never waits on the manager. Lines are logged for moderation like
  every other channel and players who ignore the sender are skipped.
  """

  alias BezgelorProtocol.Packets.World.Chat.ServerChat
  alias BezgelorWorld.Guild.{Manager, Types}
  alias BezgelorWorld.Social
  alias BezgelorWorld.Social.{Friends, Presence}

  @doc "Is this chat channel type one of the guild family?"
  @spec channel?(integer()) :: boolean()
  def channel?(type), do: type in [15, 16, 17, 29, 30, 47]

  @doc """
  Send `text` from `sender` (a Presence record) to the guild channel
  (`type`, `guild_id`). `:ok` or `{:error, result}` (a `Chat.Core` result atom).
  """
  @spec send_text(map(), integer(), integer(), String.t(), list()) :: :ok | {:error, atom()}
  def send_text(sender, type, guild_id, text, formats) do
    with %{type: guild_type} = guild <- Manager.guild(guild_id),
         {:ok, kind} <- kind(guild_type, type),
         true <- sender.character_id in guild.members || {:error, not_in(kind)},
         true <- sender.character_id in members_for(guild, kind) || {:error, no_permission(kind)} do
      recipients = members_for(guild, kind) -- [sender.character_id]
      deliver(sender, recipients, type, guild_id, text, formats)

      BezgelorWorld.Social.Moderation.log(%{
        channel_type: type,
        chat_id: guild_id,
        channel_name: guild.name,
        sender: sender,
        text: text,
        gm: sender[:gm] || false
      })

      :telemetry.execute([:bezgelor, :guild, :chat], %{count: 1}, %{type: guild_type, channel: kind})
      :ok
    else
      nil -> {:error, :doesnt_exist}
      {:error, _} = error -> error
      _ -> {:error, :doesnt_exist}
    end
  end

  # Which channel of a guild type a chat channel type is.
  defp kind(guild_type, channel_type) do
    case Types.channels(guild_type) do
      {^channel_type, _} -> {:ok, :main}
      {_, ^channel_type} when channel_type != nil -> {:ok, :officer}
      _ -> {:error, :doesnt_exist}
    end
  end

  defp members_for(guild, :main), do: guild.chat
  defp members_for(guild, :officer), do: guild.officer

  defp not_in(:main), do: :not_in_guild
  defp not_in(:officer), do: :not_in_guild

  defp no_permission(:main), do: :not_in_guild
  defp no_permission(:officer), do: :not_guild_officer

  # Encode once per cross-faction variant (circles can cross factions); skip ignorers.
  defp deliver(sender, recipients, type, guild_id, text, formats) do
    line = fn cross? ->
      Social.encode(%ServerChat{
        channel_type: type,
        chat_id: guild_id,
        gm: sender[:gm] || false,
        from_realm_id: Social.realm_id(),
        from_id: sender.character_id,
        from_name: sender.name,
        presence_state: sender[:presence] || 0,
        text: text,
        formats: formats,
        cross_faction: cross?
      })
    end

    same = line.(false)
    cross = line.(true)

    for cid <- recipients,
        %{connection: pid, faction: faction} <- [Presence.get(cid)],
        is_pid(pid),
        not Friends.ignores?(cid, sender.character_id) do
      payload = if faction == sender.faction, do: same, else: cross
      Social.send_encoded(pid, {:server_chat, payload})
    end

    :ok
  end
end
