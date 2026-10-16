defmodule BezgelorWorld.Sweep.Report do
  @moduledoc """
  Summary, JSON and markdown of the dynamic coverage sweep (`BezgelorWorld.Sweep.Player` results).
  Written to `docs/community/test-reports/coverage-sweep-<scope>-<date>.{json,md}`, schema
  `bezgelor.coverage_sweep.v1`.

  A result per quest and faction: `status` (`pass`, `fail`, `skipped`), `checks` (accept, achieved,
  turn_in, item checks), `objectives` (each with `checks`: progress, progress_update, no_double_count),
  `seeded` (earlier quests written as completed), `accept_method`, `duration_s` and the server's
  warnings during the run. A fail names the step and what was seen; a skip names why.
  """

  @schema "bezgelor.coverage_sweep.v1"

  def schema, do: @schema

  def build(results, meta) do
    %{
      schema: @schema,
      meta: meta,
      summary: summary(results),
      results: results
    }
  end

  defp count(rows, status), do: Enum.count(rows, &(&1.status == status))

  def summary(results) do
    failing =
      for r <- results,
          c <- r.checks ++ Enum.flat_map(r.objectives, fn o -> Enum.map(o.checks, &Map.put(&1, :name, "objective #{o.plan}: #{&1.name}")) end),
          c.status == "fail",
          do: {c.name |> String.replace(~r/\d+/, "N"), r.quest, c.detail}

    reasons =
      failing
      |> Enum.group_by(&elem(&1, 0))
      |> Enum.map(fn {k, rows} ->
        %{key: k, quests: rows |> Enum.map(&elem(&1, 1)) |> Enum.uniq() |> length(), example: elem(hd(rows), 2), quest_ids: rows |> Enum.map(&elem(&1, 1)) |> Enum.uniq() |> Enum.take(10)}
      end)
      |> Enum.sort_by(&{-&1.quests, &1.key})

    skipped_reasons =
      for r <- results, r.status == "skipped", c <- r.checks, c.status == "skipped", reduce: %{} do
        acc -> Map.update(acc, skip_key(c.detail), 1, &(&1 + 1))
      end

    %{
      runs: length(results),
      pass: count(results, "pass"),
      fail: count(results, "fail"),
      skipped: count(results, "skipped"),
      by_zone:
        results
        |> Enum.group_by(& &1.zone)
        |> Map.new(fn {z, rs} -> {z, %{runs: length(rs), pass: count(rs, "pass"), fail: count(rs, "fail"), skipped: count(rs, "skipped")}} end),
      failure_reasons: reasons,
      skip_reasons: skipped_reasons |> Enum.map(fn {k, n} -> %{reason: k, runs: n} end) |> Enum.sort_by(&{-&1.runs, &1.reason}),
      seconds: results |> Enum.map(& &1.duration_s) |> Enum.sum() |> Float.round(1)
    }
  end

  defp skip_key(detail), do: detail |> String.replace(~r/\d+/, "N") |> String.slice(0, 100)

  def write(report, base) do
    File.mkdir_p!(Path.dirname(base))
    File.write!(base <> ".json", Jason.encode!(json(report), pretty: true) <> "\n")
    File.write!(base <> ".md", markdown(report))
    base
  end

  defp json(%{} = m), do: Map.new(m, fn {k, v} -> {k, json(v)} end)
  defp json(l) when is_list(l), do: Enum.map(l, &json/1)
  defp json({a, b}), do: [json(a), json(b)]
  defp json({a, b, c}), do: [json(a), json(b), json(c)]
  defp json(a) when is_atom(a) and a not in [nil, true, false], do: Atom.to_string(a)
  defp json(v), do: v

  defp cell(text), do: (text || "") |> to_string() |> String.replace("|", "/") |> String.replace("\n", " ") |> String.slice(0, 200)

  defp problem_lines(r) do
    case r.objectives |> Enum.flat_map(fn o -> for c <- o.checks, c.status == "fail", do: "#{o.plan} #{o.id}: #{c.name}: #{c.detail}" end) do
      [] -> for c <- r.checks, c.status in ["fail", "skipped"], do: "#{c.name}: #{c.detail}"
      lines -> (for c <- r.checks, c.status == "fail", do: "#{c.name}: #{c.detail}") ++ lines
    end
  end

  def markdown(report) do
    s = report.summary
    m = report.meta

    """
    # Coverage sweep: quests played through the real server (levels 1-15)

    Dynamic sweep, #{m.date} (schema `#{report.schema}`), commit `#{m.commit}`. For each quest in scope that the
    static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
    quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
    kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
    activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
    used up or put on cooldown, and that the quest can be handed in. Scope: #{m.scope}.

    **Packets checked by the client's parser:** #{m.oracle}. **Per-quest time budget:** #{m.budget_s} s.

    ## Result

    | Runs | Pass | Fail | Skipped | Wall time |
    |---|---|---|---|---|
    | #{s.runs} | #{s.pass} | #{s.fail} | #{s.skipped} | #{s.seconds} s |

    ## Failure reasons

    | Step | Quests | Example |
    |---|---|---|
    #{Enum.map_join(s.failure_reasons, "\n", fn r -> "| `#{r.key}` | #{r.quests} | #{cell(r.example)} |" end)}

    ## Skipped

    | Reason | Runs |
    |---|---|
    #{Enum.map_join(Enum.take(s.skip_reasons, 20), "\n", fn r -> "| #{cell(r.reason)} | #{r.runs} |" end)}

    ## Per zone

    | Zone | Runs | Pass | Fail | Skipped |
    |---|---|---|---|---|
    #{Enum.map_join(s.by_zone, "\n", fn {z, c} -> "| #{z} | #{c.runs} | #{c.pass} | #{c.fail} | #{c.skipped} |" end)}

    ## Per quest

    | Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
    |---|---|---|---|---|---|---|---|
    #{Enum.map_join(report.results, "\n", fn r -> "| #{r.quest} | #{cell(r.title)} | #{r.level} | #{r.zone} | #{String.first(r.faction)} | #{r.status} | #{r.duration_s} s | #{cell(Enum.join(Enum.take(problem_lines(r), 3), "; "))} |" end)}

    To reproduce: `#{m.command}`
    """
  end
end
