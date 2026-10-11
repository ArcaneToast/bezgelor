defmodule BezgelorWorld.Quest.Communicator do
  @moduledoc """
  Communicator calls (CommunicatorMessages.tbl, NexusForever
  `CommunicatorMessage` / `GlobalQuestManager`), as the client runs them
  (decompiled client, see docs/research/2026-10-10-quest-objectives.md):

    * Rows **without** Flags & 1 are started by the client itself: it indexes
      them by WorldZone, level, reputation and quests, and re-checks them on
      zone change, level up and every ServerQuestStateChange. When a call
      that delivers a quest is shown, the client marks the quest Mentioned and
      sends ClientCommunicatorAction {QuestId, Engaged 1} (Engaged 0 when a
      Mentioned quest stops being valid). The player accepts from the call:
      ClientQuestAccept with no item, and no quest giver nearby.
    * Rows **with** Flags & 1 are started by the server
      (ServerCommunicatorMessage {Id, CheckConditions}); the client drops them
      otherwise, and with CheckConditions re-checks the row itself. Carbine's
      scripts sent them; here they are sent when the player enters the row's
      WorldZone (`server_calls/3`), e.g. "Reporting for Duty" (7057, Northern
      Wilds, while the quest is unknown). Rows with no WorldZone (e.g. 2081,
      2082) need script events we don't have and aren't sent.

  `meets?/2` is the client's condition check (0x14043d3d0), in its order:
  world, WorldZone, class, race, faction, level, quest states (state 0 = the
  quest isn't in the log), prerequisite, and whether the delivered quest is
  one the player could take (`:deliverable?`). Reputation isn't modelled (no
  reputation rows in the starting zones). NexusForever's `Meets` compares
  MinLevel against MaxLevel and treats state 0 as a real state; both differ
  from the client and aren't copied.
  """

  import Bitwise

  alias BezgelorData.Store
  alias BezgelorWorld.Quest.QuestLog

  @server_triggered 0x01

  @type player :: %{
          optional(:world_id) => non_neg_integer(),
          optional(:zones) => [non_neg_integer()],
          level: non_neg_integer(),
          class: non_neg_integer() | nil,
          race: non_neg_integer() | nil,
          faction: non_neg_integer() | nil,
          log: QuestLog.t(),
          meets_prerequisite: (non_neg_integer() -> boolean())
        }

  @doc "Messages (rows) that deliver `quest_id`."
  @spec delivering(non_neg_integer()) :: [map()]
  def delivering(quest_id), do: Map.get(index().delivers, quest_id, [])

  @doc "Whether a communicator call delivers `quest_id` (NexusForever `IsQuestMentioned`)."
  @spec delivered?(non_neg_integer()) :: boolean()
  def delivered?(quest_id), do: delivering(quest_id) != []

  @doc """
  Whether a call that delivers `quest_id` meets the player's conditions, so the
  quest may be accepted without a quest giver (NexusForever `QuestAdd`). The
  player's location isn't checked (the client checked it when it showed the
  call; the player may have walked on since).
  """
  @spec offers?(non_neg_integer(), player()) :: boolean()
  def offers?(quest_id, player) do
    player = player |> Map.delete(:world_id) |> Map.delete(:zones)
    Enum.any?(delivering(quest_id), &meets?(&1, player))
  end

  @doc """
  Server-started calls (Flags & 1) for a player entering WorldZone `zones`
  (the zone and its parents) of world `world_id` that meet its conditions:
  `[message_id]`. Only calls that deliver a quest: once taken (or Mentioned)
  the quest stops being deliverable, so they play once; calls with only a
  message (e.g. 5351 on entering Deradune) would repeat at every entry.
  """
  @spec server_calls(non_neg_integer(), [non_neg_integer()], player()) :: [non_neg_integer()]
  def server_calls(world_id, zones, player) do
    player = Map.merge(player, %{world_id: world_id, zones: zones})

    for zone <- zones,
        m <- Map.get(index().server_by_zone, zone, []),
        f(m, :questIdDelivered) != 0,
        meets?(m, player),
        uniq: true,
        do: m.id
  end

  @doc "The client's condition check for a row (fields absent from `player` aren't checked)."
  @spec meets?(map(), map()) :: boolean()
  def meets?(m, player) do
    log = Map.get(player, :log, QuestLog.new())

    checks = [
      fn -> f(m, :worldId) == 0 or not Map.has_key?(player, :world_id) or f(m, :worldId) == player.world_id end,
      fn -> f(m, :worldZoneId) == 0 or not Map.has_key?(player, :zones) or f(m, :worldZoneId) in player.zones end,
      fn -> f(m, :classId) == 0 or f(m, :classId) == Map.get(player, :class) end,
      fn -> f(m, :raceId) == 0 or f(m, :raceId) == Map.get(player, :race) end,
      fn -> f(m, :factionId) == 0 or f(m, :factionId) == Map.get(player, :faction) end,
      fn -> f(m, :maxLevel) == 0 or Map.get(player, :level, 1) <= f(m, :maxLevel) end,
      fn -> f(m, :minLevel) == 0 or Map.get(player, :level, 1) >= f(m, :minLevel) end,
      fn ->
        Enum.all?([{:quest00, :state00}, {:quest01, :state01}, {:quest02, :state02}], fn {q, st} ->
          f(m, q) == 0 or (QuestLog.quest_state(log, f(m, q)) || 0) == f(m, st)
        end)
      end,
      fn ->
        f(m, :prerequisiteId) == 0 or
          Map.get(player, :meets_prerequisite, fn _ -> false end).(f(m, :prerequisiteId))
      end,
      # The client's "quest deliverability" check (0x14043d650): the delivered
      # quest must be one the player could take.
      fn ->
        f(m, :questIdDelivered) == 0 or
          Map.get(player, :deliverable?, fn _ -> true end).(f(m, :questIdDelivered))
      end
    ]

    Enum.all?(checks, & &1.())
  end

  defp f(m, key), do: Map.get(m, key, 0)

  @doc "Drop the cached index (after reloading static data)."
  def reset, do: :persistent_term.erase({__MODULE__, :index})

  defp index do
    case :persistent_term.get({__MODULE__, :index}, nil) do
      nil ->
        rows = Store.list(:communicator_messages)

        index = %{
          delivers:
            rows
            |> Enum.filter(&(f(&1, :questIdDelivered) != 0))
            |> Enum.group_by(&f(&1, :questIdDelivered)),
          server_by_zone:
            rows
            |> Enum.filter(&((f(&1, :flags) &&& @server_triggered) != 0 and f(&1, :worldZoneId) != 0))
            |> Enum.group_by(&f(&1, :worldZoneId))
        }

        if rows != [], do: :persistent_term.put({__MODULE__, :index}, index)
        index

      index ->
        index
    end
  end
end
