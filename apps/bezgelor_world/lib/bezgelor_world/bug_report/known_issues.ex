defmodule BezgelorWorld.BugReport.KnownIssues do
  @moduledoc """
  Known issues where the player is (docs/design/bug-reports.md, "Known issues"): a bead staff
  labelled `known-issue` and `quest-<id>` (and, for one step, `objective-<QuestObjective id>`)
  is shown to players on that quest, in the Field Kit's quest tracker entries, in `/c known` and
  in `/c why quest`.

  The text is only what staff wrote for players on the bead (`Known issue:` and `Workaround:`
  comments; `GM workaround:` only to accounts that may complete a quest by command, quests.modify
  or the tester tools key tester.tools), read by the sync job
  into `tracker_issues`. A bead without a `Known issue:` comment is shown with a plain standard
  sentence, never with its own title or description.

  The game reads the table only; it never calls the tracker.
  """

  alias BezgelorDb.BugReports
  alias BezgelorWorld.BugReport.Context
  alias BezgelorWorld.Quest.Info

  @standard "We know about a problem with this quest and are working on it."
  @standard_step "We know about a problem with this step and are working on it."

  @doc """
  The known issues of `quest_ids`, as players see them: `[%{bead_id, quest_id, objectives,
  summary, workaround, gm_workaround}]`, one per quest and bead. `objectives` are the indexes
  (0-based, as the quest tracker counts) of the steps it is about, `[]` for the whole quest.
  `gm?`: include the GM workaround (nil otherwise).
  """
  @spec for_quests([integer()], boolean()) :: [map()]
  def for_quests(quest_ids, gm? \\ false)
  def for_quests([], _gm?), do: []

  def for_quests(quest_ids, gm?) do
    wanted = MapSet.new(quest_ids)

    for issue <- BugReports.known_issues(quest_ids),
        quest_id <- issue.quest_ids,
        MapSet.member?(wanted, quest_id) do
      objectives = indexes(quest_id, issue.objective_ids)

      %{
        bead_id: issue.bead_id,
        quest_id: quest_id,
        objectives: objectives,
        summary: issue.summary || if(objectives == [], do: @standard, else: @standard_step),
        workaround: issue.workaround,
        gm_workaround: if(gm?, do: issue.gm_workaround)
      }
    end
  end

  # QuestObjective ids to the quest's step indexes; ids of another quest are left out.
  defp indexes(_quest_id, []), do: []

  defp indexes(quest_id, objective_ids) do
    case Info.get(quest_id) do
      {:ok, info} ->
        for {o, i} <- Enum.with_index(info.objectives), o.id in objective_ids, do: i

      _ ->
        []
    end
  end

  @doc "The lines that tell a player about the known issues of `issues` (`for_quests/2`)."
  @spec lines([map()]) :: [String.t()]
  def lines(issues) do
    Enum.flat_map(issues, fn issue ->
      title = quest_name(issue.quest_id)
      steps = steps_text(issue.objectives)

      ["Known issue in #{title}#{steps}: #{issue.summary}"] ++
        if(issue.workaround, do: ["   What you can do: #{issue.workaround}"], else: []) ++
        if(issue.gm_workaround, do: ["   For Game Masters: #{issue.gm_workaround}"], else: [])
    end)
  end

  defp steps_text([]), do: ""
  defp steps_text([one]), do: " (step #{one + 1})"
  defp steps_text(many), do: " (steps #{Enum.map_join(many, ", ", &(&1 + 1))})"

  defp quest_name(quest_id) do
    case Context.quest_title(quest_id) do
      nil -> "quest #{quest_id}"
      title -> "'#{title}'"
    end
  end

  @doc """
  `/c known [quest id]`: the known issues of that quest, or of the player's current quests.
  `gm?` shows the GM workarounds. Returns lines.
  """
  @spec chat(String.t(), map(), boolean()) :: [String.t()]
  def chat(text, session, gm?) do
    text = String.trim(text)

    if String.downcase(text) in ["help", "?"],
      do: help(),
      else: answer(text, session, gm?)
  end

  @doc "The lines `/c known help` shows."
  @spec help() :: [String.t()]
  def help do
    [
      "/c known lists the problems we already know about in your current quests, and what you can do about them.",
      "/c known <quest id> for one quest. If something else does not work, type /c why quest or /c bug."
    ]
  end

  defp answer(text, session, gm?) do
    {quest_ids, scope} =
      case Integer.parse(text) do
        {id, ""} when id > 0 ->
          {[id], quest_name(id)}

        _ ->
          {session[:character_id] |> Context.current_quests() |> Enum.map(& &1.id), "your quests"}
      end

    case for_quests(quest_ids, gm?) do
      [] ->
        [
          "We know of no problem in #{scope}. If something does not work, type /c why quest or /c bug."
        ]

      issues ->
        lines(issues)
    end
  end
end
