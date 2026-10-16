defmodule BezgelorWorld.Sweep.AuditTest do
  @moduledoc """
  Part A of the coverage sweep: the static audit of quests, path missions and quest items (levels 1-15)
  against the server's code paths. No server, no database; about a minute. Excluded from `mix test`
  by default (`:audit`).

      cd apps/bezgelor_world
      ../../scripts/limited.sh mix test test/sweep/audit_test.exs --include audit

  Environment (all optional): `SWEEP_ZONE` (comma list of zone keys, see `BezgelorWorld.Sweep.Scope.zones/0`),
  `SWEEP_QUEST` (comma list of quest ids), `SWEEP_REPORT` (output base path without extension; default
  `docs/community/test-reports/coverage-audit-<date>` at the umbrella root).
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.Sweep.{Audit, AuditReport}

  @moduletag :audit
  @moduletag timeout: 600_000

  test "audit every quest, path mission and quest item in scope" do
    audit = Audit.run() |> AuditReport.summarise()

    base =
      System.get_env("SWEEP_REPORT") ||
        Path.expand("../../../../docs/community/test-reports/coverage-audit-#{Date.utc_today()}", __DIR__)

    AuditReport.write(audit, base)
    s = audit.summary

    IO.puts(
      "\nquests #{s.quests}: ok #{s.quests_ok}, at risk #{s.quests_at_risk}, blocked #{s.quests_blocked}; " <>
        "missions #{s.path_missions} (#{s.path_missions_blocked} blocked); items #{s.items}\nreport: #{base}.{json,md}"
    )

    assert s.quests > 0
  end
end
