defmodule Bezgelor.Events.Buffer do
  @moduledoc """
  The per-node event buffer (design: pipeline).

  `push/1` is called in the emitting process: it checks a shared `:counters`
  slot of queued events and sends one message. Past `max_pending` (default
  50 000) the event is dropped and counted instead, so a stalled database can
  never grow memory without bound; F9's `events_dropped` alert watches the
  count.

  The buffer collects events and writes them through the sink
  (`Bezgelor.Events.Sink`) every `flush_ms` (1 s) or every `batch_size`
  (500) events, whichever comes first. A sink error loses that batch (logged,
  counted as `failed`): retrying would mean queueing without bound.

  Settings: `config :bezgelor_events, :buffer, max_pending: 50_000,
  batch_size: 500, flush_ms: 1_000`; the sink is `config :bezgelor_events,
  :sink` (default `Bezgelor.Events.Sink.Postgres`; tests use
  `Bezgelor.Events.Sink.Memory`).
  """

  use GenServer

  alias Bezgelor.Events.{Event, Taxonomy}

  require Logger

  @counters_key {__MODULE__, :counters}
  # :counters slots
  @pending 1
  @dropped 2
  @written 3
  @failed 4
  @debug_written 5
  @rollups_written 6

  @defaults [max_pending: 50_000, batch_size: 500, flush_ms: 1_000]

  @doc "The effective settings."
  @spec settings() :: keyword()
  def settings, do: Keyword.merge(@defaults, Application.get_env(:bezgelor_events, :buffer, []))

  @doc "The configured sink module."
  @spec sink() :: module()
  def sink, do: Application.get_env(:bezgelor_events, :sink, Bezgelor.Events.Sink.Postgres)

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: __MODULE__)

  @doc false
  # Created by the application before the buffer starts, so emitters never race it.
  def init_counters do
    case :persistent_term.get(@counters_key, nil) do
      nil -> :persistent_term.put(@counters_key, :counters.new(6, [:write_concurrency]))
      _ -> :ok
    end

    :persistent_term.put({__MODULE__, :max_pending}, settings()[:max_pending])
  end

  @doc "Queue an item (`{:event | :debug, at_us, name, attrs}`). Never blocks."
  @spec push(tuple()) :: :ok
  def push(item) do
    case :persistent_term.get(@counters_key, nil) do
      nil ->
        :ok

      ref ->
        cond do
          :counters.get(ref, @pending) >= :persistent_term.get({__MODULE__, :max_pending}, 50_000) ->
            :counters.add(ref, @dropped, 1)

          pid = Process.whereis(__MODULE__) ->
            :counters.add(ref, @pending, 1)
            send(pid, item)

          true ->
            :counters.add(ref, @dropped, 1)
        end

        :ok
    end
  end

  @doc "Counts since start (see `Bezgelor.Events.stats/0`)."
  @spec stats() :: map()
  def stats do
    case :persistent_term.get(@counters_key, nil) do
      nil ->
        %{pending: 0, dropped: 0, written: 0, failed: 0, debug_written: 0, rollups_written: 0}

      ref ->
        %{
          pending: :counters.get(ref, @pending),
          dropped: :counters.get(ref, @dropped),
          written: :counters.get(ref, @written),
          failed: :counters.get(ref, @failed),
          debug_written: :counters.get(ref, @debug_written),
          rollups_written: :counters.get(ref, @rollups_written)
        }
    end
  end

  @doc false
  def count_rollups(n), do: add(@rollups_written, n)

  @doc "Write what is buffered now; returns `stats/0`."
  @spec flush() :: map()
  def flush do
    if Process.whereis(__MODULE__), do: GenServer.call(__MODULE__, :flush, 30_000)
    stats()
  end

  # -- server -------------------------------------------------------------------------

  @impl true
  def init(_opts) do
    Process.flag(:trap_exit, true)
    Logger.metadata(service: :events)
    # The memory sink's table lives as long as the buffer (tests read it).
    if sink() == Bezgelor.Events.Sink.Memory, do: Bezgelor.Events.Sink.Memory.ensure()
    s = settings()
    {:ok, schedule(%{events: [], debug: [], n: 0, batch_size: s[:batch_size], flush_ms: s[:flush_ms], timer: nil})}
  end

  @impl true
  def handle_info({kind, at, name, attrs}, state) when kind in [:event, :debug] do
    add(@pending, -1)

    state =
      case kind do
        :event -> %{state | events: [{at, name, attrs} | state.events], n: state.n + 1}
        :debug -> %{state | debug: [{at, name, attrs} | state.debug], n: state.n + 1}
      end

    if state.n >= state.batch_size, do: {:noreply, write(state)}, else: {:noreply, state}
  end

  def handle_info(:flush, state), do: {:noreply, schedule(write(%{state | timer: nil}))}
  def handle_info(_msg, state), do: {:noreply, state}

  @impl true
  def handle_call(:flush, _from, state) do
    state = drain_mailbox(state)
    {:reply, :ok, write(state)}
  end

  @impl true
  def terminate(_reason, state) do
    state |> drain_mailbox() |> write()
    :ok
  end

  defp drain_mailbox(state) do
    receive do
      {:event, at, name, attrs} ->
        add(@pending, -1)
        drain_mailbox(%{state | events: [{at, name, attrs} | state.events], n: state.n + 1})

      {:debug, at, name, attrs} ->
        add(@pending, -1)
        drain_mailbox(%{state | debug: [{at, name, attrs} | state.debug], n: state.n + 1})
    after
      0 -> state
    end
  end

  defp schedule(state), do: %{state | timer: Process.send_after(self(), :flush, state.flush_ms)}

  defp write(%{n: 0} = state), do: state

  defp write(state) do
    sink = sink()
    events = build(state.events, &Event.to_row/3)
    debug = build(state.debug, &Event.to_debug_row/3)
    write_rows(sink, :write_events, events, @written)
    write_rows(sink, :write_debug, debug, @debug_written)
    %{state | events: [], debug: [], n: 0}
  end

  defp build(items, fun) do
    items
    |> Enum.reverse()
    |> Enum.flat_map(fn {at, name, attrs} ->
      case Taxonomy.fetch(name) do
        nil ->
          []

        entry ->
          try do
            [fun.(entry, attrs, at)]
          rescue
            error ->
              Logger.warning("[Events] could not build #{entry.type}: #{Exception.message(error)}")
              []
          end
      end
    end)
  end

  defp write_rows(_sink, _fun, [], _slot), do: :ok

  defp write_rows(sink, fun, rows, slot) do
    case safe(fn -> apply(sink, fun, [rows]) end) do
      :ok ->
        add(slot, length(rows))

      {:error, reason} ->
        add(@failed, length(rows))
        Logger.warning("[Events] sink #{inspect(sink)}.#{fun} lost #{length(rows)} rows: #{inspect(reason, limit: 5)}")
    end
  end

  defp safe(fun) do
    case fun.() do
      :ok -> :ok
      {:error, reason} -> {:error, reason}
      other -> {:error, {:unexpected, other}}
    end
  rescue
    error -> {:error, Exception.message(error)}
  catch
    :exit, reason -> {:error, {:exit, reason}}
  end

  defp add(slot, n) do
    case :persistent_term.get(@counters_key, nil) do
      nil -> :ok
      ref -> :counters.add(ref, slot, n)
    end
  end
end
