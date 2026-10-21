defmodule BezgelorDb.WriteBehind.Writer do
  @moduledoc """
  One character's writer (`BezgelorDb.WriteBehind`): runs the character's
  queued jobs one at a time, in order, retrying a failed one with backoff.

  The jobs are in `BezgelorDb.WriteBehind.Tables`, not in this process, so
  nothing is lost when a writer stops or crashes. A writer with nothing to do
  for `idle_ms` stops: it registers as draining, unregisters its name, runs
  whatever was queued in between and exits. A writer started for the same
  character meanwhile waits for it to exit before running anything, so a
  character's jobs never run out of order.
  """

  use GenServer, restart: :transient, shutdown: 30_000

  alias BezgelorDb.WriteBehind
  alias BezgelorDb.WriteBehind.Tables

  require Logger

  def start_link(opts) do
    character_id = Keyword.fetch!(opts, :character_id)

    GenServer.start_link(__MODULE__, opts,
      name: {:via, Registry, {WriteBehind.registry(), character_id}}
    )
  end

  @impl true
  def init(opts) do
    character_id = Keyword.fetch!(opts, :character_id)
    Process.flag(:trap_exit, true)
    Process.put(:bezgelor_write_behind_writer, true)
    # Database ownership in tests (the sandbox follows $callers).
    Process.put(:"$callers", Keyword.get(opts, :callers, []))
    Logger.metadata(character_id: character_id, service: :write_behind)

    blocked =
      case Registry.lookup(WriteBehind.registry(), {:draining, character_id}) do
        [{pid, _}] when pid != self() -> Process.monitor(pid)
        _ -> nil
      end

    s = WriteBehind.settings()

    state = %{
      character_id: character_id,
      waiters: [],
      attempts: 0,
      backoff: false,
      blocked: blocked,
      settings: s
    }

    send(self(), :poke)
    {:ok, state}
  end

  @impl true
  def handle_info(:poke, state), do: run(state)

  def handle_info(:retry, state), do: run(%{state | backoff: false})

  def handle_info({:DOWN, ref, :process, _pid, _reason}, %{blocked: ref} = state),
    do: run(%{state | blocked: nil})

  def handle_info(:timeout, state) do
    if Tables.count(state.character_id) == 0 and state.waiters == [] and state.blocked == nil,
      do: drain_and_stop(state),
      else: run(state)
  end

  def handle_info(_msg, state), do: idle(state)

  @impl true
  def handle_call({:flush, tags}, from, state) do
    if Tables.pending?(state.character_id, tags) do
      run(%{state | waiters: [{from, tags} | state.waiters]})
    else
      {:reply, :ok, state, idle_ms(state)}
    end
  end

  @impl true
  def terminate(_reason, state) do
    # Shutdown: write what is queued before the Repo goes (bounded by the child's shutdown).
    if state.blocked == nil, do: run_all(state)
    :ok
  end

  # -- running ----------------------------------------------------------------------

  # Run the next job, then come back through the mailbox (new jobs, flushes) for the rest.
  defp run(%{blocked: ref} = state) when ref != nil, do: {:noreply, state}
  defp run(%{backoff: true} = state), do: {:noreply, state}

  defp run(state) do
    case Tables.first_job(state.character_id) do
      nil ->
        state |> reply_waiters() |> idle()

      {seq, job} ->
        state = step(state, seq, job) |> reply_waiters()
        unless state.backoff, do: send(self(), :poke)
        {:noreply, state}
    end
  end

  defp idle(state), do: {:noreply, state, idle_ms(state)}
  defp idle_ms(state), do: state.settings[:idle_ms]

  # One job: skip it if superseded, else attempt it; retry or drop on failure.
  defp step(state, seq, job) do
    cid = state.character_id

    if Tables.superseded?(cid, seq, job.key) do
      Tables.delete_job(cid, seq)
      call_after(job, :superseded)
      state
    else
      started = System.monotonic_time(:millisecond)
      result = attempt(job)
      took = System.monotonic_time(:millisecond) - started

      case result do
        :ok ->
          Tables.delete_job(cid, seq)
          call_after(job, :ok)

          :telemetry.execute(
            [:bezgelor_db, :write_behind, :written],
            %{duration_ms: took, lag_ms: System.monotonic_time(:millisecond) - job.queued_at},
            %{tag: job.tag, character_id: cid}
          )

          %{state | attempts: 0}

        {:error, reason} ->
          attempts = state.attempts + 1
          max = state.settings[:max_attempts]

          if attempts >= max do
            Logger.error(
              "[WriteBehind] #{job.what} for character #{cid} dropped after #{attempts} attempts: #{inspect(reason, limit: 8)}"
            )

            Tables.delete_job(cid, seq)
            call_after(job, {:error, reason})

            :telemetry.execute([:bezgelor_db, :write_behind, :dropped], %{count: 1}, %{
              tag: job.tag,
              character_id: cid
            })

            %{state | attempts: 0}
          else
            delay =
              min(
                state.settings[:base_backoff_ms] * Integer.pow(2, attempts - 1),
                state.settings[:max_backoff_ms]
              )

            Logger.warning(
              "[WriteBehind] #{job.what} for character #{cid} failed (attempt #{attempts}/#{max}), retrying in #{delay} ms: #{inspect(reason, limit: 8)}"
            )

            :telemetry.execute([:bezgelor_db, :write_behind, :retried], %{count: 1}, %{
              tag: job.tag,
              character_id: cid
            })

            Process.send_after(self(), :retry, delay)
            %{state | attempts: attempts, backoff: true}
          end
      end
    end
  end

  @doc false
  # Run a job's function: `:ok` or `{:error, reason}`.
  def attempt(job) do
    case job.fun.() do
      {:error, reason} -> {:error, reason}
      :error -> {:error, :error}
      _ -> :ok
    end
  rescue
    error -> {:error, Exception.message(error)}
  catch
    :exit, reason -> {:error, {:exit, reason}}
    :throw, value -> {:error, {:throw, value}}
  end

  defp call_after(%{after: nil}, _result), do: :ok

  defp call_after(%{after: fun}, result) do
    fun.(result)
  rescue
    error -> Logger.warning("[WriteBehind] after-callback failed: #{Exception.message(error)}")
  end

  defp reply_waiters(%{waiters: []} = state), do: state

  defp reply_waiters(state) do
    {done, waiting} =
      Enum.split_with(state.waiters, fn {_from, tags} ->
        not Tables.pending?(state.character_id, tags)
      end)

    Enum.each(done, fn {from, _} -> GenServer.reply(from, :ok) end)
    %{state | waiters: waiting}
  end

  # Every queued job now, without backoff (shutdown, the last run before an idle stop).
  defp run_all(state) do
    case Tables.first_job(state.character_id) do
      nil ->
        reply_waiters(state)

      {seq, job} ->
        state = step(state, seq, job)

        if state.backoff do
          Process.sleep(min(state.settings[:base_backoff_ms] * state.attempts, 1_000))
          run_all(%{state | backoff: false})
        else
          run_all(state)
        end
    end
  end

  # Idle: hand the name over (a new writer waits for this one), then run whatever
  # was queued while the name was still ours, and stop.
  defp drain_and_stop(state) do
    registry = WriteBehind.registry()
    Registry.register(registry, {:draining, state.character_id}, nil)
    Registry.unregister(registry, state.character_id)
    state = run_all(state)
    {:stop, :normal, %{state | blocked: :stopped}}
  end
end
