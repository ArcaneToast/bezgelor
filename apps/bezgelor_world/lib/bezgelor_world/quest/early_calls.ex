defmodule BezgelorWorld.Quest.EarlyCalls do
  @moduledoc """
  ClientCommunicatorAction packets that arrive before the player is in the
  world.

  The client runs most communicator calls itself, and it starts evaluating them
  as soon as it has loaded a world: at login and after every world change it
  sends ClientCommunicatorAction {QuestId, Engaged} *before* ClientEnteredWorld
  (dev log, 2026-10-14: two of them, 10 ms before ClientEnteredWorld, at every
  login). At that moment the player has no zone process and no quest log
  yet, so the packets used to be dropped ("while not in the world"). The quest
  stayed unknown to the server, and the call the client had rung could not be
  answered (the accept came from a call the server had no record of).

  The connection keeps those packets (`record/3`, at most `@limit`, the last
  one per quest wins) and the world entry applies them to the quest log it
  loads (`apply_to/2`), before ServerQuestInit is built, so the client's quest
  list already shows the Mentioned quests (its missed calls) and the zone loads
  the same log from the store. After a world change ServerQuestInit is not sent
  again (login only), so the entry sends the state changes instead.

  Designed (docs/design/designed-values.md): the early packets are applied at
  world entry, in arrival order, to the log as loaded from the store; at most
  32 are kept.
  """

  alias BezgelorWorld.Quest.QuestLog

  require Logger

  @limit 32

  @type action :: {non_neg_integer(), boolean()}

  @doc "Add an action to the pending ones (the last one per quest wins; bounded)."
  @spec record([action()], non_neg_integer(), boolean()) :: [action()]
  def record(pending, quest_id, engaged) do
    pending = List.keydelete(pending || [], quest_id, 0)
    Enum.take(pending ++ [{quest_id, engaged}], -@limit)
  end

  @doc """
  Apply the pending actions to `log`. Returns the new log and the events of
  the changes (`QuestLog.mention/2`: `{:send, ServerQuestStateChange}`,
  `{:save, quest}`, `{:delete, quest_id}`); refused ones (an unknown quest id)
  are logged and skipped.
  """
  @spec apply_to(QuestLog.t(), [action()]) :: {QuestLog.t(), [tuple()]}
  def apply_to(log, pending) do
    Enum.reduce(pending || [], {log, []}, fn {quest_id, engaged}, {log, events} ->
      result = if engaged, do: QuestLog.mention(log, quest_id), else: QuestLog.unmention(log, quest_id)

      case result do
        {:ok, log, more} ->
          {log, events ++ more}

        {:error, reason} ->
          Logger.warning(
            "[Quest] Early communicator action for quest #{quest_id} (engaged #{engaged}) refused: #{inspect(reason)}"
          )

          {log, events}
      end
    end)
  end
end
