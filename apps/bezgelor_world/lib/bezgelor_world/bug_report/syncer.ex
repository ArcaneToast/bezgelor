defmodule BezgelorWorld.BugReport.Syncer do
  @moduledoc """
  Runs `BezgelorWorld.BugReport.Sync` on a timer (docs/design/bug-reports.md).

  Settings, `config :bezgelor_world, :bug_reports`:

  * `:sync_enabled` - default `false`; on in dev (`config/dev.exs`). Off, the process idles and
    only `sync_now/0` (and `mix bezgelor.bugs.sync`) syncs.
  * `:sync_interval_ms` - default 300 000 (5 minutes).

  The run happens in a task so a slow `br` cannot block anything else; a run still going when the
  next tick arrives is not started twice. When `br` or its workspace is missing the process logs
  one warning and keeps trying quietly: the game never depends on it.
  """
  use GenServer

  alias BezgelorWorld.BugReport.Sync

  require Logger

  @default_interval 300_000

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: Keyword.get(opts, :name, __MODULE__))

  @doc "Sync now and wait for the result (`{:ok, summary}` or `{:error, reason}`)."
  @spec sync_now(GenServer.server()) :: {:ok, map()} | {:error, term()}
  def sync_now(server \\ __MODULE__), do: GenServer.call(server, :sync_now, 120_000)

  @doc "`%{enabled: .., interval_ms: .., last: {:ok, summary} | {:error, reason} | nil, last_at: DateTime | nil, running: ..}`."
  @spec status(GenServer.server()) :: map()
  def status(server \\ __MODULE__), do: GenServer.call(server, :status)

  @impl true
  def init(opts) do
    Logger.metadata(service: :bug_report)
    config = Application.get_env(:bezgelor_world, :bug_reports, [])
    enabled = Keyword.get(opts, :enabled, Keyword.get(config, :sync_enabled, false))
    interval = Keyword.get(opts, :interval_ms, Keyword.get(config, :sync_interval_ms, @default_interval))
    sync_opts = Keyword.get(opts, :sync_opts, [])

    if enabled, do: Process.send_after(self(), :tick, min(interval, 15_000))

    {:ok, %{enabled: enabled, interval_ms: interval, sync_opts: sync_opts, task: nil, last: nil, last_at: nil, waiting: [], warned: false}}
  end

  @impl true
  def handle_call(:status, _from, state) do
    {:reply, %{enabled: state.enabled, interval_ms: state.interval_ms, last: state.last, last_at: state.last_at, running: state.task != nil}, state}
  end

  def handle_call(:sync_now, from, %{task: nil} = state), do: {:noreply, start(%{state | waiting: [from]})}
  def handle_call(:sync_now, from, state), do: {:noreply, %{state | waiting: [from | state.waiting]}}

  @impl true
  def handle_info(:tick, state) do
    Process.send_after(self(), :tick, state.interval_ms)
    {:noreply, if(state.task == nil, do: start(state), else: state)}
  end

  def handle_info({ref, result}, %{task: %Task{ref: ref}} = state) do
    Process.demonitor(ref, [:flush])
    {:noreply, finish(state, result)}
  end

  def handle_info({:DOWN, ref, :process, _pid, reason}, %{task: %Task{ref: ref}} = state),
    do: {:noreply, finish(state, {:error, {:crashed, reason}})}

  def handle_info(_msg, state), do: {:noreply, state}

  defp start(state) do
    opts = state.sync_opts
    task = Task.Supervisor.async_nolink(BezgelorWorld.BugReport.TaskSupervisor, fn -> Sync.run(opts) end)
    %{state | task: task}
  end

  defp finish(state, result) do
    Enum.each(state.waiting, &GenServer.reply(&1, result))

    warned =
      case result do
        {:error, reason} when reason in [:br_not_found, :no_workspace] ->
          unless state.warned,
            do: Logger.warning("[BugReport] the br tracker is not available (#{reason}); reports stay in the database until it is")

          true

        _ ->
          false
      end

    %{state | task: nil, waiting: [], last: result, last_at: DateTime.utc_now(), warned: warned}
  end
end
