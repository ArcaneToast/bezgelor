defmodule BezgelorDb.WriteBehindShutdownTest do
  @moduledoc """
  A clean stop writes everything that is queued (bez-jio).

  The applications are stopped the way a release stops them (`init:stop/0`,
  on SIGTERM from `systemctl stop`): in the reverse of their start order. First
  an application that depends on `bezgelor_db`, as the world server does, here
  a stand-in whose player process queues a save as it stops (a logout during
  the world's shutdown); then `bezgelor_db` itself, whose supervisor stops the
  writers, which write what is queued, before the Repo.

  The test stops and restarts `bezgelor_db`, so it sets the sandbox up itself.
  """
  use ExUnit.Case, async: false

  alias BezgelorDb.{Repo, WriteBehind}

  @moduletag :database

  @app :bezgelor_db_stop_test

  defmodule StandIn do
    @moduledoc false
    use Application

    @impl true
    def start(_type, save),
      do: Supervisor.start_link([{__MODULE__.Player, save}], strategy: :one_for_one)
  end

  defmodule StandIn.Player do
    @moduledoc false
    use GenServer

    def start_link(save), do: GenServer.start_link(__MODULE__, save)

    @impl true
    def init(save) do
      Process.flag(:trap_exit, true)
      {:ok, save}
    end

    # Like a connection's logout on shutdown: the save is queued, not written.
    @impl true
    def terminate(_reason, {cid, fun}) do
      WriteBehind.enqueue(cid, :character, fun, what: "logout save")
      :ok
    end
  end

  setup do
    owner = Ecto.Adapters.SQL.Sandbox.start_owner!(Repo, shared: true)

    on_exit(fn ->
      Application.stop(@app)
      :application.unload(@app)
      {:ok, _} = Application.ensure_all_started(:bezgelor_db)
      # The restarted Repo's pool starts in :auto mode; the suite runs in :manual.
      Ecto.Adapters.SQL.Sandbox.mode(Repo, :manual)
      Process.exit(owner, :kill)
    end)

    :ok
  end

  # A slow write that reports whether the Repo was still there.
  defp job(test, cid, n) do
    fn ->
      Process.sleep(150)
      %{rows: [[1]]} = Repo.query!("SELECT 1")
      send(test, {:ran, cid, n, Process.whereis(Repo) != nil})
      :ok
    end
  end

  test "stopping the applications writes every queued job before the Repo stops" do
    test = self()
    base = -System.unique_integer([:positive]) * 10
    characters = [base - 1, base - 2, base - 3]
    logout = base - 4

    :ok =
      :application.load(
        {:application, @app,
         [
           description: ~c"stand-in for the world server",
           vsn: ~c"0.0.0",
           modules: [],
           registered: [],
           applications: [:kernel, :stdlib, :bezgelor_db],
           mod: {StandIn, {logout, job(test, logout, :logout)}}
         ]}
      )

    {:ok, _} = Application.ensure_all_started(@app)

    for cid <- characters,
        n <- 1..3,
        do: :ok = WriteBehind.enqueue(cid, :inventory, job(test, cid, n))

    assert WriteBehind.pending() >= 7

    # The world first, then the database: what the world queues on its way down is
    # written by the database's writers before its Repo goes.
    :ok = Application.stop(@app)
    assert WriteBehind.pending(logout) == 1
    :ok = Application.stop(:bezgelor_db)

    refute Process.whereis(Repo)

    for cid <- characters, n <- 1..3 do
      assert_received {:ran, ^cid, ^n, true}
    end

    assert_received {:ran, ^logout, :logout, true}
  end
end
