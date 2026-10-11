defmodule BezgelorWorld.Social.Info do
  @moduledoc """
  ClientPlayerInfoRequest: who is this character (NexusForever's CharacterServer
  `PlayerInfoRequestHandler` and the world server's `PlayerInfoResponseHandler`).

  The friends list, the group frame, mail, the loot and bank logs and the
  maker line on items know characters only by id and ask for their names. The
  answer is the basic response (name, faction) for the default, social, loot,
  bank-log, maker and pvp requests and the full one (also path, class, level
  and when the character was last online) for the friend, rival and
  neighbour requests. "Online" is "no last-online time" (the FriendsList addon
  tests `fLastOnline == 0`).

  Designed: a character that made itself invisible (`Social.Friends`, account
  presence) is answered as offline unless the asker is on the same account or
  a friend of it. The last-online time is days since, positive and never 0
  (NexusForever sends the negative number; the addon's formatter shows
  anything negative as "1 minute").
  """

  alias BezgelorDb.Friendships
  alias BezgelorProtocol.Packets.World.PlayerInfo
  alias BezgelorWorld.Social
  alias BezgelorWorld.Social.{Friends, Presence}
  alias BezgelorWorld.Social.Friends.Core

  @not_found 1

  @doc "The answer packet for `request` (`%{type, identity}`) from `asker` (a Presence record)."
  @spec answer(map(), map()) :: struct()
  def answer(asker, %{type: type, identity: {_realm, id}}) do
    info = lookup(asker, id)

    if type in PlayerInfo.basic_types() do
      basic(id, info)
    else
      full(id, info)
    end
  end

  defp lookup(asker, id) do
    case Presence.get(id) do
      %{} = record ->
        if visible?(record, asker) do
          %{
            name: record.name,
            faction: record.faction,
            path: record.path,
            class: record.class,
            level: record.level,
            last_online_days: nil
          }
        else
          offline(Friendships.character(id))
        end

      nil ->
        offline(Friendships.character(id))
    end
  end

  defp visible?(%{presence: 3} = record, asker),
    do: record.account_id == asker.account_id or Friends.friend?(record.character_id, asker.character_id)

  defp visible?(_record, _asker), do: true

  defp offline(nil), do: nil

  defp offline(character) do
    %{
      name: character.name,
      faction: character.faction_id,
      path: character.active_path || 0,
      class: character.class,
      level: character.level,
      last_online_days: Core.days_offline(character.last_online, DateTime.utc_now())
    }
  end

  defp basic(id, nil), do: %PlayerInfo.Basic{result: @not_found, identity: Social.identity(id)}

  defp basic(id, info),
    do: %PlayerInfo.Basic{identity: Social.identity(id), name: info.name, faction: info.faction}

  defp full(id, nil), do: %PlayerInfo.Full{result: @not_found, identity: Social.identity(id)}

  defp full(id, info) do
    %PlayerInfo.Full{
      identity: Social.identity(id),
      name: info.name,
      faction: info.faction,
      path: info.path,
      class: info.class,
      level: info.level,
      last_online_days: info.last_online_days
    }
  end
end
