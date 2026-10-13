defmodule Mix.Tasks.Bezgelor.Bugs.Triage do
  @shortdoc "List untriaged player bug reports with context, duplicates and known guesses"

  @moduledoc """
  Lists the player-report beads nobody has triaged yet, with the report's context, groups likely
  duplicates and flags reports that touch a known guess in `docs/community/wildstar-delta.md`
  (`BezgelorWorld.BugReport.Triage`, docs/design/bug-reports.md). It decides nothing.

      mix bezgelor.bugs.triage [--all] [--delta PATH] [--workspace DIR] [--br PATH]

  * `--all` - every player-report bead, not only the untriaged ones
  * `--delta PATH` - the delta document (default `docs/community/wildstar-delta.md`)

  Sync first (`mix bezgelor.bugs.sync`) so new reports have beads.
  """
  use Mix.Task

  alias BezgelorWorld.BugReport.Triage

  @impl true
  def run(args) do
    {opts, _, _} = OptionParser.parse(args, strict: [all: :boolean, delta: :string, workspace: :string, br: :string])

    Mix.Task.run("app.config")
    {:ok, _} = Application.ensure_all_started(:bezgelor_db)
    {:ok, _} = Application.ensure_all_started(:bezgelor_data)

    br_opts = [all: opts[:all] || false, workspace: opts[:workspace], br_path: opts[:br]] |> Enum.reject(fn {_, v} -> is_nil(v) end)

    case Triage.inbox(br_opts) do
      {:ok, items} ->
        index = if opts[:delta], do: Triage.guess_index(opts[:delta]), else: Triage.guess_index()
        Mix.shell().info(Triage.render(items, index))

      {:error, reason} ->
        Mix.raise("Could not read the tracker: #{inspect(reason)}")
    end
  end
end
