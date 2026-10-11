defmodule BezgelorWorld.Zone.PlayerQuests do
  @moduledoc """
  The quest side of a player owned by a zone instance (NexusForever
  `Player.QuestManager` and `Player.XpManager`): runs `BezgelorWorld.Quest.QuestLog`
  operations on the player's zone `info` and carries out the resulting events -
  packets, persistence (`BezgelorWorld.Quest.Store`), experience and level ups,
  currency and item rewards.

  Every function takes the player's `info` (from `Zone.Instance` player_info)
  and returns `{info, outbound}`, where outbound is a list of
  `{:player, opcode, payload}` (for the player) and `{:all, opcode, payload}`
  (for everyone in the zone) for the instance to send.
  """

  alias BezgelorProtocol.PacketWriter

  alias BezgelorProtocol.Packets.World.{
    ServerCombatReward,
    ServerEntityStatUpdateInteger
  }

  alias BezgelorWorld.Quest.{Experience, QuestLog, Relations, Store}
  alias BezgelorWorld.Spell.{PlayerProperties, Prerequisite}

  require Logger

  # QuestObjectiveType (NexusForever)
  @kill_creature 2
  @talk_to 3
  @activate_entity 5
  @activate_entity2 9
  @succeed_csi 12
  @activate_target_group_checklist 14
  @activate_target_group 23
  @kill_target_groups 8
  @kill_target_group 16
  @talk_to_target_group 18
  @kill_creature2 46

  @no_item 300

  @doc "ClientQuestAccept location meaning the quest wasn't started from an item."
  def no_item, do: @no_item

  @type outbound :: [{:player | :all, atom(), binary()}]

  @doc "The quest log for a character entering a zone, from the store."
  @spec load(map()) :: QuestLog.t()
  def load(%{id: id}) when is_integer(id), do: id |> Store.impl().load() |> QuestLog.new()
  def load(_character), do: QuestLog.new()

  @doc """
  ClientQuestAccept. `ctx` has `:visible_creatures` (creature ids the player can
  see) and `:unit` (the player as a spell unit, for Prerequisite.tbl checks).
  """
  @spec accept(map(), non_neg_integer(), non_neg_integer(), map()) :: {map(), outbound()}
  def accept(info, quest_id, location, ctx) do
    # TODO(inventory): a quest started from an item (location != 300) needs the
    # item's Quest2IdActivation; without inventory access it's checked like a
    # quest giver quest.
    if location != @no_item,
      do:
        Logger.debug("[Quest] #{quest_id} accepted from item location #{location} (not checked)")

    run(info, :accept, quest_id, QuestLog.accept(log(info), quest_id, check_ctx(info, ctx)))
  end

  @doc "ClientQuestAbandon."
  @spec abandon(map(), non_neg_integer()) :: {map(), outbound()}
  def abandon(info, quest_id),
    do: run(info, :abandon, quest_id, QuestLog.abandon(log(info), quest_id))

  @doc "ClientQuestComplete (`ctx` as for `accept/4`)."
  @spec complete(map(), non_neg_integer(), non_neg_integer(), boolean(), map()) ::
          {map(), outbound()}
  def complete(info, quest_id, reward, communicator, ctx) do
    result = QuestLog.complete(log(info), quest_id, reward, communicator, check_ctx(info, ctx))
    run(info, :complete, quest_id, result)
  end

  @doc "ClientQuestSetTracked."
  @spec track(map(), non_neg_integer(), boolean()) :: {map(), outbound()}
  def track(info, quest_id, tracked),
    do: run(info, :track, quest_id, QuestLog.track(log(info), quest_id, tracked))

  @doc "Progress objectives of QuestObjectiveType `type` with `data`."
  @spec objective(map(), non_neg_integer(), non_neg_integer(), non_neg_integer()) ::
          {map(), outbound()}
  def objective(info, type, data, progress \\ 1),
    do: run(info, :objective, type, QuestLog.objective_update(log(info), type, data, progress))

  @doc """
  The player killed (got credit for) creature `creature_id` (NexusForever
  `UnitEntity.RewardKiller`): KillCreature, KillCreature2, and KillTargetGroup /
  KillTargetGroups for each target group the creature is in.
  """
  @spec creature_killed(map(), non_neg_integer()) :: {map(), outbound()}
  def creature_killed(info, creature_id) do
    updates =
      [{@kill_creature, creature_id}, {@kill_creature2, creature_id}] ++
        Enum.flat_map(Relations.target_groups(creature_id), fn group ->
          [{@kill_target_group, group}, {@kill_target_groups, group}]
        end)

    objectives(info, updates)
  end

  @doc """
  The player interacted with a visible creature (NexusForever
  `ClientEntityInteractionHandler`): ActivateEntity, TalkTo, and
  TalkToTargetGroup for each target group the creature is in.
  """
  @spec interacted(map(), non_neg_integer()) :: {map(), outbound()}
  def interacted(info, creature_id) do
    updates =
      [{@activate_entity, creature_id}, {@talk_to, creature_id}] ++
        Enum.map(Relations.target_groups(creature_id), &{@talk_to_target_group, &1})

    objectives(info, updates)
  end

  @doc """
  The player activated (used) a visible creature, e.g. freed a Trapped
  Survivor (ClientActivateUnitCast). NexusForever's ClientActivateUnitCastHandler
  updates ActivateEntity and ActivateTargetGroup; this adds ActivateEntity2,
  SucceedCSI ("interacting with object after succeeding a ClientSideInteraction
  event", data = the creature, the second most common objective type, which
  NexusForever never updates) and ActivateTargetGroupChecklist, all naming the
  activated creature or its target groups.
  """
  @spec activated(map(), non_neg_integer()) :: {map(), outbound()}
  def activated(info, creature_id) do
    updates =
      [{@activate_entity, creature_id}, {@activate_entity2, creature_id}, {@succeed_csi, creature_id}] ++
        Enum.flat_map(Relations.target_groups(creature_id), fn group ->
          [{@activate_target_group, group}, {@activate_target_group_checklist, group}]
        end)

    objectives(info, updates)
  end

  defp objectives(info, updates) do
    Enum.reduce(updates, {info, []}, fn {type, data}, {info, out} ->
      {info, more} = objective(info, type, data, 1)
      {info, out ++ more}
    end)
  end

  @doc "Grant experience (NexusForever `XpManager.GrantXp`), with level ups."
  @spec grant_xp(map(), non_neg_integer(), non_neg_integer()) :: {map(), outbound()}
  def grant_xp(info, amount, reason) do
    character = info.character
    level = Map.get(character, :level) || 1
    total = Map.get(character, :total_xp) || 0

    rest_pool = Map.get(character, :rest_bonus_xp) || 0

    case Experience.grant(level, total, amount, reason, rest_pool) do
      %{packet: nil} ->
        {info, []}

      %{packet: packet, level: new_level, total_xp: new_total, levels_gained: levels, rest_used: used} ->
        character =
          character
          |> Map.put(:level, new_level)
          |> Map.put(:total_xp, new_total)
          |> Map.put(:rest_bonus_xp, rest_pool - used)

        info = %{info | character: character}

        if is_integer(Map.get(character, :id)),
          do: Store.impl().save_experience(character.id, new_total, new_level, rest_pool - used)

        {info, level_out} = levels_gained(info, levels)
        {info, [player(packet) | level_out]}
    end
  end

  # NexusForever GrantLevel: Stat Level to everyone who sees the player, and the
  # player's properties recalculated for the new level.
  defp levels_gained(info, []), do: {info, []}

  defp levels_gained(info, levels) do
    level = List.last(levels)
    guid = Map.get(info, :guid, 0)

    info =
      if Map.has_key?(info, :properties),
        do: %{info | properties: PlayerProperties.for_character(info.character)},
        else: info

    # TODO: ServerEntityPropertiesUpdate for the recalculated properties, and
    # SpellManager.GrantSpells (new abilities for the level) - both need packets
    # and the Ability inventory that aren't ported yet.
    Logger.info("[Quest] Character #{Map.get(info.character, :id)} reached level #{level}")

    stat =
      for l <- levels do
        all(%ServerEntityStatUpdateInteger{
          unit_id: guid,
          stat: ServerEntityStatUpdateInteger.stat_level(),
          value: l
        })
      end

    {info, stat}
  end

  # ---------------------------------------------------------------------------

  defp log(info), do: Map.get(info, :quests) || QuestLog.new()

  defp check_ctx(info, ctx) do
    character = info.character
    unit = Map.get(ctx, :unit, %{})

    %{
      visible_creatures: MapSet.new(Map.get(ctx, :visible_creatures, [])),
      level: Map.get(character, :level) || 1,
      race: Map.get(character, :race),
      class: Map.get(character, :class),
      faction: Map.get(character, :faction_id),
      meets_prerequisite: &Prerequisite.met?(&1, unit),
      item: nil,
      # Accepted from another player's share (no quest giver needed).
      shared: Map.get(ctx, :shared, false),
      now: DateTime.utc_now()
    }
  end

  defp run(info, op, id, {:error, reason}) do
    # NexusForever raises a QuestException: nothing is sent back.
    Logger.info(
      "[Quest] Character #{Map.get(info.character, :id)} #{op} #{id} refused: #{inspect(reason)}"
    )

    {info, []}
  end

  defp run(info, _op, _id, {:ok, log, events}) do
    info = Map.put(info, :quests, log)

    Enum.reduce(events, {info, []}, fn event, {info, out} ->
      {info, more} = perform(info, event)
      {info, out ++ more}
    end)
  end

  defp perform(info, {:send, packet}), do: {info, [player(packet)]}

  defp perform(info, {:save, quest}), do: store(info, &Store.impl().save_quest(&1, quest))

  defp perform(info, {:delete, quest_id}),
    do: store(info, &Store.impl().delete_quest(&1, quest_id))

  defp perform(info, {:complete, quest}), do: store(info, &Store.impl().complete_quest(&1, quest))

  defp perform(info, {:xp, amount, reason}), do: grant_xp(info, amount, reason)

  defp perform(info, {:currency, currency_type, amount}) do
    case character_id(info) do
      nil ->
        {info, []}

      id ->
        case Store.impl().add_currency(id, currency_type, amount) do
          {:ok, total} ->
            {info,
             [
               player(%ServerCombatReward{
                 stat: ServerCombatReward.currency_stat(currency_type),
                 new_value: total
               })
             ]}

          {:error, reason} ->
            Logger.warning(
              "[Quest] Currency #{currency_type} x#{amount} not added: #{inspect(reason)}"
            )

            {info, []}
        end
    end
  end

  defp perform(info, {kind, item_id, count}) when kind in [:item, :push_item, :take_item] do
    packets = BezgelorWorld.Quest.ItemRewards.handle(kind, character_id(info), item_id, count)
    {info, Enum.map(packets, &player/1)}
  end

  defp perform(info, {:unhandled_reward, type, reward_id}) do
    Logger.warning("[Quest] Unhandled quest reward type #{type} (Quest2Reward #{reward_id})")
    {info, []}
  end

  defp store(info, fun) do
    if id = character_id(info), do: fun.(id)
    {info, []}
  end

  defp character_id(info) do
    case Map.get(info.character, :id) do
      id when is_integer(id) -> id
      _ -> nil
    end
  end

  defp player(%module{} = packet), do: {:player, module.opcode(), encode(packet)}
  defp all(%module{} = packet), do: {:all, module.opcode(), encode(packet)}

  defp encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end
end
