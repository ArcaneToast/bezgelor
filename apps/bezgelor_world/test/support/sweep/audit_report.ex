defmodule BezgelorWorld.Sweep.AuditReport do
  @moduledoc """
  Summary, JSON and markdown of a `BezgelorWorld.Sweep.Audit` result. Written to
  `docs/community/test-reports/coverage-audit-<date>.{json,md}` (see the README there).
  """

  alias BezgelorWorld.Sweep.Scope

  @doc "Add the summary (counts per zone and per reason, top reasons) to the audit result."
  def summarise(audit) do
    quests = audit.quests

    per_zone =
      for z <- Scope.selected_zones() do
        qs = Enum.filter(quests, &(&1.zone == z.key))
        ms = Enum.filter(audit.path_missions, &(&1.zone == z.key))

        %{
          zone: z.key,
          name: z.name,
          quests: length(qs),
          ok: count(qs, "ok"),
          at_risk: count(qs, "at_risk"),
          blocked: count(qs, "blocked"),
          path_missions: length(ms),
          path_missions_blocked: count(ms, "blocked")
        }
      end

    summary = %{
      quests: length(quests),
      quests_ok: count(quests, "ok"),
      quests_at_risk: count(quests, "at_risk"),
      quests_blocked: count(quests, "blocked"),
      objectives: Enum.sum(Enum.map(quests, &length(&1.objectives))),
      path_missions: length(audit.path_missions),
      path_missions_ok: count(audit.path_missions, "ok"),
      path_missions_blocked: count(audit.path_missions, "blocked"),
      items: length(audit.items),
      items_usable: Enum.count(audit.items, & &1.usable),
      items_at_risk: count(audit.items, "at_risk"),
      items_blocked: count(audit.items, "blocked"),
      per_zone: per_zone,
      reasons: reasons(audit),
      collect: collect_summary(quests)
    }

    Map.put(audit, :summary, summary)
  end

  defp count(rows, status), do: Enum.count(rows, &(&1.status == status))

  # The collect objectives (CollectItem, VirtualCollect) and their sources (`Audit.collect_sources/2`).
  defp collect_summary(quests) do
    rows = for q <- quests, o <- q.objectives, o.sources != nil, do: {q, o}
    gaps = BezgelorWorld.Sweep.Audit.collect_gaps()

    no_source =
      for {q, o} <- rows, r = Enum.find(o.reasons, &(&1.code == "collect_no_source")) do
        %{
          quest: q.id,
          title: q.title,
          level: q.level,
          zone: q.zone,
          objective: o.id,
          type: o.type_name,
          item: o.data,
          detail: r.detail,
          gap: Map.get(gaps, o.id)
        }
      end

    %{
      objectives: length(rows),
      quests: rows |> Enum.map(&elem(&1, 0).id) |> Enum.uniq() |> length(),
      by_source:
        rows
        |> Enum.flat_map(fn {_q, o} -> Map.keys(o.sources) end)
        |> Enum.frequencies()
        |> Enum.sort_by(fn {k, n} -> {-n, k} end),
      no_source: no_source
    }
  end

  # The reason key: the code, refined by what it is about (objective type, effect type, target kind).
  defp key(%{code: code} = r) do
    case Map.get(r, :labels) do
      nil -> code
      [] -> code
      labels -> Enum.map(labels, &"#{code}: #{&1}")
    end
  end

  @doc """
  Reasons ranked by quests (or missions, items) they affect: `[%{key, severity, quests, missions, items, example}]`.
  A quest counts once per key however many objectives carry it. "Blocking" quests are those whose status is
  blocked and that carry the reason; the count is of quests with the reason, blocked or not.
  """
  def reasons(audit) do
    rows =
      Enum.flat_map(audit.quests, fn q -> for r <- q.reasons, k <- List.wrap(key(r)), do: {k, r, {:quest, q.id}} end) ++
        Enum.flat_map(audit.path_missions, fn m -> for r <- m.reasons, k <- List.wrap(key(r)), do: {k, r, {:mission, m.id}} end) ++
        Enum.flat_map(audit.items, fn i -> for r <- i.reasons, k <- List.wrap(key(r)), do: {k, r, {:item, i.item_id}} end)

    rows
    |> Enum.group_by(&elem(&1, 0))
    |> Enum.map(fn {k, entries} ->
      {_, r, _} = hd(entries)
      ids = fn kind -> for({_, _, {^kind, id}} <- entries, uniq: true, do: id) end

      %{
        key: k,
        severity: r.severity,
        quests: length(ids.(:quest)),
        missions: length(ids.(:mission)),
        items: length(ids.(:item)),
        example: r.detail,
        quest_ids: ids.(:quest) |> Enum.sort() |> Enum.take(12)
      }
    end)
    |> Enum.sort_by(&{&1.severity != "blocked", -(&1.quests + &1.missions + &1.items), &1.key})
  end

  # -- writing -----------------------------------------------------------------------------

  def write(audit, base) do
    File.mkdir_p!(Path.dirname(base))
    File.write!(base <> ".json", Jason.encode!(prepare(audit), pretty: true) <> "\n")
    File.write!(base <> ".md", markdown(audit))
    base
  end

  # Drop the heavy Info structs and make everything JSON-safe.
  defp prepare(audit) do
    audit |> Map.update!(:scope, & &1) |> json()
  end

  defp json(%{__struct__: _} = s), do: s |> Map.from_struct() |> json()
  defp json(%{} = m), do: Map.new(m, fn {k, v} -> {k, json(v)} end)
  defp json(l) when is_list(l), do: Enum.map(l, &json/1)
  defp json({a, b}), do: [json(a), json(b)]
  defp json({a, b, c}), do: [json(a), json(b), json(c)]
  defp json(a) when is_atom(a) and a not in [nil, true, false], do: Atom.to_string(a)
  defp json(v), do: v

  defp pct(a, b), do: if(b == 0, do: "-", else: "#{round(a * 100 / b)}%")

  def markdown(audit) do
    s = audit.summary
    date = Date.utc_today()

    """
    # Coverage audit: quests, path missions and quest items (levels 1-15)

    Static audit, generated #{date} (schema `#{audit.schema}`). Nothing here ran a server: every quest
    objective, path mission and quest item in scope was checked against the server's code paths and the
    game data. A quest is **blocked** when a player cannot complete it through this server as it stands,
    **at risk** when the mechanism exists but something it relies on is missing or unproven (a spell effect
    type with no handler), and **ok** otherwise. This is a worklist, not a verdict: the dynamic sweep
    (`coverage-sweep-*`) plays the quests that pass.

    Scope: #{length(audit.scope.zones)} zones, quests up to level #{audit.scope.max_level} (no tradeskill,
    repeatable or contract quests), both factions. Zones are listed in
    `BezgelorWorld.Sweep.Scope.zones/0`.

    ## Headline

    | | Count |
    |---|---|
    | Quests in scope | #{s.quests} (#{s.objectives} objectives) |
    | Blocked | #{s.quests_blocked} (#{pct(s.quests_blocked, s.quests)}) |
    | At risk | #{s.quests_at_risk} (#{pct(s.quests_at_risk, s.quests)}) |
    | Ok | #{s.quests_ok} (#{pct(s.quests_ok, s.quests)}) |
    | Path missions | #{s.path_missions}, #{s.path_missions_blocked} blocked |
    | Quest items | #{s.items} (#{s.items_usable} with a use spell), #{s.items_blocked} blocked, #{s.items_at_risk} at risk |

    ## Top reasons

    Ranked by the number of quests (plus missions, items) they affect; blocking reasons first.

    | Reason | Severity | Quests | Missions | Items | Example |
    |---|---|---|---|---|---|
    #{Enum.map_join(Enum.take(s.reasons, 25), "\n", fn r -> "| `#{r.key}` | #{r.severity} | #{r.quests} | #{r.missions} | #{r.items} | #{cell(r.example)} |" end)}

    ## By zone

    | Zone | Quests | Ok | At risk | Blocked | Path missions | Missions blocked |
    |---|---|---|---|---|---|---|
    #{Enum.map_join(s.per_zone, "\n", fn z -> "| #{z.name} | #{z.quests} | #{z.ok} | #{z.at_risk} | #{z.blocked} | #{z.path_missions} | #{z.path_missions_blocked} |" end)}

    ## Per-quest table

    | Quest | Title | Level | Zone | Faction | Objectives | Status | Reasons |
    |---|---|---|---|---|---|---|---|
    #{quest_rows(audit)}

    ## Path missions that are not ok

    | Mission | Name | Zone | Path | Type | Status | Reasons |
    |---|---|---|---|---|---|---|
    #{mission_rows(audit)}

    ## Collect objectives

    Every collect objective (CollectItem 4, VirtualCollect 32) needs a source, `BezgelorWorld.Sweep.Audit.collect_sources/2`:
    a spawned TargetGroup member the quest's players can kill, use or pass through, a designed collect drop, an item
    pushed on accept, a spawned vendor, or another quest's item reward. #{s.collect.objectives} collect objectives in
    #{s.collect.quests} quests; sources (an objective can have several): #{Enum.map_join(s.collect.by_source, ", ", fn {k, n} -> "#{k} #{n}" end)}.
    With no source: #{length(s.collect.no_source)}.

    | Quest | Title | Level | Zone | Objective | Type | Item | Left on purpose | Why |
    |---|---|---|---|---|---|---|---|---|
    #{collect_rows(s.collect.no_source)}

    ## Quest items

    | Item | Name | Quests | Use spell | Status | Reasons |
    |---|---|---|---|---|---|
    #{item_rows(audit)}

    All quests (including the ok ones, with every objective) are in the JSON file next to this one.

    To reproduce: `cd apps/bezgelor_world && ../../scripts/limited.sh mix test test/sweep/audit_test.exs --include audit`
    (`SWEEP_ZONE=algoroc,celestion` and `SWEEP_QUEST=4023` narrow it; `SWEEP_REPORT` sets the output base name).
    """
  end

  defp cell(text), do: text |> String.replace("|", "/") |> String.replace("\n", " ") |> String.slice(0, 160)

  defp quest_rows(audit) do
    audit.quests
    |> Enum.map_join("\n", fn q ->
      "| #{q.id} | #{cell(q.title || "")} | #{q.level} | #{q.zone} | #{Enum.map_join(q.factions, "/", &(&1 |> Atom.to_string() |> String.upcase() |> String.first()))} | #{length(q.objectives)} | #{q.status} |#{cell(Enum.map_join(Enum.uniq_by(q.reasons, &{&1.code, &1.detail}), "; ", & &1.detail))} |"
    end)
  end

  defp mission_rows(audit) do
    audit.path_missions
    |> Enum.reject(&(&1.status == "ok"))
    |> Enum.map_join("\n", fn m ->
      "| #{m.id} | #{cell(m.name || "")} | #{m.zone} | #{m.path} | #{m.type_name} | #{m.status} | #{cell(Enum.map_join(m.reasons, "; ", & &1.detail))} |"
    end)
  end

  defp collect_rows(rows) do
    Enum.map_join(rows, "\n", fn r ->
      "| #{r.quest} | #{cell(r.title || "")} | #{r.level} | #{r.zone} | #{r.objective} | #{r.type} | #{r.item} | #{if r.gap, do: "yes", else: "no"} | #{String.replace(r.gap || r.detail, "|", "/")} |"
    end)
  end

  defp item_rows(audit) do
    audit.items
    |> Enum.filter(&(&1.usable or &1.status != "ok"))
    |> Enum.map_join("\n", fn i ->
      "| #{i.item_id} | #{cell(i.name || "")} | #{Enum.map_join(Enum.take(i.quests, 3), ", ", & &1.quest)} | #{i.spell4_id || "-"} | #{i.status} | #{cell(Enum.map_join(i.reasons, "; ", & &1.detail))} |"
    end)
  end
end
