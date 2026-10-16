defmodule BezgelorWorld.E2E.CoverageSweepTest do
  @moduledoc """
  Part B of the coverage sweep: every level 1-15 quest in scope that the static audit
  (`test/sweep/audit_test.exs`) does not already mark impossible is played by a fresh headless
  character through the real listeners and handlers (`BezgelorWorld.Sweep.Player`), one quest at a
  time and isolated, and the result per quest and objective is pass, fail-with-reason or
  skipped-with-reason. Written to `docs/community/test-reports/coverage-sweep-<scope>-<date>.{json,md}`.

  Slow and heavy: tagged `:sweep`, excluded from `mix test` by default.

      cd apps/bezgelor_world
      SWEEP_ZONE=northern_wilds LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep

  Environment (all optional):

    * `SWEEP_ZONE` - comma list of zone keys (`BezgelorWorld.Sweep.Scope.zones/0`); default all
    * `SWEEP_QUEST` - comma list of quest ids
    * `SWEEP_FACTION` - `exile` or `dominion` (default: each quest's own)
    * `SWEEP_LIMIT` - at most this many quests
    * `SWEEP_BUDGET_S` - seconds per quest (default 240)
    * `SWEEP_ORACLE` - `1` to check every packet with the client's parser (slow; default off)
    * `SWEEP_REPORT` - output base path without extension
  """
  use ExUnit.Case, async: false
  import BezgelorDb.DataCase, only: [ensure_realm: 0]

  alias BezgelorDb.Repo
  alias BezgelorProtocol.TcpListener
  alias BezgelorWorld.DayOne.LogCapture
  alias BezgelorWorld.Sweep.{Audit, AuditReport, Player, Report, Scope}

  @moduletag :sweep
  @moduletag :database
  @moduletag timeout: :infinity

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_sweep_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_sweep_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_sweep_listener)}
  end

  setup do
    owner = Ecto.Adapters.SQL.Sandbox.start_owner!(Repo, shared: true, ownership_timeout: :infinity)
    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(owner) end)

    # As a live server (see day_one_test.exs).
    saved =
      for key <- [:quest_store, :path_store, :progress_store, :duel_store, :ability_store, :innate_passives, :gm_commands_for_all],
          do: {key, Application.fetch_env(:bezgelor_world, key)}

    Application.put_env(:bezgelor_world, :quest_store, BezgelorWorld.Quest.DbStore)
    Application.put_env(:bezgelor_world, :path_store, BezgelorWorld.Path.DbStore)
    Application.put_env(:bezgelor_world, :progress_store, BezgelorWorld.Progress.DbStore)
    Application.put_env(:bezgelor_world, :duel_store, BezgelorWorld.Duel.DbStore)
    Application.put_env(:bezgelor_world, :ability_store, :db)
    Application.put_env(:bezgelor_world, :innate_passives, true)
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)
    previous_level = LogCapture.attach()

    realm = ensure_realm()
    saved_realm = Application.fetch_env(:bezgelor_realm, :realm_id)
    Application.put_env(:bezgelor_realm, :realm_id, realm.id)

    on_exit(fn ->
      LogCapture.detach(previous_level)

      case saved_realm do
        {:ok, v} -> Application.put_env(:bezgelor_realm, :realm_id, v)
        :error -> Application.delete_env(:bezgelor_realm, :realm_id)
      end

      for {key, value} <- saved do
        case value do
          {:ok, v} -> Application.put_env(:bezgelor_world, key, v)
          :error -> Application.delete_env(:bezgelor_world, key)
        end
      end
    end)

    :ok
  end

  test "play every quest in scope that the audit does not mark impossible", ctx do
    budget_s = String.to_integer(System.get_env("SWEEP_BUDGET_S", "240"))
    oracle = System.get_env("SWEEP_ORACLE") == "1"
    limit = System.get_env("SWEEP_LIMIT")
    only_faction = System.get_env("SWEEP_FACTION")

    audit = Audit.run() |> AuditReport.summarise()
    audited = Map.new(audit.quests, &{&1.id, &1})

    work =
      for q <- Scope.selected_quests(),
          f <- q.factions,
          only_faction in [nil, "", Atom.to_string(f)],
          do: {q, f}

    work = if limit, do: Enum.take(work, String.to_integer(limit)), else: work

    results =
      Enum.map(work, fn {q, f} ->
        a = audited[q.id]

        result =
          cond do
            a && a.status == "blocked" ->
              skipped(q, f, "statically blocked by the audit: " <> (a.reasons |> Enum.filter(&(&1.severity == "blocked")) |> Enum.map(& &1.code) |> Enum.uniq() |> Enum.join(", ")))

            q.zone == "tutorial" ->
              skipped(q, f, "the New Player Experience is a scripted chain (see npe_session_test and the day-one novice start)")

            true ->
              run_isolated(q, f, ctx.port, oracle, budget_s)
          end

        IO.puts("[sweep] #{q.id} #{inspect(q.title)} (#{f}): #{result.status} #{result.duration_s}s #{first_problem(result)}")
        result
      end)

    scope = (System.get_env("SWEEP_ZONE") || "all") |> String.replace(",", "+")
    date = Date.utc_today()

    base =
      System.get_env("SWEEP_REPORT") ||
        Path.expand("../../../../docs/community/test-reports/coverage-sweep-#{scope}-#{date}", __DIR__)

    meta = %{
      date: to_string(date),
      commit: commit(),
      scope: scope,
      oracle: if(oracle, do: "yes", else: "no (SWEEP_ORACLE=1 turns it on)"),
      budget_s: budget_s,
      command: "cd apps/bezgelor_world && SWEEP_ZONE=#{System.get_env("SWEEP_ZONE") || ""} LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep"
    }

    report = Report.build(results, meta)
    Report.write(report, base)
    s = report.summary
    IO.puts("\n[sweep] #{s.runs} runs: #{s.pass} pass, #{s.fail} fail, #{s.skipped} skipped in #{s.seconds} s -> #{base}.{json,md}")

    assert results != [], "nothing selected: check SWEEP_ZONE / SWEEP_QUEST"
  end

  defp skipped(q, f, reason) do
    %{
      quest: q.id,
      title: q.title,
      zone: q.zone,
      faction: Atom.to_string(f),
      level: q.level,
      status: "skipped",
      checks: [%{name: "setup", status: "skipped", detail: reason}],
      objectives: [],
      seeded: [],
      accept_method: nil,
      notes: [],
      duration_s: 0.0,
      server_problems: []
    }
  end

  # One quest in its own process with a hard stop, so a hang loses one quest, not the sweep.
  defp run_isolated(q, f, port, oracle, budget_s) do
    task = Task.async(fn -> Player.run(q, f, port: port, oracle: oracle, budget_ms: budget_s * 1000) end)

    case Task.yield(task, (budget_s + 90) * 1000) || Task.shutdown(task, :brutal_kill) do
      {:ok, result} ->
        result

      _ ->
        %{skipped(q, f, "") | status: "fail", checks: [%{name: "run", status: "fail", detail: "hard timeout (#{budget_s + 90} s): the quest hung"}]}
    end
  end

  defp first_problem(result) do
    fails =
      Enum.filter(result.checks, &(&1.status == "fail")) ++
        Enum.flat_map(result.objectives, fn o -> Enum.filter(o.checks, &(&1.status == "fail")) end)

    case fails do
      [c | _] -> "- #{c.name}: #{String.slice(c.detail, 0, 140)}"
      [] -> ""
    end
  end

  defp commit do
    case System.cmd("git", ["rev-parse", "--short", "HEAD"], stderr_to_stdout: true) do
      {out, 0} -> String.trim(out)
      _ -> "unknown"
    end
  rescue
    _ -> "unknown"
  end
end
