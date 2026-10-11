defmodule BezgelorWorld.Social do
  @moduledoc """
  The social systems: friends, rivals, ignores and presence
  (`Social.Friends`, `Social.Presence`), chat channels and whispers
  (`Social.Chat`, `Social.Whisper`), /who (`Social.Who`) and chat moderation
  (`Social.Moderation`).

  NexusForever runs these as separate servers (FriendshipServer, ChatServer,
  CharacterServer) that talk over RabbitMQ. Here they are services inside the
  world application, supervised by `Social.Supervisor`; the state that
  connections and zones read on their hot paths (who is online, who ignores
  whom, who is in a channel, active mutes) is mirrored into ETS tables, which
  the application process owns so they survive a service restart.

  This module holds the constants and small helpers they share.
  """

  alias BezgelorProtocol.{Connection, PacketWriter}

  # One realm, as everywhere in this server (see Group.Core).
  @realm_id 1

  @doc "The realm id used in identities."
  def realm_id, do: @realm_id

  @doc "A character's identity in packets: `{realm_id, character_id}`."
  def identity(character_id), do: {@realm_id, character_id}

  # ChatChannelType (NexusForever Game.Static/Chat/ChatChannelType.cs)
  @channel_types %{
    command: 1,
    system: 2,
    debug: 3,
    say: 4,
    yell: 5,
    whisper: 6,
    party: 7,
    emote: 8,
    zone: 9,
    zone_pvp: 10,
    trade: 11,
    guild: 15,
    guild_officer: 16,
    custom: 18,
    instance: 32,
    nexus: 33,
    account_whisper: 34
  }

  @doc "ChatChannelType id by name."
  def channel_type(name), do: Map.fetch!(@channel_types, name)

  # FriendshipType
  @doc "FriendshipType: friend."
  def type_friend, do: 0
  @doc "FriendshipType: ignore."
  def type_ignore, do: 1
  @doc "FriendshipType: rival."
  def type_rival, do: 3
  @doc "FriendshipType: friend and rival."
  def type_friend_and_rival, do: 4
  @doc "FriendshipType: account friend."
  def type_account, do: 8

  @doc """
  Send a packet struct to a character's connection (nothing if it is offline).
  Encodes the packet for this one receiver; for many receivers encode once
  with `encode/1` and use `send_encoded/2`.
  """
  @spec send_to(non_neg_integer(), struct()) :: :ok
  def send_to(character_id, %module{} = packet) do
    case BezgelorWorld.Social.Presence.connection(character_id) do
      pid when is_pid(pid) -> Connection.send_packet(pid, module.opcode(), encode(packet))
      _ -> :ok
    end
  end

  @doc "Send a packet struct to a connection."
  @spec send_to_connection(pid(), struct()) :: :ok
  def send_to_connection(pid, %module{} = packet) when is_pid(pid),
    do: Connection.send_packet(pid, module.opcode(), encode(packet))

  @doc "Encode a packet struct once."
  @spec encode(struct()) :: binary()
  def encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end

  @doc "Send already encoded bytes to a connection."
  @spec send_encoded(pid(), {atom(), binary()}) :: :ok
  def send_encoded(pid, {opcode, payload}) when is_pid(pid),
    do: Connection.send_packet(pid, opcode, payload)

  @doc "A System-channel line to a character (what command replies use)."
  @spec system_message(non_neg_integer(), String.t()) :: :ok
  def system_message(character_id, text) do
    send_to(character_id, BezgelorProtocol.Packets.World.Chat.ServerChat.system(text))
  end

  @doc "Emit a `[:bezgelor, :social, event]` telemetry event."
  def telemetry(event, measurements \\ %{count: 1}, metadata \\ %{}) do
    :telemetry.execute([:bezgelor, :social, event], measurements, metadata)
  end

  @doc "Set the logger metadata the social logs share."
  def log_metadata(character_id, name \\ nil) do
    Logger.metadata(character_id: character_id, character: name)
  end
end
