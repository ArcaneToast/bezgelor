defmodule BezgelorWorld.Why.Chat do
  @moduledoc """
  The `/c why` chat command: glue between the chat handler, the zone's snapshot of the player
  (`BezgelorWorld.PlayerCommands.snapshot/2`) and the reasoning (`BezgelorWorld.Why`).

  Everyone can use it. The last answer's list, which `/c why <number>` refers to, lives in the
  connection's session data under `:why_offered`.

  `/c why quest [id] [step] [details]` explains a quest and its steps
  (`BezgelorWorld.Why.Objective`): with no id the quest the player tracks; a step by its number
  as the tracker shows it (1 is the first); `details` adds the internals, for testers only.
  """

  alias BezgelorWorld.{PlayerCommands, Why}
  alias BezgelorWorld.BugReport.KnownIssues
  alias BezgelorWorld.Quest.QuestLog
  alias BezgelorWorld.Why.Objective

  require Logger

  @key :why_offered
  @quest_key :why_quest

  @doc """
  Run `/c why <text>`. Returns `{lines, session}`. `opts` (tests): `:snapshot` (replaces the zone
  call: `{:ok, snap}` or `{:error, _}`), `:item_ids`.
  """
  @spec run(String.t(), map(), keyword()) :: {[String.t()], map()}
  def run(text, session, opts \\ []) do
    text = String.trim(text)

    cond do
      String.downcase(text) in ["help", "?"] ->
        {Why.help(), session}

      match = Regex.run(~r/^quest(?:\s+(\d+))?(?:\s+(\d+))?(\s+details)?\s*$/i, text) ->
        quest_chat(match, session, opts)

      true ->
        answer(text, session, opts)
    end
  end

  # -- /c why quest [id] [step] [details] ---------------------------------------------------------

  defp quest_chat(match, session, opts) do
    quest_id = match |> Enum.at(1) |> to_int()
    step = match |> Enum.at(2) |> to_int()
    details? = Enum.at(match, 3) not in [nil, ""] and tester?(session, opts)

    case quest_answer(session, quest_id, step && step - 1, opts) do
      {:ok, result} ->
        lines = Objective.lines(result, details?)
        player_lines = if details?, do: Objective.lines(result, false), else: lines

        # `/c bug` next offers this quest first and files the answer with the report.
        remembered = %{quest_id: result.quest_id, objective: result.index, why: player_lines}
        hint =
          if Enum.any?(player_lines, &String.contains?(&1, "/c bug")),
            do: [],
            else: ["Type /c bug to report a problem with it."]

        {lines ++ hint, Map.put(session, @quest_key, remembered)}

      {:error, reason} ->
        {[refusal(reason)], session}
    end
  end

  @doc "The session key of the last `/c why quest` answer, which `/c bug` preloads."
  def quest_key, do: @quest_key

  defp to_int(nil), do: nil
  defp to_int(""), do: nil
  defp to_int(s), do: String.to_integer(s)

  @doc """
  The "why" of a quest (`BezgelorWorld.Why.Objective.explain/4`) for the player of `session`:
  `quest_id` nil means the quest they track (else their first active one); `index` a step
  (0-based) or nil for all. The known issues of the quest are included (with the GM workaround
  for testers). `{:ok, result}` or `{:error, :not_in_world | :no_quest | :unknown_quest |
  :no_step}`. Emits `why.asked`. `opts` (tests): `:snapshot` (a function from the creature ids
  to count to `{:ok, snap}`), `:tester?`, `:creatures`, `:spawn_worlds`.
  """
  @spec quest_answer(map(), non_neg_integer() | nil, non_neg_integer() | nil, keyword()) ::
          {:ok, map()} | {:error, atom()}
  def quest_answer(session, quest_id, index, opts \\ []) do
    snapshot =
      Keyword.get(opts, :snapshot, fn ids -> PlayerCommands.snapshot(session, count: ids) end)

    with {:ok, quest_id} <- pick_quest(quest_id, snapshot),
         ids = Objective.creature_ids(quest_id, index, opts),
         {:ok, snap} <- snapshot.(ids) |> in_world(),
         known = KnownIssues.for_quests([quest_id], tester?(session, opts)),
         {:ok, result} <- explained(Objective.explain(quest_id, index, snap, Keyword.put(opts, :known, known))) do
      result = Map.put(result, :where, where(result, snap))
      Logger.info("[Why] character #{session[:character_id]} asked about quest #{quest_id}: #{result.answer}")

      Bezgelor.Events.emit(:why_asked, %{
        character_id: session[:character_id],
        about: :quest,
        answer: result.answer,
        quest_id: quest_id,
        creature_id: nil
      })

      {:ok, result}
    end
  end

  # Where to go next: for a quest not taken yet or in progress (a finished one says where to hand
  # it in already).
  defp where(%{state: state} = result, snap) when state in ["not_taken", "in_progress"] do
    case Objective.where(result.quest_id, result.index, snap) do
      {:ok, place} -> place
      :none -> nil
    end
  rescue
    _ -> nil
  end

  defp where(_result, _snap), do: nil

  defp pick_quest(id, _snapshot) when is_integer(id), do: {:ok, id}

  defp pick_quest(nil, snapshot) do
    with {:ok, snap} <- snapshot.([]) |> in_world() do
      active = snap.log |> QuestLog.active() |> Enum.sort_by(& &1.id)

      case Enum.find(active, &(Bitwise.band(&1.flags || 0, 0x02) != 0)) || List.first(active) do
        nil -> {:error, :no_quest}
        quest -> {:ok, quest.id}
      end
    end
  end

  defp in_world({:ok, snap}), do: {:ok, snap}
  defp in_world(_), do: {:error, :not_in_world}

  defp explained({:ok, result}), do: {:ok, result}
  defp explained(:error), do: {:error, :unknown_quest}
  defp explained({:error, reason}), do: {:error, reason}

  # Testers (who may look up quests: characters.view, or the tester tools key tester.tools, as
  # `/c quest info` is a tester form) see the details and GM workarounds.
  defp tester?(session, opts) do
    Keyword.get_lazy(opts, :tester?, fn ->
      match?(
        {granted, _} when granted in [:granted, :switch],
        BezgelorWorld.Handler.ClientChatHandler.access(["quest", "info"], %{session_data: session})
      )
    end)
  end

  @doc "The plain words for a `/c why quest` that could not be answered."
  @spec refusal(atom()) :: String.t()
  def refusal(:not_in_world), do: "You can only use /c why in the world."
  def refusal(:no_quest), do: "You have no quest in progress. Type /c why quest <quest id>."
  def refusal(:unknown_quest), do: "I do not know that quest."
  def refusal(:no_step), do: "That quest has no step with that number."
  def refusal(_), do: "I could not look at that quest."

  defp answer(text, session, opts) do
    snapshot = Keyword.get_lazy(opts, :snapshot, fn -> PlayerCommands.snapshot(session) end)

    case snapshot do
      {:ok, snap} ->
        ctx = %{offered: Map.get(session, @key, []), item_ids: Keyword.get(opts, :item_ids, fn -> carried(session) end)}
        {lines, offered, meta} = Why.run(text, snap, ctx)

        Logger.info("[Why] character #{session[:character_id]} asked about #{meta.about}: #{meta.answer}")

        Bezgelor.Events.emit(:why_asked, %{
          character_id: session[:character_id],
          about: meta.about,
          answer: meta.answer,
          quest_id: meta[:quest_id],
          creature_id: meta[:creature_id]
        })

        {lines, put_offered(session, offered)}

      {:error, _} ->
        {["You can only use /c why in the world."], session}
    end
  end

  # The ids of the items the player carries (read only when an item might be meant).
  defp carried(session) do
    case session[:character_id] do
      id when is_integer(id) ->
        id |> BezgelorWorld.Inventory.load() |> BezgelorWorld.Inventory.items() |> Enum.map(& &1.item_id)

      _ ->
        []
    end
  rescue
    _ -> []
  end

  defp put_offered(session, []), do: Map.delete(session, @key)
  defp put_offered(session, offered), do: Map.put(session, @key, offered)
end
