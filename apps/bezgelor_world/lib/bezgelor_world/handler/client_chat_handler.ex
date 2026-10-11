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
  alias BezgelorProtocol.Packets.World.ServerCombatReward
  alias BezgelorWorld.Zone.Instance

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

  # ChatChannelType: Say 4, Yell 5, Emote 8 are local (NexusForever
  # GlobalChatManager: players within 155 units), Zone 9 reaches the zone.
  @local_channels [4, 5, 8]
  @zone_channel 9

  defp handle_chat(%ClientChat{channel_type: channel} = chat, state)
       when channel in [@zone_channel | @local_channels] do
    session = state.session_data

    with world_id when not is_nil(world_id) <- session[:world_id],
         guid when not is_nil(guid) <- session[:entity_guid] do
      Instance.chat(
        {world_id, session[:instance_id] || 1},
        guid,
        channel,
        session[:character_name] || "",
        chat.message
      )
    end

    accept =
      encode(%ServerChatAccept{
        chat_message_id: chat.chat_message_id || 0,
        sender_name: session[:character_name] || "",
        unit_id: session[:entity_guid] || 0
      })

    {:reply_multi_world_encrypted, [{:server_chat_accept, accept}], state}
  end

  # Party 7: the other members of the player's group (NexusForever ChatChannel
  # of type Party; BezgelorWorld.Group.Core.party_chat/5).
  @party_channel 7

  defp handle_chat(%ClientChat{channel_type: @party_channel} = chat, state) do
    session = state.session_data

    with %{id: cid} when is_integer(cid) <- session[:character] do
      BezgelorWorld.Group.Manager.request(:party_chat, [
        cid,
        session[:character_name] || "",
        session[:entity_guid] || 0,
        chat.message
      ])
    end

    accept =
      encode(%ServerChatAccept{
        chat_message_id: chat.chat_message_id || 0,
        sender_name: session[:character_name] || "",
        unit_id: session[:entity_guid] || 0
      })

    {:reply_multi_world_encrypted, [{:server_chat_accept, accept}], state}
  end

  defp handle_chat(%ClientChat{} = chat, state) do
    Logger.debug(
      "Chat not delivered (channel not ported): channel #{chat.channel_type}: #{inspect(chat.message)}"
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
        if allowed?(state), do: teleport(args, state), else: denied(state)

      ["character" | args] ->
        if allowed?(state), do: character(args, state), else: denied(state)

      ["item" | args] ->
        if allowed?(state), do: item(args, state), else: denied(state)

      ["currency" | args] ->
        if allowed?(state), do: currency(args, state), else: denied(state)

      ["mount" | args] ->
        if allowed?(state), do: mount(args, state), else: denied(state)

      ["creature", "attack", id] ->
        if allowed?(state), do: creature_attack(id, state), else: denied(state)

      ["path" | args] ->
        if allowed?(state), do: path(args, state), else: denied(state)

      [category | args] when category in ["achievement", "title", "reputation"] ->
        if allowed?(state),
          do: reply(state, BezgelorWorld.Progress.Commands.run(category, args, state.session_data[:character_id])),
          else: denied(state)

      ["help" | _] ->
        reply(
          state,
          "Commands: !teleport coordinates <x> <y> <z> [world] | !teleport location <id> | " <>
            "!character xp <amount> | !character level <level> | " <>
            "!character resource <vital> <amount> | !item add <id> [quantity] | " <>
            "!currency character add credits <amount> | !path [xp <n> | mission complete <id> | " <>
            "activate <path> | unlock <path>] | !mount unlock|summon <spell4Id> | !mount dismount | " <>
            "!achievement grant|revoke|progress|info | !title add|revoke|set|clear|all|none|list | " <>
            "!reputation add|set|reset|list"
        )

      [] ->
        {[], state}

      [name | _] ->
        reply(state, "Unknown command: #{name}")
    end
  end

  # -- character, item, currency (NexusForever Character/Item/CurrencyCommandCategory)

  # ExpReason.Cheat
  @xp_reason_cheat 1

  defp character(["xp", amount], state) do
    case Integer.parse(amount) do
      {n, ""} when n > 0 ->
        zone_cast(state, &Instance.grant_xp(&1, &2, n, @xp_reason_cheat))
        reply(state, "Granted #{n} experience.")

      _ ->
        reply(state, "Usage: !character xp <amount>")
    end
  end

  # NexusForever sets the level directly; here it grants the experience the
  # level needs, so the level-up path (stats, abilities) runs.
  defp character(["level", level], state) do
    with {n, ""} <- Integer.parse(level),
         min when is_integer(min) <- BezgelorWorld.Quest.Experience.min_xp_for_level(n) do
      zone_cast(state, &Instance.grant_xp_to(&1, &2, min, @xp_reason_cheat))
      reply(state, "Raising your level to #{n}.")
    else
      _ -> reply(state, "Usage: !character level <level> (2-50)")
    end
  end

  # Beyond NexusForever: add to a class resource (Spell.Vital: 6 is Kinetic
  # Energy / Psi Points / Volatility / Actuators, 8 Suit Power, 9 Spell Power,
  # 15 Focus; negative amounts take away), for trying the spenders.
  defp character(["resource", vital, amount], state) do
    with {v, ""} <- Integer.parse(vital),
         {n, ""} <- Integer.parse(amount) do
      zone_cast(state, &Instance.change_vital(&1, &2, v, n))
      reply(state, "Resource #{v} changed by #{n}.")
    else
      _ -> reply(state, "Usage: !character resource <vital> <amount>")
    end
  end

  defp character(_args, state),
    do:
      reply(
        state,
        "Usage: !character xp <amount> | !character level <level> | !character resource <vital> <amount>"
      )

  defp item(["add", id | rest], state) do
    with {item_id, ""} <- Integer.parse(id),
         {count, ""} <- Integer.parse(List.first(rest) || "1"),
         true <- count > 0,
         character_id when is_integer(character_id) <- state.session_data[:character_id],
         model = BezgelorWorld.Inventory.load(character_id),
         {:ok, model} <- BezgelorWorld.Inventory.create(model, item_id, count, :player_requested),
         {:ok, packets} <- BezgelorWorld.Inventory.commit(model) do
      zone_cast(state, &Instance.items_changed(&1, &2, [item_id]))

      {Enum.map(packets, &{&1.__struct__.opcode(), encode(&1)}) ++
         system("Added item #{item_id} x#{count}."), state}
    else
      {:error, :item_inventory_full} -> reply(state, "Your inventory is full.")
      _ -> reply(state, "Usage: !item add <itemId> [quantity]")
    end
  rescue
    _ -> reply(state, "Unknown item.")
  end

  defp item(_args, state), do: reply(state, "Usage: !item add <itemId> [quantity]")

  defp currency(["character", "add", type, amount], state) when type in ["credits", "1"] do
    with {n, ""} when n > 0 <- Integer.parse(amount),
         character_id when is_integer(character_id) <- state.session_data[:character_id],
         {:ok, currency} <- BezgelorDb.Inventory.modify_currency(character_id, :gold, n) do
      update = ServerCombatReward.currency(1, currency.gold)
      {[{:server_combat_reward, encode(update)}] ++ system("Added #{n} credits."), state}
    else
      _ -> reply(state, "Usage: !currency character add credits <amount>")
    end
  end

  defp currency(_args, state), do: reply(state, "Usage: !currency character add credits <amount>")

  # Mounts (no NexusForever command): unlock a mount spell as its UnlockMount
  # item would, cast it, or get off. E.g. 2823 "[PMOUNT] Summon Spell - Ground
  # Mount - Equivar".
  @summon_mount_effect 0x24

  defp mount([action, id], state) when action in ["unlock", "summon"] do
    with {spell4_id, ""} <- Integer.parse(id),
         true <- mount_spell?(spell4_id) do
      case action do
        "unlock" ->
          zone_cast(state, &Instance.unlock_mount(&1, &2, spell4_id))
          reply(state, "Unlocking mount spell #{spell4_id}.")

        "summon" ->
          zone_cast(state, &Instance.cast_spell(&1, &2, %{spell4_id: spell4_id}))
          reply(state, "Summoning mount spell #{spell4_id}.")
      end
    else
      _ -> reply(state, "#{id} isn't a mount spell (a Spell4 with a SummonMount effect, e.g. 2823).")
    end
  end

  defp mount(["dismount"], state) do
    zone_cast(state, &Instance.dismount(&1, &2))
    reply(state, "Dismounting.")
  end

  defp mount(_args, state),
    do: reply(state, "Usage: !mount unlock <spell4Id> | !mount summon <spell4Id> | !mount dismount")

  defp mount_spell?(spell4_id) do
    spell4_id
    |> BezgelorData.Store.get_spell4_effects()
    |> Enum.any?(&(Map.get(&1, :effectType) == @summon_mount_effect))
  end

  # Testing aid for creature attack animations (issue #62): the targeted
  # creature attacks with this spell from now on; 0 restores its own.
  defp creature_attack(id, state) do
    case Integer.parse(id) do
      {spell4_id, ""} when spell4_id >= 0 ->
        zone_cast(state, &Instance.set_creature_attack(&1, &2, spell4_id))
        reply(state, "Your target now attacks with spell #{spell4_id} (0 = its own).")

      _ ->
        reply(state, "Usage: !creature attack <spell4Id> (on your target; 0 restores it)")
    end
  end

  # -- path (NexusForever PathCommandCategory, plus mission completion) ---------

  @path_usage "Usage: !path | !path xp <amount> | !path mission complete <missionId> | " <>
                "!path activate <path> | !path unlock <path> (path: soldier, settler, scientist, explorer or 0-3)"

  defp path([], state), do: path(["info"], state)

  defp path(["info"], state) do
    zone_cast(state, &Instance.path(&1, &2, :describe))
    {[], state}
  end

  defp path(["xp", amount], state) do
    case Integer.parse(amount) do
      {n, ""} when n > 0 ->
        zone_cast(state, &Instance.path(&1, &2, {:add_xp, n}))
        reply(state, "Granted #{n} path experience.")

      _ ->
        reply(state, @path_usage)
    end
  end

  defp path(["mission", "complete", id], state) do
    case Integer.parse(id) do
      {n, ""} when n > 0 ->
        zone_cast(state, &Instance.path(&1, &2, {:complete_mission, n}))
        reply(state, "Completing path mission #{n}.")

      _ ->
        reply(state, @path_usage)
    end
  end

  defp path([action, name], state) when action in ["activate", "unlock"] do
    case path_id(name) do
      nil ->
        reply(state, @path_usage)

      path ->
        request = if action == "activate", do: {:force_change, path}, else: {:force_unlock, path}
        zone_cast(state, &Instance.path(&1, &2, request))
        {[], state}
    end
  end

  defp path(_args, state), do: reply(state, @path_usage)

  defp path_id(name) do
    case String.downcase(name) do
      n when n in ["0", "soldier"] -> 0
      n when n in ["1", "settler"] -> 1
      n when n in ["2", "scientist"] -> 2
      n when n in ["3", "explorer"] -> 3
      _ -> nil
    end
  end

  defp zone_cast(state, fun) do
    with world_id when not is_nil(world_id) <- state.session_data[:world_id],
         guid when not is_nil(guid) <- state.session_data[:entity_guid] do
      fun.({world_id, state.session_data[:instance_id] || 1}, guid)
    end
  end

  defp denied(state), do: reply(state, "You don't have permission to use this command.")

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
        {packets ++ system("You have a pending teleport! Please wait to use this command."),
         state}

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
