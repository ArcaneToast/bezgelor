defmodule BezgelorWorld.Handler.SocialHandler.Macros do
  @moduledoc false

  # `message Name, :opcode, ReaderModule do body end`: a handler module. The body
  # sees the player's Presence record as `player` and the parsed message as `m`
  # (or the payload as `m` for readers that return the map directly); it returns
  # nothing the connection needs, or `{:reply, [struct]}` to answer the client.
  defmacro message(name, opcode, reader, do: body) do
    quote do
      defmodule unquote(name) do
        @moduledoc false
        @behaviour BezgelorProtocol.Handler
        alias BezgelorWorld.Handler.SocialHandler

        @impl true
        def handle(payload, state) do
          SocialHandler.dispatch(unquote(opcode), unquote(reader), payload, state, fn var!(player),
                                                                                      var!(m) ->
            unquote(body)
          end)
        end
      end
    end
  end
end

defmodule BezgelorWorld.Handler.SocialHandler do
  @moduledoc """
  The client's social messages: friends (NexusForever `Handler/Friendship`),
  chat channels and whispers (`Handler/Chat`), /who and player info. Each
  handler parses its message with the reader for its family
  (`Packets.World.ClientFriendship`, `Chat.ClientMessages`, `Who`,
  `PlayerInfo`), finds the player's `Social.Presence` record (a player who is
  not in the world is ignored) and hands the request to the service that owns
  it. Handlers aren't told their opcode, so each message is a module of its
  own, registered in `BezgelorWorld.HandlerRegistration`.
  """

  import BezgelorWorld.Handler.SocialHandler.Macros

  alias BezgelorProtocol.Packets.World.{ClientFriendship, PlayerInfo, Who}
  alias BezgelorProtocol.Packets.World.Chat.ClientMessages
  alias BezgelorWorld.Social
  alias BezgelorWorld.Social.{Chat, Friends, Presence}
  alias BezgelorWorld.Social.Who, as: WhoSearch

  require Logger

  @doc false
  # Read `payload` with `reader` (a module with `read/2`, or `Who`/`PlayerInfo` with
  # `read/1`), then run `fun.(player_record, message)` for a player in the world.
  def dispatch(opcode, reader, payload, state, fun) do
    parsed =
      case reader do
        mod when mod in [Who, PlayerInfo] -> mod.read(payload)
        mod -> mod.read(opcode, payload)
      end

    with {:ok, message} <- parsed,
         %{id: cid} when is_integer(cid) <- state.session_data[:character],
         true <- state.session_data[:entity_guid] != nil,
         %{} = player <- player_record(reader, cid, state) do
      Logger.metadata(character_id: cid, character: player.name)
      Logger.debug("[Social] #{opcode} from #{player.name}: #{inspect(message, limit: 8)}")

      case fun.(player, message) do
        {:reply, packets} -> {:reply_multi_world_encrypted, Enum.map(packets, &encode/1), state}
        _ -> {:ok, state}
      end
    else
      {:error, reason} ->
        Logger.warning("[Social] Could not parse #{opcode}: #{inspect(reason)}")
        {:ok, state}

      _ ->
        Logger.debug("[Social] #{opcode} while not in the world")
        {:ok, state}
    end
  end

  defp encode(%module{} = packet), do: {module.opcode(), Social.encode(packet)}

  # Who-is-this is asked early (windows that only know ids ask as soon as they
  # open), possibly before the zone has reported the player: answer it anyway.
  defp player_record(PlayerInfo, cid, state) do
    Presence.get(cid) ||
      %{
        character_id: cid,
        account_id: Map.get(state.session_data[:character], :account_id),
        name: Map.get(state.session_data[:character], :name, ""),
        presence: 0
      }
  end

  defp player_record(_reader, cid, _state), do: Presence.get(cid)

  ## Friends

  message Block, :client_friendship_block, ClientFriendship do
    Friends.set_block(player.character_id, m.block)
  end

  message AddByName, :client_friendship_add_by_name, ClientFriendship do
    Friends.add_by_name(player.character_id, m.name, m.realm_name, m.type, m.note)
  end

  # Named "AccountAddByIdentity" by the client's Lua binding, but it is the add
  # for any type: friend, ignore, rival or account.
  message AddByIdentity, :client_friendship_account_add_by_identity, ClientFriendship do
    Friends.add_by_identity(player.character_id, m.identity, m.type, m.note)
  end

  message InviteResponse, :client_friendship_invite_response, ClientFriendship do
    Friends.respond(player.character_id, m.invite_id, m.response)
  end

  message InviteMarkSeen, :client_friendship_invite_mark_seen, ClientFriendship do
    Friends.mark_seen(player.character_id, m.invite_ids)
  end

  message RemoveByIdentity, :client_friendship_remove_by_identity, ClientFriendship do
    Friends.remove_by_identity(player.character_id, m.identity, m.type)
  end

  message RemoveByName, :client_friendship_remove_by_name, ClientFriendship do
    Friends.remove_by_name(player.character_id, m.name, m.realm_name, m.type)
  end

  message SetNoteByIdentity, :client_friendship_set_note_by_identity, ClientFriendship do
    Friends.set_note_by_identity(player.character_id, m.identity, m.note)
  end

  message SetNoteByName, :client_friendship_set_note_by_name, ClientFriendship do
    Friends.set_note_by_name(player.character_id, m.name, m.realm_name, m.note)
  end

  message GetLocations, :client_friendship_get_locations, ClientFriendship do
    Friends.locations(player.character_id, m.identities, m.account_friend_ids)
  end

  message SetAutoResponse, :client_friendship_set_auto_response_message, ClientFriendship do
    Friends.set_auto_response(player.character_id, m.away, m.busy)
  end

  message IgnoreStrangers, :client_friendship_ignore_strangers_state, ClientFriendship do
    Friends.set_ignore_strangers(player.character_id, m.ignore)
  end

  message PresenceChange, :client_friendship_account_personal_presence_change, ClientFriendship do
    Friends.set_presence(player.character_id, m.presence)
  end

  message AccountAddByEmail, :client_friendship_account_add_by_email, ClientFriendship do
    Friends.account(player.character_id, {:add_by_email, m.email, m.note})
  end

  message AccountUpgrade, :client_friendship_account_upgrade_from_friend, ClientFriendship do
    Friends.account(player.character_id, {:upgrade, m.identity, m.note})
  end

  message AccountSetDisplayName, :client_friendship_account_set_public_display_name, ClientFriendship do
    Friends.account(player.character_id, {:set_display_name, m.text})
  end

  message AccountSetPublicNote, :client_friendship_account_set_public_note, ClientFriendship do
    Friends.account(player.character_id, {:set_public_note, m.text})
  end

  message AccountSetPrivateData, :client_friendship_account_set_private_data, ClientFriendship do
    Friends.account(player.character_id, {:set_private_data, m.account_friend_id, m.text})
  end

  message AccountInviteResponse, :client_friendship_account_invite_response, ClientFriendship do
    Friends.account(player.character_id, {:invite_response, m.invite_id, m.accept})
  end

  message AccountInviteMarkSeen, :client_friendship_account_invite_mark_seen, ClientFriendship do
    Friends.account(player.character_id, {:invite_mark_seen, m.invite_id})
  end

  message AccountRemove, :client_friendship_account_remove, ClientFriendship do
    Friends.account(player.character_id, {:remove, m.account_friend_id})
  end

  ## Chat channels and whispers

  message Whisper, :client_chat_whisper, ClientMessages do
    formats = Social.Text.relay_formats(player.character_id, m.formats, m.message)
    {:reply, Social.Whisper.send_whisper(player, %{m | formats: formats})}
  end

  message Join, :client_chat_join, ClientMessages do
    Chat.join(player.character_id, m.type, m.name, m.password, m.order)
  end

  message Leave, :client_chat_leave, ClientMessages do
    Chat.leave(player.character_id, m.chat_id)
  end

  message List, :client_chat_list, ClientMessages do
    Chat.list(player.character_id, m.chat_id)
  end

  message Kick, :client_chat_kick, ClientMessages do
    Chat.kick(player.character_id, m.chat_id, m.character)
  end

  message Owner, :client_chat_owner, ClientMessages do
    Chat.owner(player.character_id, m.chat_id, m.character)
  end

  message Moderator, :client_chat_moderator, ClientMessages do
    Chat.moderator(player.character_id, m.chat_id, m.character, m.set)
  end

  message Mute, :client_chat_mute, ClientMessages do
    Chat.mute(player.character_id, m.chat_id, m.character, m.set)
  end

  message Password, :client_chat_password, ClientMessages do
    Chat.password(player.character_id, m.chat_id, m.password)
  end

  ## /who and player info

  message WhoRequest, :client_who_request, Who do
    {:reply, [WhoSearch.query(player, m)]}
  end

  message PlayerInfoRequest, :client_player_info_request, PlayerInfo do
    {:reply, [Social.Info.answer(player, m)]}
  end
end
