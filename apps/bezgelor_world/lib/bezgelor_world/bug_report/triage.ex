defmodule BezgelorWorld.BugReport.Triage do
  @moduledoc """
  The helper behind `mix bezgelor.bugs.triage` (docs/design/bug-reports.md, "Triage"): it lists
  the player-report beads nobody has looked at, with their context, puts likely duplicates
  together and points at the known guesses a report may be about. It does not decide anything;
  a person does (reproduce, then confirm, fix or close with a reason). No loop, no
  autonomy.

  ## Untriaged

  A bead is untriaged when it is open, not `in_progress` and carries neither `confirmed` nor
  `triaged`. `inbox/1` returns them joined with their report rows (`BezgelorDb.BugReports`), by
  the bead's external reference `bugreport:<id>`.

  ## Likely duplicates

  `group/1` puts reports together by the first key that applies:

  1. the same quest and the same stuck objective (the first objective of the quest that is not
     done in the report's context; reports about the same quest with different stuck objectives
     are different problems and stay apart);
  2. the same ability (combat reports that picked one);
  3. the same target creature;
  4. otherwise each report is its own group.

  ## Guesses

  `guess_index/1` reads `docs/community/wildstar-delta.md` and keeps the bullets that admit a
  guess (under a "Guesses (...)" heading, or marked guess, to tune or basis unknown in a
  "Chosen in code" block). `guesses_for/2` returns the bullets that mention the quest title,
  quest or objective ids, the target creature's name or the ability name of a report. A match is
  *evidence*, not proof: the report may be about something else on the same quest. Triage
  treats it as a reason to read the basis before calling the behaviour a bug.
  """

  alias BezgelorDb.BugReports
  alias BezgelorWorld.BugReport.{Bead, Br}

  @default_delta "docs/community/wildstar-delta.md"

  @doc "Beads that are open and not yet confirmed or triaged."
  @spec untriaged?(map()) :: boolean()
  def untriaged?(bead) do
    labels = List.wrap(bead["labels"])
    bead["status"] == "open" and "confirmed" not in labels and "triaged" not in labels
  end

  @doc """
  The inbox: `[%{bead: map, report: BugReport.t() | nil}]`, oldest first. With `all: true`
  every player-report bead, not only the untriaged ones.
  """
  @spec inbox(keyword()) :: {:ok, [map()]} | {:error, term()}
  def inbox(opts \\ []) do
    with {:ok, beads} <- Br.list_reports(opts) do
      beads = if Keyword.get(opts, :all, false), do: beads, else: Enum.filter(beads, &untriaged?/1)

      items =
        beads
        |> Enum.sort_by(& &1["created_at"])
        |> Enum.map(fn bead ->
          report = bead["external_ref"] |> Bead.report_id() |> then(&(&1 && BugReports.get(&1)))
          %{bead: bead, report: report}
        end)

      {:ok, items}
    end
  end

  # -- duplicates -------------------------------------------------------------------------

  @doc "Group inbox items (`%{bead, report}`) into likely duplicates: `[%{key, items}]`, biggest first."
  @spec group([map()]) :: [%{key: tuple(), items: [map()]}]
  def group(items) do
    items
    |> Enum.group_by(&key/1, & &1)
    |> Enum.map(fn {key, members} -> %{key: key, items: members} end)
    |> Enum.sort_by(fn %{key: key, items: members} -> {-length(members), inspect(key)} end)
  end

  @doc "The duplicate-grouping key of an item."
  @spec key(map()) :: tuple()
  def key(%{report: nil, bead: bead}), do: {:bead, bead["id"]}

  def key(%{report: r}) do
    cond do
      r.quest_id -> {:quest, r.quest_id, stuck_objective(r)}
      r.ability_id -> {:ability, r.ability_id}
      r.target_creature_id -> {:creature, r.target_creature_id}
      true -> {:report, r.id}
    end
  end

  @doc "The first objective of the report's quest that was not done, or nil."
  @spec stuck_objective(map()) :: integer() | nil
  def stuck_objective(%{context: ctx}) do
    ctx
    |> get_in(["quest", "objectives"])
    |> List.wrap()
    |> Enum.find_value(fn o -> if o["done"] == false, do: o["id"] end)
  end

  # -- known guesses ----------------------------------------------------------------------

  @doc "The bullets of the delta document that admit a guess: `[%{line, section, text}]`."
  @spec guess_index(String.t()) :: [map()]
  def guess_index(path \\ @default_delta) do
    case File.read(path) do
      {:ok, text} -> parse_delta(text)
      {:error, _} -> []
    end
  end

  @doc false
  def parse_delta(text) do
    {entries, _} =
      text
      |> String.split("\n")
      |> Enum.with_index(1)
      |> Enum.reduce({[], %{section: "", guess_block: false, chosen: false}}, fn {line, n}, {acc, st} ->
        cond do
          String.starts_with?(line, "## ") ->
            {acc, %{st | section: String.trim_leading(line, "# "), guess_block: false, chosen: false}}

          String.starts_with?(line, "### ") ->
            {acc, %{st | section: st.section |> String.split(" / ") |> hd(), guess_block: false, chosen: String.contains?(line, "Chosen in code")}}

          String.starts_with?(line, "Guesses (") ->
            {acc, %{st | guess_block: true}}

          String.starts_with?(line, "* ") and
              (st.guess_block or (st.chosen and Regex.match?(~r/guess|to tune|basis unknown/i, line))) ->
            {[%{line: n, section: st.section, text: String.trim_leading(line, "* ")} | acc], st}

          true ->
            {acc, st}
        end
      end)

    Enum.reverse(entries)
  end

  @doc "The words and ids of a report to look for in the guess bullets."
  @spec terms(map()) :: [String.t()]
  def terms(%{context: ctx} = report) do
    quest = get_in(ctx, ["quest"]) || %{}
    target = get_in(ctx, ["target"]) || %{}

    objective_ids = for o <- quest["objectives"] || [], do: "objective #{o["id"]}"

    casts =
      for c <- ctx["recent_casts"] || [], c["ability_id"] == report.ability_id, is_binary(c["ability"]), do: c["ability"]

    ids =
      if(report.quest_id, do: ["quest #{report.quest_id}", "quest giver #{report.quest_id}"], else: []) ++
        if(report.target_creature_id, do: ["creature #{report.target_creature_id}", "giver #{report.target_creature_id}"], else: [])

    ([quest["title"], target["name"]] ++ objective_ids ++ Enum.take(casts, 1) ++ ids)
    |> Enum.filter(&(is_binary(&1) and String.length(&1) >= 5))
    |> Enum.uniq()
  end

  @doc "The guess bullets that mention something in `report`: up to `limit` (default 3), with the matching term."
  @spec guesses_for(map(), [map()], keyword()) :: [map()]
  def guesses_for(report, index, opts \\ []), do: guesses_for_terms(terms(report), index, opts)

  @doc """
  The guess bullets that mention one of `terms` (whole-word, case-insensitive), up to `limit`
  (default 3), with the matching term. `mix bezgelor.memories` shares this matching.
  """
  @spec guesses_for_terms([String.t()], [map()], keyword()) :: [map()]
  def guesses_for_terms(terms, index, opts \\ []) do
    index
    |> Enum.flat_map(fn entry ->
      lower = String.downcase(entry.text)

      case Enum.find(terms, &term_in?(lower, String.downcase(&1))) do
        nil -> []
        term -> [Map.put(entry, :term, term)]
      end
    end)
    |> Enum.take(Keyword.get(opts, :limit, 3))
  end

  # Whole-word match, so "objective 12" does not match "objective 123".
  defp term_in?(text, term) do
    Regex.match?(~r/(?<![[:alnum:]])#{Regex.escape(term)}(?![[:alnum:]])/u, text)
  end

  # -- text -------------------------------------------------------------------------------

  @doc "The inbox as text for a terminal: groups, then each report with its context and guesses."
  @spec render([map()], [map()]) :: String.t()
  def render([], _index), do: "No untriaged player reports."

  def render(items, index) do
    groups = group(items)

    header = "#{length(items)} untriaged player report(s) in #{length(groups)} group(s).\n"

    body =
      groups
      |> Enum.with_index(1)
      |> Enum.map_join("\n", fn {%{key: key, items: members}, i} ->
        "== Group #{i}: #{describe_key(key)} (#{length(members)} report#{if length(members) == 1, do: "", else: "s"})" <>
          dup_hint(members) <> "\n" <> Enum.map_join(members, "\n", &render_item(&1, index))
      end)

    header <> "\n" <> body
  end

  defp describe_key({:quest, quest_id, nil}), do: "quest #{quest_id}"
  defp describe_key({:quest, quest_id, objective}), do: "quest #{quest_id}, stuck at objective #{objective}"
  defp describe_key({:ability, id}), do: "ability #{id}"
  defp describe_key({:creature, id}), do: "creature #{id}"
  defp describe_key({:report, id}), do: "report #{id}"
  defp describe_key({:bead, id}), do: "bead #{id} (no report row)"

  defp dup_hint([_]), do: ""
  defp dup_hint(_), do: " - likely the same problem: confirm one, link the others as duplicates"

  defp render_item(%{report: nil, bead: bead}, _index), do: "  #{bead["id"]}  #{bead["title"]}  (no report row in the database)"

  defp render_item(%{report: r, bead: bead}, index) do
    quest = get_in(r.context, ["quest"])

    lines =
      [
        "  #{bead["id"]}  report #{r.id}  #{bead["title"]}",
        "    area #{r.area}, #{r.source}, #{r.inserted_at |> DateTime.truncate(:second) |> DateTime.to_iso8601()}",
        quest && "    quest #{quest["title"]} (#{quest["id"]}) #{quest["state"]}: " <> objectives(quest),
        "    wrote: " <> inspect(r.description),
        "    log: #{length(r.context["log"] || [])} lines, events: #{length(r.context["events"] || [])}; full context: /admin/bug-reports/#{r.id}"
      ] ++ guess_lines(r, index)

    lines |> Enum.filter(& &1) |> Enum.join("\n")
  end

  defp objectives(quest) do
    quest["objectives"]
    |> List.wrap()
    |> Enum.map_join("; ", fn o -> "#{o["id"]}: #{o["progress"]}/#{o["max"]}" end)
  end

  defp guess_lines(report, index) do
    case guesses_for(report, index) do
      [] ->
        []

      matches ->
        ["    GUESS (evidence, read the basis before calling it a bug):"] ++
          for m <- matches, do: "      wildstar-delta.md:#{m.line} [#{m.section}] (#{m.term}) " <> String.slice(m.text, 0, 160)
    end
  end
end
