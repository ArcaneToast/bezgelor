defmodule BezgelorWorld.Quest.QuestLog do
  @moduledoc """
  A player's quests, ported from NexusForever `QuestManager`, `Quest` and
  `QuestObjective`. Pure: every operation returns the new log and a list of
  events for the owner (the zone instance, see `BezgelorWorld.Zone.PlayerQuests`)
  to carry out, in order:

    * `{:send, packet}` - a packet struct for the player
    * `{:save, quest}` / `{:delete, quest_id}` / `{:complete, quest}` - persistence
    * `{:xp, amount, reason}` - grant experience (ExpReason)
    * `{:currency, currency_type, amount}` - add currency (CurrencyType, 1 = Credits)
    * `{:item, item_id, count}` - reward an item
    * `{:push_item, item_id, count}` / `{:take_item, item_id, count}` - quest items
      given on accept and reclaimed on completion

  Failures that NexusForever raises as `QuestException` (a client that can only
  get there by cheating, so nothing is sent back) are `{:error, reason}`.

  ## Deviations from NexusForever

    * Dynamic (per mille) kill objectives complete on the `count`-th kill.
      NexusForever adds `(uint)(1/count * 1000)` per kill, which never reaches
      1000 when 1000 isn't a multiple of `count` (3 kills: 333, 666, 999).
    * A quest without objectives is Achieved as soon as it's accepted.
      NexusForever accepts it and achieves it on the player's next objective
      event of any kind.
    * Communicator messages aren't ported: a quest can't be accepted without a
      visible quest giver, and abandoned quests never fall back to Mentioned.
    * Quest timers (MaxTimeAllowedMS) aren't run.
  """

  import Bitwise

  alias BezgelorProtocol.Packets.World.{
    ServerQuestList,
    ServerQuestObjectiveUpdate,
    ServerQuestStateChange
  }

  alias BezgelorWorld.Quest.{Info, Relations}
  alias BezgelorData.Store

  # QuestState
  @accepted 1
  @achieved 2
  @completed 3
  @botched 4
  @mentioned 5
  @abandoned 6
  @ignored 7

  # QuestStateFlags
  @tracked 0x02

  # Faction
  @dominion 166
  @exile 167

  # ExpReason / CurrencyType / QuestRewardType
  @exp_reason_quest 3
  @currency_credits 1
  @reward_item 1
  @reward_money 3

  @active_states [@accepted, @achieved]
  @inactive_states [@botched, @mentioned, @ignored]

  @type quest :: %{
          id: non_neg_integer(),
          state: non_neg_integer(),
          flags: non_neg_integer(),
          objectives: [non_neg_integer()],
          reset: DateTime.t() | nil
        }

  @type t :: %__MODULE__{quests: %{non_neg_integer() => quest()}}

  defstruct quests: %{}

  @type event :: tuple()
  @type result :: {:ok, t(), [event()]} | {:error, atom()}

  @doc "QuestState values, by name."
  def state(:accepted), do: @accepted
  def state(:achieved), do: @achieved
  def state(:completed), do: @completed
  def state(:botched), do: @botched
  def state(:mentioned), do: @mentioned
  def state(:abandoned), do: @abandoned
  def state(:ignored), do: @ignored

  @doc "QuestStateFlags Tracked."
  def tracked_flag, do: @tracked

  @doc """
  Build a log from persisted quests (see `BezgelorWorld.Quest.Store`). Quests
  whose Quest2 entry no longer exists are dropped, like NexusForever.
  """
  @spec new([quest()]) :: t()
  def new(quests \\ []) do
    quests =
      for %{id: id} = quest <- quests, {:ok, info} <- [Info.get(id)], into: %{} do
        count = length(info.objectives)

        objectives =
          quest
          |> Map.get(:objectives, [])
          |> Enum.take(count)
          |> then(&(&1 ++ List.duplicate(0, count - length(&1))))

        {id,
         %{
           id: id,
           state: quest.state,
           flags: Map.get(quest, :flags, 0),
           objectives: objectives,
           reset: Map.get(quest, :reset)
         }}
      end

    %__MODULE__{quests: quests}
  end

  @doc "A quest's state, or nil."
  @spec quest_state(t(), non_neg_integer()) :: non_neg_integer() | nil
  def quest_state(%__MODULE__{quests: quests}, quest_id) do
    case Map.get(quests, quest_id) do
      nil -> nil
      quest -> quest.state
    end
  end

  @doc "Active (Accepted or Achieved) quests."
  def active(%__MODULE__{quests: quests}),
    do: quests |> Map.values() |> Enum.filter(&(&1.state in @active_states))

  # ---------------------------------------------------------------------------
  # Accept (QuestManager.QuestAdd)
  # ---------------------------------------------------------------------------

  @doc """
  Accept a quest (NexusForever `QuestAdd(questId, item)`).

  `ctx`:
    * `:visible_creatures` - creature ids the player can see (quest givers)
    * `:level`, `:race`, `:class`, `:faction` - the player
    * `:meets_prerequisite` - `fn prerequisite_id -> boolean end`
    * `:item` - the item the quest was started from (`%{quest2_id_activation: id}`), or nil
    * `:shared` - accepted from another player's share (no quest giver needed)
    * `:now` - `DateTime`
  """
  @spec accept(t(), non_neg_integer(), map()) :: result()
  def accept(log, quest_id, ctx) do
    with {:ok, info} <- info(quest_id) do
      quest = Map.get(log.quests, quest_id)

      with :ok <- check_not_in_progress(quest),
           :ok <- check_repeatable(quest, info, now(ctx)),
           :ok <- check_starter(info, ctx),
           :ok <- check_prerequisites(log, info, ctx) do
        add(log, info)
      end
    end
  end

  defp check_not_in_progress(%{state: state}) when state in @active_states,
    do: {:error, :already_in_progress}

  defp check_not_in_progress(_), do: :ok

  defp check_repeatable(%{state: @completed} = quest, info, now) do
    cond do
      Info.repeat_period(info) == 0 -> {:error, :already_completed}
      quest.reset != nil and DateTime.compare(now, quest.reset) == :lt -> {:error, :not_reset}
      true -> :ok
    end
  end

  defp check_repeatable(_, _, _), do: :ok

  defp check_starter(info, %{item: %{} = item}) do
    if Map.get(item, :quest2_id_activation) == info.id,
      do: :ok,
      else: {:error, :invalid_item}
  end

  # Shared by another player (BezgelorWorld.Group.QuestShare): no giver needed.
  defp check_starter(_info, %{shared: true}), do: :ok

  # The player must see a quest giver. (Communicator-started quests aren't ported.)
  defp check_starter(info, ctx) do
    visible = Map.get(ctx, :visible_creatures, MapSet.new())

    if Enum.any?(Relations.givers(info.id), &(&1 in visible)),
      do: :ok,
      else: {:error, :no_quest_giver}
  end

  # The client runs the same checks, so failing here means a cheating client and
  # no error is sent (NexusForever MeetsPrerequisites).
  defp check_prerequisites(log, info, ctx) do
    if meets_prerequisites?(log, info, ctx), do: :ok, else: {:error, :prerequisites}
  end

  @doc false
  def meets_prerequisites?(log, info, ctx) do
    faction = Map.get(ctx, :faction)
    faction_enum = Info.field(info, :questPlayerFactionEnum)
    race = Info.field(info, :preq_race)
    class = Info.field(info, :preq_class)

    cond do
      faction_enum == 0 and faction != @exile -> false
      faction_enum == 1 and faction != @dominion -> false
      race != 0 and Map.get(ctx, :race) != race -> false
      class != 0 and Map.get(ctx, :class) != class -> false
      Map.get(ctx, :level, 1) < Info.field(info, :preq_level) -> false
      not prerequisite_quests_met?(log, info) -> false
      not prerequisite_met?(info, ctx) -> false
      not Info.contract?(info) and length(active(log)) > max_active_quests() -> false
      true -> true
    end
  end

  defp prerequisite_quests_met?(_log, %Info{prerequisite_quests: []}), do: true

  defp prerequisite_quests_met?(log, info) do
    completed? = &(quest_state(log, &1) == @completed)

    if (Info.field(info, :preq_flags) &&& 1) != 0,
      do: Enum.any?(info.prerequisite_quests, completed?),
      else: Enum.all?(info.prerequisite_quests, completed?)
  end

  defp prerequisite_met?(info, ctx) do
    case Info.field(info, :prerequisiteId) do
      0 -> true
      id -> Map.get(ctx, :meets_prerequisite, fn _ -> false end).(id)
    end
  end

  # GameFormula 655 (the client also hard codes 40 if it doesn't exist).
  defp max_active_quests do
    case Store.get_game_formula(655) do
      {:ok, %{dataint0: n}} -> n
      _ -> 40
    end
  end

  @doc """
  Add a quest without any checks (NexusForever `QuestAdd(info)`): push its
  items, track it and set it Accepted.
  """
  @spec add(t(), Info.t()) :: {:ok, t(), [event()]}
  def add(log, %Info{} = info) do
    # TODO(inventory): NexusForever refuses with GenericError ItemInventoryFull
    # when there's no room for the pushed items; the inventory isn't visible here.
    pushed = for {item_id, count} <- Info.pushed_items(info), do: {:push_item, item_id, count}

    previous = Map.get(log.quests, info.id)

    quest = %{
      id: info.id,
      state: @accepted,
      flags: if(previous, do: previous.flags, else: 0) ||| @tracked,
      objectives: List.duplicate(0, length(info.objectives)),
      reset: nil
    }

    events = pushed ++ [state_change(quest)]

    # Deviation: a quest without objectives is Achieved straight away.
    {quest, events} =
      if info.objectives == [] do
        quest = %{quest | state: @achieved}
        {quest, events ++ [state_change(quest)]}
      else
        {quest, events}
      end

    {:ok, put_quest(log, quest), events ++ [{:save, quest}]}
  end

  # ---------------------------------------------------------------------------
  # Objectives (QuestManager.ObjectiveUpdate / Quest.ObjectiveUpdate)
  # ---------------------------------------------------------------------------

  @doc """
  Progress every active quest objective of QuestObjectiveType `type` whose data
  is `data` by `progress`.
  """
  @spec objective_update(t(), non_neg_integer(), non_neg_integer(), non_neg_integer()) ::
          {:ok, t(), [event()]}
  def objective_update(log, type, data, progress) do
    log
    |> active()
    |> Enum.sort_by(& &1.id)
    |> Enum.reduce({log, []}, fn quest, {log, events} ->
      case Info.get(quest.id) do
        {:ok, info} ->
          {quest, new_events} = quest_objective_update(quest, info, type, data, progress)
          {put_quest(log, quest), events ++ new_events}

        :error ->
          {log, events}
      end
    end)
    |> then(fn {log, events} -> {:ok, log, events} end)
  end

  defp quest_objective_update(%{state: @accepted} = quest, info, type, data, progress) do
    objectives = Enum.with_index(info.objectives)

    # Reverse index order, so that sequential steps aren't completed by the same action.
    matching =
      objectives
      |> Enum.filter(fn {o, _i} -> o.type == type and o.data == data end)
      |> Enum.sort_by(fn {_o, i} -> i end, :desc)

    {quest, events} =
      Enum.reduce(matching, {quest, []}, fn {objective, index}, {quest, events} ->
        current = Enum.at(quest.objectives, index)

        if complete?(objective, current) or not can_update?(quest, info, objective, index) do
          {quest, events}
        else
          new = apply_progress(objective, current, progress)
          quest = %{quest | objectives: List.replace_at(quest.objectives, index, new)}

          if new != current,
            do: {quest, events ++ [objective_packet(quest, index, new)]},
            else: {quest, events}
        end
      end)

    {quest, events} = complete_optional_objectives(quest, info, events)

    {quest, events} =
      if all_complete?(quest, info) do
        quest = %{quest | state: @achieved}
        {quest, events ++ [state_change(quest)]}
      else
        {quest, events}
      end

    if events == [], do: {quest, []}, else: {quest, events ++ [{:save, quest}]}
  end

  # Achieved quests don't progress.
  defp quest_objective_update(quest, _info, _type, _data, _progress), do: {quest, []}

  defp can_update?(quest, info, objective, index) do
    if Info.sequential?(objective) do
      info.objectives
      |> Enum.take(index)
      |> Enum.with_index()
      |> Enum.all?(fn {o, i} -> complete?(o, Enum.at(quest.objectives, i)) end)
    else
      true
    end
  end

  # When every required objective is done, the optional ones are completed too.
  defp complete_optional_objectives(quest, info, events) do
    required_done? =
      info.objectives
      |> Enum.with_index()
      |> Enum.reject(fn {o, _} -> Info.optional?(o) end)
      |> Enum.all?(fn {o, i} -> complete?(o, Enum.at(quest.objectives, i)) end)

    if required_done? do
      info.objectives
      |> Enum.with_index()
      |> Enum.reduce({quest, events}, fn {o, i}, {quest, events} ->
        if Info.optional?(o) and not complete?(o, Enum.at(quest.objectives, i)) do
          max = Info.max_progress(o)
          quest = %{quest | objectives: List.replace_at(quest.objectives, i, max)}
          {quest, events ++ [objective_packet(quest, i, max)]}
        else
          {quest, events}
        end
      end)
    else
      {quest, events}
    end
  end

  defp all_complete?(quest, info) do
    info.objectives
    |> Enum.with_index()
    |> Enum.all?(fn {o, i} -> complete?(o, Enum.at(quest.objectives, i)) end)
  end

  defp complete?(objective, progress), do: progress >= Info.max_progress(objective)

  # Dynamic objectives are per mille of `count` (see the moduledoc deviation).
  defp apply_progress(objective, current, update) do
    if Info.dynamic?(objective) do
      count = objective.count
      done = div(current * count + 500, 1000) + update
      if done >= count, do: 1000, else: div(done * 1000, count)
    else
      min(current + update, objective.count)
    end
  end

  # ---------------------------------------------------------------------------
  # Abandon (QuestManager.QuestAbandon)
  # ---------------------------------------------------------------------------

  @doc "Abandon an active or failed quest."
  @spec abandon(t(), non_neg_integer()) :: result()
  def abandon(log, quest_id) do
    with {:ok, info} <- info(quest_id) do
      case Map.get(log.quests, quest_id) do
        %{state: state} = quest when state in @active_states or state in @inactive_states ->
          if can_abandon?(quest, info) do
            quest = %{
              quest
              | state: @abandoned,
                objectives: Enum.map(quest.objectives, fn _ -> 0 end)
            }

            {:ok, %{log | quests: Map.delete(log.quests, quest_id)},
             [state_change(quest), {:delete, quest_id}]}
          else
            {:error, :cannot_abandon}
          end

        _ ->
          {:error, :not_found}
      end
    end
  end

  defp can_abandon?(quest, info) do
    cond do
      quest.state != @botched and Info.cannot_abandon?(info) -> false
      quest.state == @achieved and Info.cannot_abandon_when_achieved?(info) -> false
      true -> true
    end
  end

  # ---------------------------------------------------------------------------
  # Complete (QuestManager.QuestComplete / RewardQuest)
  # ---------------------------------------------------------------------------

  @doc """
  Turn in an achieved quest, choosing Quest2Reward `reward` (0 for none).
  `communicator`: completed from the communicator rather than at a receiver.

  `ctx` as for `accept/3` (`:visible_creatures` must include a receiver unless
  `communicator`).
  """
  @spec complete(t(), non_neg_integer(), non_neg_integer(), boolean(), map()) :: result()
  def complete(log, quest_id, reward, communicator, ctx) do
    with {:ok, info} <- info(quest_id),
         {:ok, log, quest, pre_events} <- quest_to_complete(log, info, ctx),
         :ok <- check_achieved(quest),
         :ok <- check_receiver(info, communicator, ctx),
         {:ok, reward_events} <- rewards(info, reward) do
      reclaim = for {item_id, count} <- Info.pushed_items(info), do: {:take_item, item_id, count}

      quest = %{quest | state: @completed, reset: next_reset(Info.repeat_period(info), now(ctx))}

      {:ok, put_quest(log, quest),
       pre_events ++ reclaim ++ reward_events ++ [state_change(quest), {:complete, quest}]}
    end
  end

  defp quest_to_complete(log, info, ctx) do
    case Map.get(log.quests, info.id) do
      %{state: state} = quest when state in @active_states ->
        {:ok, log, quest, []}

      _ ->
        # Auto-complete quests can be completed without being accepted first.
        if Info.auto_complete?(info) do
          with {:ok, log, events} <- accept(log, info.id, ctx) do
            case Map.fetch!(log.quests, info.id) do
              # (Quests without objectives are already Achieved on accept.)
              %{state: @achieved} = quest ->
                {:ok, log, quest, events}

              quest ->
                quest = %{quest | state: @achieved}
                {:ok, put_quest(log, quest), quest, events ++ [state_change(quest)]}
            end
          end
        else
          {:error, :not_found}
        end
    end
  end

  defp check_achieved(%{state: @achieved}), do: :ok
  defp check_achieved(_), do: {:error, :not_achieved}

  defp check_receiver(info, true, _ctx) do
    # TODO (NexusForever): the client also refers to contact info for this.
    if Info.communicator_received?(info), do: :ok, else: {:error, :no_communicator}
  end

  defp check_receiver(info, false, ctx) do
    visible = Map.get(ctx, :visible_creatures, MapSet.new())

    if Enum.any?(Relations.receivers(info.id), &(&1 in visible)),
      do: :ok,
      else: {:error, :no_quest_receiver}
  end

  # Unchosen rewards (Flags 0) always, the chosen one if any, then experience
  # and money (NexusForever RewardQuest).
  defp rewards(info, reward) do
    fixed =
      info.rewards
      |> Map.values()
      |> Enum.filter(&(Map.get(&1, :flags, 0) == 0))
      |> Enum.sort_by(& &1.id)

    chosen =
      cond do
        reward == 0 -> {:ok, []}
        Map.has_key?(info.rewards, reward) -> {:ok, [Map.fetch!(info.rewards, reward)]}
        true -> {:error, :invalid_reward}
      end

    with {:ok, chosen} <- chosen do
      entries = Enum.flat_map(fixed ++ chosen, &reward_entry/1)
      xp = Info.reward_experience(info)
      money = Info.reward_money(info)

      {:ok,
       entries ++
         if(xp != 0, do: [{:xp, xp, @exp_reason_quest}], else: []) ++
         if(money != 0, do: [{:currency, @currency_credits, money}], else: [])}
    end
  end

  defp reward_entry(entry) do
    case Map.get(entry, :quest2RewardTypeId) do
      @reward_item -> [{:item, entry.objectId, entry.objectAmount}]
      @reward_money -> [{:currency, entry.objectId, entry.objectAmount}]
      other -> [{:unhandled_reward, other, entry.id}]
    end
  end

  @doc """
  Reset time for a completed quest with QuestRepeatPeriod `period`: daily at
  10:00 UTC, weekly on Tuesday 10:00 UTC (NexusForever
  `GlobalQuestManager.CalculateResetTimes`); nil otherwise.
  """
  @spec next_reset(non_neg_integer(), DateTime.t()) :: DateTime.t() | nil
  def next_reset(1, now), do: next_at(now, fn date -> date end, 1)
  def next_reset(2, now), do: next_at(now, &next_tuesday/1, 7)
  def next_reset(_, _now), do: nil

  defp next_at(now, first, step) do
    candidate = DateTime.new!(first.(DateTime.to_date(now)), ~T[10:00:00], "Etc/UTC")

    if DateTime.compare(candidate, now) == :gt,
      do: candidate,
      else: DateTime.add(candidate, step * 86_400, :second)
  end

  defp next_tuesday(date) do
    days = rem(2 - Date.day_of_week(date) + 7, 7)
    Date.add(date, days)
  end

  # ---------------------------------------------------------------------------
  # Tracking (QuestManager.QuestTrack)
  # ---------------------------------------------------------------------------

  @doc "Track or hide an active quest."
  @spec track(t(), non_neg_integer(), boolean()) :: result()
  def track(log, quest_id, tracked) do
    with {:ok, _info} <- info(quest_id) do
      case Map.get(log.quests, quest_id) do
        %{state: state} = quest when state in @active_states ->
          flags = if tracked, do: quest.flags ||| @tracked, else: quest.flags &&& bnot(@tracked)
          quest = %{quest | flags: flags}
          {:ok, put_quest(log, quest), [{:save, quest}]}

        _ ->
          {:error, :not_found}
      end
    end
  end

  # ---------------------------------------------------------------------------
  # ServerQuestInit (QuestManager.SendInitialPackets)
  # ---------------------------------------------------------------------------

  @doc "The ServerQuestInit (0x035F) packet for the log."
  @spec init_packet(t(), DateTime.t()) :: ServerQuestList.t()
  def init_packet(%__MODULE__{quests: quests}, now \\ DateTime.utc_now()) do
    sorted = quests |> Map.values() |> Enum.sort_by(& &1.id)

    %ServerQuestList{
      completed:
        for q <- sorted, q.state == @completed do
          %{
            quest_id: q.id,
            completed_today: q.reset != nil and DateTime.compare(now, q.reset) == :lt
          }
        end,
      inactive:
        for(q <- sorted, q.state in @inactive_states, do: %{quest_id: q.id, state: q.state}),
      active:
        for q <- sorted, q.state in @active_states do
          %{quest_id: q.id, state: q.state, flags: q.flags, objectives: q.objectives, timer: 0}
        end
    }
  end

  # ---------------------------------------------------------------------------

  defp info(quest_id) do
    case Info.get(quest_id) do
      {:ok, info} -> {:ok, info}
      :error -> {:error, :invalid_quest}
    end
  end

  defp put_quest(log, quest), do: %{log | quests: Map.put(log.quests, quest.id, quest)}

  defp now(ctx), do: Map.get(ctx, :now) || DateTime.utc_now()

  defp state_change(quest),
    do: {:send, %ServerQuestStateChange{quest_id: quest.id, state: quest.state}}

  defp objective_packet(quest, index, progress),
    do:
      {:send,
       %ServerQuestObjectiveUpdate{
         quest_id: quest.id,
         objective_index: index,
         completed: progress
       }}
end
