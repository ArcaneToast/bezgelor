defmodule BezgelorWorld.BugReport.Supervisor do
  @moduledoc """
  The processes behind player bug reports (docs/design/bug-reports.md), one failure domain: if
  any of them dies, the game goes on and a report simply has less context or waits to be synced.

  * `Activity` - recent casts and targets per character (ETS owner);
  * `LogBuffer` - the short memory of the server log (ETS owner and `:logger` handler);
  * the task supervisor the sync runs under;
  * `Syncer` - the scheduled sync with the `br` tracker.

  At start it reads the running commit and start time (`Deploy.warm/0`).
  """
  use Supervisor

  def start_link(opts \\ []), do: Supervisor.start_link(__MODULE__, opts, name: __MODULE__)

  @impl true
  def init(_opts) do
    # The commit and start time a fixed report is compared with (the retest queue).
    BezgelorWorld.BugReport.Deploy.warm()

    children = [
      BezgelorWorld.BugReport.Activity,
      BezgelorWorld.BugReport.LogBuffer,
      {Task.Supervisor, name: BezgelorWorld.BugReport.TaskSupervisor},
      BezgelorWorld.BugReport.Syncer
    ]

    Supervisor.init(children, strategy: :one_for_one)
  end
end
