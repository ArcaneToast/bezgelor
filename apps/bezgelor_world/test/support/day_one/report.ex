defmodule BezgelorWorld.DayOne.Report do
  @moduledoc """
  What a day-one run did: the quests it accepted and completed (with their
  times), the levels it reached and when, the counters (kills, deaths, loot,
  equips, packets), and every blocker - a point where progress stopped: a quest
  that couldn't be accepted or completed, an objective that didn't advance, a
  missing spawn, a refused action, an unhandled message, an oracle rejection,
  a crash. Written as JSON and markdown (`write/2`).
  """

  defstruct config: %{},
            started_at: nil,
            started_ms: nil,
            finished_at: nil,
            runtime_s: 0,
            result: nil,
            character: %{},
            levels: [],
            quests: %{},
            blockers: [],
            counters: %{},
            # Walking, by quest (nil: none) and by level: %{key => {metres, straight_m}} (see `walk/5`).
            walk: %{quests: %{}, levels: %{}},
            worlds: [],
            notes: [],
            content: [],
            fights: [],
            damage: %{}

  @type t :: %__MODULE__{}

  def new(config) do
    %__MODULE__{
      config: config,
      started_at: DateTime.utc_now() |> DateTime.to_iso8601(),
      started_ms: System.monotonic_time(:millisecond),
      counters: %{}
    }
  end

  @doc "Count something (kills, deaths, loot_items, ...)."
  def count(report, key, n \\ 1), do: update_in(report.counters, &Map.update(&1, key, n, fn v -> v + n end))

  @doc """
  Walking: `metres` the bot walked in steps, and `straight` the straight-line distance of the waypoint it was
  walking to (both in metres). The totals go to the counters `metres_walked` and `metres_straight`; the
  per-quest (`quest_id`, nil when none) and per-level figures go to `walk`, so the report shows the
  route-length to straight-line ratio where the distance goes.
  """
  def walk(report, quest_id, level, metres, straight) do
    report
    |> count(:metres_walked, metres)
    |> count(:metres_straight, straight)
    |> then(fn r ->
      walk = r.walk
      walk = %{walk | quests: add_walk(walk.quests, quest_id, metres, straight)}
      %{r | walk: %{walk | levels: add_walk(walk.levels, level, metres, straight)}}
    end)
  end

  defp add_walk(map, key, metres, straight) do
    Map.update(map, key, {metres, straight}, fn {m, st} -> {m + metres, st + straight} end)
  end

  @doc "A fight record (see `Bot.fight_record`)."
  def fight(report, record), do: %{report | fights: [record | report.fights]}

  @doc "A combat log hit: `dir` is :dealt (by us) or :taken (by us), `kind` :damage or :heal."
  def hit(report, dir, kind, spell4, amount, result) do
    key = {dir, kind, spell4}
    crit = if result == 1, do: 1, else: 0

    update_in(report.damage, fn m ->
      Map.update(m, key, {1, amount, crit}, fn {n, total, crits} -> {n + 1, total + amount, crits + crit} end)
    end)
  end

  @doc "A level reached."
  def level(report, level, elapsed_s),
    do: %{report | levels: report.levels ++ [%{level: level, at_s: round1(elapsed_s)}]}

  @doc "A note (context, decisions)."
  def note(report, text), do: %{report | notes: report.notes ++ [text]}

  @doc "A world entered."
  def world(report, world_id, elapsed_s, level),
    do: %{report | worlds: report.worlds ++ [%{world_id: world_id, at_s: round1(elapsed_s), level: level}]}

  @doc "Quest bookkeeping: `event` is :offered | :accepted | :achieved | :completed | :abandoned | :given_up."
  def quest(report, quest_id, event, attrs \\ %{}) do
    now = System.monotonic_time(:millisecond)

    entry =
      Map.get(report.quests, quest_id, %{id: quest_id, title: attrs[:title], level: attrs[:level], events: []})

    entry = Map.merge(entry, Map.drop(attrs, [:title, :level]))
    at_s = if report.started_ms, do: round1((now - report.started_ms) / 1000), else: nil
    entry = %{entry | events: entry.events ++ [%{event: event, at_ms: now, at_s: at_s}]}

    entry =
      case event do
        :accepted -> Map.put(entry, :accepted_ms, now)
        :completed -> entry |> Map.put(:completed_ms, now) |> Map.put(:duration_s, duration(entry, now))
        _ -> entry
      end

    %{report | quests: Map.put(report.quests, quest_id, entry)}
  end

  defp duration(%{accepted_ms: a}, now) when is_integer(a), do: round1((now - a) / 1000)
  defp duration(_, _), do: nil

  @doc """
  A blocker: `kind` (an atom such as :accept_refused, :objective_stuck,
  :no_spawn, :turn_in_refused, :oracle_rejected, :unknown_opcode, :crash,
  :unsupported_objective, :npe_stalled), with a quest/objective where it
  applies, a detail and the server's warnings around it. Repeats of the same
  {kind, quest, objective, detail} are counted, not listed again.
  """
  def blocker(report, kind, attrs) do
    key = {kind, attrs[:quest], attrs[:objective], attrs[:detail]}

    case Enum.find_index(report.blockers, &(&1.key == key)) do
      nil ->
        entry =
          %{key: key, kind: kind, count: 1}
          |> Map.merge(Map.new(attrs))
          |> Map.update(:logs, [], &Enum.take(Enum.uniq(&1), 12))

        %{report | blockers: report.blockers ++ [entry]}

      i ->
        %{report | blockers: List.update_at(report.blockers, i, &%{&1 | count: &1.count + 1})}
    end
  end

  @doc "Finish: totals and timing."
  def finish(report, result, elapsed_s) do
    %{report | result: result, runtime_s: round1(elapsed_s), finished_at: DateTime.utc_now() |> DateTime.to_iso8601()}
  end

  @doc "Write `<base>.json` and `<base>.md`; returns the two paths."
  def write(report, base) do
    File.mkdir_p!(Path.dirname(base))
    json = base <> ".json"
    md = base <> ".md"
    File.write!(json, Jason.encode_to_iodata!(to_map(report), pretty: true))
    File.write!(md, markdown(report))
    {json, md}
  end

  @doc "A plain map for JSON (keys made strings, tuples made lists)."
  def to_map(report) do
    report
    |> Map.from_struct()
    |> Map.update!(:quests, fn quests ->
      quests |> Map.values() |> Enum.sort_by(&(&1[:accepted_ms] || &1[:completed_ms] || 0)) |> Enum.map(&clean/1)
    end)
    |> Map.update!(:fights, &Enum.reverse/1)
    |> Map.update!(:walk, &walk_out/1)
    |> Map.update!(:damage, fn m ->
      m
      |> Enum.map(fn {{dir, kind, spell4}, {n, total, crits}} ->
        %{dir: dir, kind: kind, spell4: spell4, spell: spell_name(spell4), hits: n, total: total, crits: crits}
      end)
      |> Enum.sort_by(&{&1.dir, -&1.total})
    end)
    |> Map.update!(:blockers, fn blockers -> Enum.map(blockers, &(&1 |> Map.delete(:key) |> clean())) end)
    |> clean()
  end

  # Walking as lists, most metres first: %{metres, straight_m, ratio} per quest (`quest`, nil for none) and per level.
  defp walk_out(%{quests: quests, levels: levels}) do
    rows = fn map, key ->
      map
      |> Enum.map(fn {k, {m, st}} ->
        %{key => k, metres: round1(m), straight_m: round1(st), ratio: ratio(m, st)}
      end)
      |> Enum.sort_by(&(-&1.metres))
    end

    %{quests: rows.(quests, :quest), levels: rows.(levels, :level)}
  end

  defp ratio(_m, st) when st <= 0, do: nil
  defp ratio(m, st), do: Float.round(m / st, 2)

  defp clean(%{__struct__: _} = s), do: s |> Map.from_struct() |> clean()
  defp clean(map) when is_map(map), do: Map.new(map, fn {k, v} -> {to_string(k), clean(v)} end)
  defp clean(list) when is_list(list), do: Enum.map(list, &clean/1)
  defp clean(tuple) when is_tuple(tuple), do: tuple |> Tuple.to_list() |> clean()
  defp clean(other), do: other

  defp gear_note(:overkill), do: " (mechanic test: the character cannot be stopped by the creatures; not a verdict on the level)"
  defp gear_note(_), do: ""

  @doc "The markdown summary."
  def markdown(report) do
    c = report.config
    completed = report.quests |> Map.values() |> Enum.filter(&Map.has_key?(&1, :completed_ms)) |> Enum.sort_by(& &1.completed_ms)
    open = report.quests |> Map.values() |> Enum.reject(&Map.has_key?(&1, :completed_ms)) |> Enum.sort_by(&(&1[:accepted_ms] || 0))
    final = report.character[:level]

    """
    # Day one: #{c[:class_name]} (#{c[:faction_name]}), #{c[:mode]} mode, #{BezgelorWorld.DayOne.Gear.label(c[:gear])} gear#{gear_note(c[:gear])}

    - Result: **#{report.result}**; reached level **#{final}** (target #{c[:target_level]})
    - Runtime: #{report.runtime_s} s (#{Float.round(report.runtime_s / 60, 1)} min)
    - Character: #{inspect(report.character)}
    - Quests completed: #{length(completed)}; accepted but not completed: #{length(open)}
    - Blockers: #{length(report.blockers)} distinct (#{Enum.sum(Enum.map(report.blockers, & &1.count))} occurrences)
    - Counters: #{report.counters |> Enum.sort() |> Enum.map_join(", ", fn {k, v} -> "#{k} #{if is_integer(v), do: v, else: inspect(v)}" end)}

    ## Levels

    | Level | At (s) |
    |---|---|
    #{Enum.map_join(report.levels, "\n", &"| #{&1.level} | #{&1.at_s} |")}

    ## Walking

    #{walk_md(report)}

    ## Worlds

    #{Enum.map_join(report.worlds, "\n", &"- world #{&1.world_id} at #{&1.at_s} s (level #{&1.level})")}

    ## Quests completed

    | # | Quest | Title | Level | Time (s) |
    |---|---|---|---|---|
    #{completed |> Enum.with_index(1) |> Enum.map_join("\n", fn {q, i} -> "| #{i} | #{q.id} | #{q[:title]} | #{q[:level]} | #{q[:duration_s]} |" end)}

    ## Quests not completed

    | Quest | Title | Level | Last state |
    |---|---|---|---|
    #{Enum.map_join(open, "\n", fn q -> "| #{q.id} | #{q[:title]} | #{q[:level]} | #{q.events |> List.last() |> Map.get(:event)} |" end)}

    ## Blockers

    #{Enum.map_join(report.blockers, "\n\n", &blocker_md/1)}

    ## Notes

    #{Enum.map_join(report.notes, "\n", &"- #{&1}")}

    ## Content readiness (static: tables and spawn lists)

    #{content_md(report.content)}
    """
  end

  defp walk_md(report) do
    m = report.counters[:metres_walked] || 0
    st = report.counters[:metres_straight] || 0

    levels =
      Enum.map_join(report.walk.levels, "\n", fn {level, {lm, lst}} ->
        "| #{level} | #{round1(lm)} | #{round1(lst)} | #{ratio_s(lm, lst)} |"
      end)

    quests =
      report.walk.quests
      |> Enum.sort_by(fn {_q, {qm, _}} -> -qm end)
      |> Enum.take(25)
      |> Enum.map_join("\n", fn {q, {qm, qst}} ->
        "| #{q || "none"} | #{round1(qm)} | #{round1(qst)} | #{ratio_s(qm, qst)} |"
      end)

    """
    Metres walked #{round1(m)}; straight-line distance between the waypoints #{round1(st)}; ratio #{ratio_s(m, st)}.

    | Level | Metres walked | Straight-line (m) | Ratio |
    |---|---|---|---|
    #{levels}

    Busiest quests (by metres walked; nil is no quest):

    | Quest | Metres walked | Straight-line (m) | Ratio |
    |---|---|---|---|
    #{quests}
    """
  end

  defp ratio_s(_m, st) when st <= 0, do: "-"
  defp ratio_s(m, st), do: Float.round(m / st, 2) |> to_string()

  defp content_md([]), do: "(not computed)"

  defp content_md(content) do
    ready = Enum.count(content, fn {_q, _l, _t, issues} -> issues == [] end)

    "#{ready} of #{length(content)} quests have no static issue. With issues:\n\n| Quest | Level | Title | Issues |\n|---|---|---|---|\n" <>
      (content
       |> Enum.reject(fn {_q, _l, _t, issues} -> issues == [] end)
       |> Enum.map_join("\n", fn {q, l, t, issues} -> "| #{q} | #{l} | #{t} | #{Enum.join(issues, "; ")} |" end))
  end

  defp blocker_md(b) do
    where =
      [
        b[:quest] && "quest #{fmt(b[:quest])}#{if b[:quest_title], do: " (#{fmt(b[:quest_title])})"}",
        b[:objective] && "objective #{fmt(b[:objective])}"
      ]
      |> Enum.reject(&is_nil/1)
      |> Enum.join(", ")

    logs = Enum.map_join(b[:logs] || [], "\n", &"    > #{String.replace(fmt(&1), "\n", " ")}")

    "- **#{fmt(b.kind)}** ×#{b.count}#{if where != "", do: " (#{where})"}: #{fmt(b[:detail])}" <>
      if(logs != "", do: "\n" <> logs, else: "")
  end

  # Blockers carry ids, strings and sometimes tuples (a path mission is `{:path, id}`):
  # a report must never crash a run, so anything that isn't text is inspected.
  defp fmt(nil), do: ""
  defp fmt(v) when is_binary(v) or is_atom(v) or is_number(v), do: to_string(v)
  defp fmt({:path, id}), do: "path mission #{id}"
  defp fmt(v), do: inspect(v)

  defp spell_name(id) do
    case BezgelorData.Store.get(:spells, id) do
      {:ok, s} -> s.description
      _ -> nil
    end
  end

  defp round1(n) when is_number(n), do: Float.round(n * 1.0, 1)
end
