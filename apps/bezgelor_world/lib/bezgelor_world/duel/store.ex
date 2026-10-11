defmodule BezgelorWorld.Duel.Store do
  @moduledoc """
  Where finished duels are recorded (the duel history and per-character
  standings the portal shows). Written by the zone instance when a duel that
  reached its countdown ends (`BezgelorWorld.Zone.DuelHooks`).

  The implementation is `Application.get_env(:bezgelor_world, :duel_store)`,
  default `BezgelorWorld.Duel.DbStore`. Tests use `BezgelorWorld.Duel.MemoryStore`.
  """

  @type result :: %{
          challenger_id: integer(),
          opponent_id: integer(),
          challenger_name: String.t(),
          opponent_name: String.t(),
          winner_id: integer() | nil,
          loser_id: integer() | nil,
          reason: String.t(),
          cause: String.t(),
          world_id: integer(),
          started_at: DateTime.t(),
          ended_at: DateTime.t(),
          duration_ms: non_neg_integer()
        }

  @callback record(result()) :: :ok

  @doc "The configured implementation."
  @spec impl() :: module()
  def impl, do: Application.get_env(:bezgelor_world, :duel_store, BezgelorWorld.Duel.DbStore)
end

defmodule BezgelorWorld.Duel.DbStore do
  @moduledoc "`BezgelorWorld.Duel.Store` on the database (`BezgelorDb.Duels`)."
  @behaviour BezgelorWorld.Duel.Store

  require Logger

  @impl true
  def record(result) do
    case BezgelorDb.Duels.record(result) do
      {:ok, _} ->
        :ok

      {:error, reason} ->
        Logger.warning("[Duel] saving a duel result failed: #{inspect(reason)}")
        :ok
    end
  end
end

defmodule BezgelorWorld.Duel.MemoryStore do
  @moduledoc """
  `BezgelorWorld.Duel.Store` for tests: nothing is kept; each result is sent
  as `{:duel_recorded, result}` to the processes that called `subscribe/0`.
  """
  @behaviour BezgelorWorld.Duel.Store

  @registry BezgelorWorld.Duel.MemoryStore.Registry

  @impl true
  def record(result) do
    if Process.whereis(@registry) do
      for {pid, _} <- Registry.lookup(@registry, :results),
          do: send(pid, {:duel_recorded, result})
    end

    :ok
  end

  @doc "Receive `{:duel_recorded, result}` for each result recorded from now on."
  def subscribe do
    case Registry.start_link(keys: :duplicate, name: @registry) do
      {:ok, pid} -> Process.unlink(pid)
      {:error, {:already_started, _}} -> :ok
    end

    {:ok, _} = Registry.register(@registry, :results, nil)
    :ok
  end
end
