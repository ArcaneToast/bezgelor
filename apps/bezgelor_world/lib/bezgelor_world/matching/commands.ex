defmodule BezgelorWorld.Matching.Commands do
  @moduledoc """
  GM chat commands for the group finder, `/c matching ...` (dev and GMs; the
  client's own window does the same with messages):

    * `/c matching status` - your queues, proposal, match and the queue totals
    * `/c matching queue <mapId> [group] [solo]` - queue for a MatchingGameMap
      (`group`: as your whole group; `solo`: the "don't find others" option,
      an instant team of just you or your group)
    * `/c matching random <matchType> [group] [veteran]` - the random queue of a match type (8 = expedition)
    * `/c matching maps [matchType]` - the maps the server can run
    * `/c matching role <tank|healer|dps> ...` - answer a role check
    * `/c matching accept` / `/c matching decline` - answer a match proposal
    * `/c matching leave` - leave every queue
    * `/c matching exit` - leave your match (as the client's Leave button)
    * `/c matching enter` - teleport (back) into your match
    * `/c matching force <mapId> [fast] [name ...]` - start a match for you, your group and the
      named online characters in a map now. For a battleground the players take the
      two sides in turn (you first, Red), whatever their faction, so
      `/c matching force 27 fast Tester2` starts a 1v1 in Walatiki Temple (and
      `/c matching force 46 fast Tester2` a 1v1 in the Slaughterdome); `fast` shortens
      the preparation to 10 seconds, the match to 10 minutes and the respawn wave to 10 s
      (an arena: each team gets 2 respawns, 3 seconds apart)
    * `/c matching close` - close your match: everyone leaves

  Run in the player's connection; return `{packets, state}`.
  """

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.Chat.ServerChat
  alias BezgelorWorld.{Group, Matching}
  alias BezgelorWorld.Matching.{Data, Manager, Roles, Rules}

  require Logger

  @usage "Usage: /c matching status | queue <mapId> [group] [solo] | random <matchType> [group] [veteran] | maps [matchType] | " <>
           "role <tank|healer|dps> | accept | decline | leave | exit | enter | force <mapId> [fast] [name ...] | close"

  def run(["status"], state) do
    cid = state.session_data[:character_id]
    snap = Manager.snapshot()

    case snap do
      %{} ->
        mine = for e <- snap.entries, Enum.any?(e.members, &(&1.cid == cid)), do: "queued #{e.match_type} maps #{inspect(e.map_ids)} waited #{div(e.waited_ms, 1000)}s"
        props = for p <- snap.proposals, Map.has_key?(p.responses, cid), do: "proposal #{p.id}: #{inspect(p.responses)}"
        matches = for m <- snap.matches, Map.has_key?(m.members, cid), do: "match #{m.id} #{m.map_name} #{m.status} instance #{inspect(m.instance)}"
        totals = "queue totals #{inspect(snap.stats)}"
        reply(state, Enum.join((if mine ++ props ++ matches == [], do: ["nothing for you"], else: mine ++ props ++ matches) ++ [totals], "\n"))

      _ ->
        reply(state, "The group finder is not running.")
    end
  end

  def run(["queue", map | rest], state) do
    with {map_id, ""} <- Integer.parse(map),
         %{} = info <- Data.map(map_id) do
      flags = if "solo" in rest, do: Rules.flag(:solo_match), else: 0

      msg = %{
        match_type: info.match_type,
        map_ids: [map_id],
        matching_game_type_id: 0,
        queue_flags: flags,
        roles: default_roles(state),
        prime_level: 0
      }

      Matching.queue(state, msg, kind: :maps, party?: "group" in rest)
      reply(state, "Queued for #{info.name} (#{map_id})#{if "group" in rest, do: " as a group"}#{if "solo" in rest, do: ", solo"}.")
    else
      _ -> reply(state, "No such matching map. " <> @usage)
    end
  end

  def run(["random", match_type | rest], state) do
    case Integer.parse(match_type) do
      {mt, ""} ->
        flags = if "veteran" in rest, do: Rules.flag(:veteran), else: 0
        msg = %{match_type: mt, queue_flags: flags, roles: default_roles(state)}
        Matching.queue(state, msg, kind: :random, party?: "group" in rest)
        reply(state, "Queued for the random #{Rules.match_type_name(mt)} queue.")

      _ ->
        reply(state, @usage)
    end
  end

  def run(["maps"], state), do: run(["maps", "all"], state)

  def run(["maps", which], state) do
    maps =
      case Integer.parse(which) do
        {mt, ""} -> Data.maps_for_match_type(mt)
        _ -> Data.maps()
      end

    lines =
      for m <- maps do
        "#{m.id} #{Rules.match_type_name(m.match_type)} #{m.name} lv #{m.min_level}-#{m.max_level} x#{m.team_size} #{if Data.available?(m), do: "available", else: "not available"}"
      end

    reply(state, Enum.join(Enum.take(lines, 40), "\n"))
  end

  def run(["role" | names], state) do
    roles = names |> Enum.map(&role_atom/1) |> Roles.mask()
    if roles == 0, do: reply(state, @usage), else: answer_role(state, roles)
  end

  def run(["accept"], state), do: ready(state, true)
  def run(["decline"], state), do: ready(state, false)

  def run(["leave"], state) do
    Matching.leave_queue(state, :all)
    reply(state, "Left every queue.")
  end

  def run(["exit"], state) do
    Matching.leave_match(state)
    reply(state, "Leaving your match.")
  end

  def run(["enter"], state) do
    Matching.transfer_into(state)
    reply(state, "Entering your match.")
  end

  def run(["force", map | args], state) do
    cid = state.session_data[:character_id]
    {fast, names} = Enum.split_with(args, &(&1 == "fast"))
    with {map_id, ""} <- Integer.parse(map) do
      arena? = match?(%{rules: 2}, Data.map(map_id))

      opts =
        cond do
          fast == [] -> []
          arena? -> [prep_ms: 10_000, match_ms: 600_000, pool: 2, respawn_ms: 3_000]
          true -> [prep_ms: 10_000, match_ms: 600_000, wave_ms: 10_000]
        end

      named = for name <- names, {_account, %{character_id: id}} <- [BezgelorWorld.WorldManager.find_session_by_name(name)], do: id

      cids =
        case Group.Manager.group_info(cid) do
          %{members: members} -> Enum.map(members, & &1.cid)
          _ -> [cid]
        end
        |> Kernel.++(named)
        |> Enum.uniq()
        |> then(&[cid | List.delete(&1, cid)])

      Logger.info("[Matching] GM #{state.session_data[:character_name]} forces a match in map #{map_id} for #{inspect(cids)}")

      case Manager.force_match(cids, map_id, opts) do
        :ok -> reply(state, "Match started in map #{map_id}.")
        {:error, reason} -> reply(state, "Can't start a match: #{inspect(reason)}")
      end
    else
      _ -> reply(state, @usage)
    end
  end

  def run(["close"], state) do
    cid = state.session_data[:character_id]

    case Manager.state() do
      %{matches: matches} ->
        case Enum.find(Map.values(matches), &Map.has_key?(&1.members, cid)) do
          nil -> reply(state, "You are not in a match.")
          m -> Manager.force_close(m.id); reply(state, "Closing match #{m.id}.")
        end

      _ ->
        reply(state, "The group finder is not running.")
    end
  end

  def run(_args, state), do: reply(state, @usage)

  defp ready(state, accept?) do
    Matching.ready_response(state, %{accept: accept?})
    reply(state, if(accept?, do: "Accepted.", else: "Declined."))
  end

  defp answer_role(state, roles) do
    Matching.role_check_response(state, %{roles: roles, response: true})
    reply(state, "Role answered.")
  end

  defp role_atom("tank"), do: :tank
  defp role_atom("healer"), do: :healer
  defp role_atom("dps"), do: :dps
  defp role_atom(_), do: :none

  defp default_roles(state) do
    class = get_in(state.session_data, [:character, Access.key(:class)])
    Roles.eligible(class)
  end

  defp reply(state, text), do: {[{:server_chat, encode(ServerChat.system(text))}], state}

  defp encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end
end
