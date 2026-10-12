defmodule BezgelorWorld.Marketplace.Sweeper do
  @moduledoc """
  The one process that ends commodity orders and auctions when their time is up
  (supervised by `BezgelorWorld.Application`). Every `:marketplace_sweep_ms`
  (30 s by default) it calls `BezgelorWorld.Marketplace.sweep/1` until a call
  finds less than a full batch (at most ten rounds, so a backlog after downtime
  never starves a tick).

  It holds no state that matters: what is due is in the database, every end is
  its own transaction, and an end that was cut short by a crash or a restart is
  found again by the next sweep. The service crashing loses nothing but the time
  until it restarts. Tests turn the timer off (`config :bezgelor_world,
  marketplace_sweep: false`) and call `sweep_now/1`.
  """
  use GenServer

  alias BezgelorWorld.Marketplace

  require Logger

  @default_interval 30_000
  @batch 100
  @max_rounds 10

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: __MODULE__)

  @doc "Sweep now, in the sweeper process; the counts of what ended (tests, the portal)."
  @spec sweep_now(keyword()) :: %{orders: non_neg_integer(), auctions: non_neg_integer()}
  def sweep_now(opts \\ []), do: GenServer.call(__MODULE__, {:sweep, opts}, 120_000)

  @impl true
  def init(_opts) do
    Logger.metadata(service: :marketplace)
    if auto?(), do: schedule()
    {:ok, %{}}
  end

  @impl true
  def handle_call({:sweep, opts}, _from, state), do: {:reply, run(opts), state}

  @impl true
  def handle_info(:tick, state) do
    run([])
    schedule()
    {:noreply, state}
  end

  def handle_info(_msg, state), do: {:noreply, state}

  # Rounds until one finds less than a full batch.
  defp run(opts) do
    Enum.reduce_while(1..@max_rounds, %{orders: 0, auctions: 0}, fn _round, acc ->
      counts = Marketplace.sweep(Keyword.put_new(opts, :limit, @batch))
      acc = %{orders: acc.orders + counts.orders, auctions: acc.auctions + counts.auctions}
      if counts.orders < @batch and counts.auctions < @batch, do: {:halt, acc}, else: {:cont, acc}
    end)
  rescue
    error ->
      Logger.error("[Marketplace] sweep failed: " <> Exception.format(:error, error, __STACKTRACE__))
      %{orders: 0, auctions: 0}
  end

  defp auto?, do: Application.get_env(:bezgelor_world, :marketplace_sweep, true)

  defp schedule, do: Process.send_after(self(), :tick, Application.get_env(:bezgelor_world, :marketplace_sweep_ms, @default_interval))
end
