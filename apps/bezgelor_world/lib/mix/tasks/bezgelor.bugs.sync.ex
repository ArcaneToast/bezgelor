defmodule Mix.Tasks.Bezgelor.Bugs.Sync do
  @shortdoc "Sync player bug reports with the br tracker"

  @moduledoc """
  Files a bead in the `br` tracker for every new player bug report, mirrors the status of the
  beads back to the reports and mails the players about decisions
  (`BezgelorWorld.BugReport.Sync`, docs/design/bug-reports.md).

      mix bezgelor.bugs.sync [--workspace DIR] [--br PATH] [--no-reply]

  * `--workspace DIR` - the directory that holds `.beads/` (default: the nearest one above the
    current directory)
  * `--br PATH` - the `br` executable (default: `br` from PATH)
  * `--no-reply` - do not send the reply mails (file and mirror only)

  The task starts only the database, game data and event stream, not the game server, so it can
  run next to a running server. Mails it stores reach an online player when they next open a
  mailbox; the server's own scheduled sync (`config :bezgelor_world, :bug_reports, sync_enabled:
  true`) pushes them at once.
  """
  use Mix.Task

  @impl true
  def run(args) do
    {opts, _, _} = OptionParser.parse(args, strict: [workspace: :string, br: :string, no_reply: :boolean])

    Mix.Task.run("app.config")
    {:ok, _} = Application.ensure_all_started(:bezgelor_db)
    {:ok, _} = Application.ensure_all_started(:bezgelor_data)
    {:ok, _} = Application.ensure_all_started(:bezgelor_events)

    sync_opts =
      [workspace: opts[:workspace], br_path: opts[:br], reply: not Keyword.get(opts, :no_reply, false)]
      |> Enum.reject(fn {_, v} -> is_nil(v) end)

    result = BezgelorWorld.BugReport.Sync.run(sync_opts)
    Bezgelor.Events.flush()

    case result do
      {:ok, s} ->
        Mix.shell().info("Filed #{s.filed}, adopted #{s.adopted}, status changes #{s.changed}, mailed #{s.mailed}, mail failures #{s.mail_failed}.")

      {:error, reason} ->
        Mix.raise("Sync failed: #{inspect(reason)}")
    end
  end
end
