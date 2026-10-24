defmodule BezgelorWorld.CleanStopTest do
  @moduledoc """
  A clean stop must have time to finish (bez-jio): systemd's `TimeoutStopSec`
  covers the worst case of every step of the stop
  (`BezgelorWorld.Application.stop_budget/0`), the budget is the timeouts the
  code really uses, and the world application stops before the database, so
  what it queues on its way down is written.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorWorld.Application, as: WorldApplication

  @unit Path.expand("../../../../deploy/systemd/bezgelor@.service", __DIR__)

  # TimeoutStopSec in ms: "90", "90s", "3min", "2min 30s".
  defp timeout_stop_ms(unit) do
    [value] = Regex.run(~r/^TimeoutStopSec=(.+)$/m, unit, capture: :all_but_first)

    ~r/(\d+)\s*(min|s)?/
    |> Regex.scan(value)
    |> Enum.map(fn
      [_, n, "min"] -> String.to_integer(n) * 60_000
      [_, n | _] -> String.to_integer(n) * 1_000
    end)
    |> Enum.sum()
  end

  test "systemd waits for the worst case of a clean stop before it kills the VM" do
    budget = WorldApplication.stop_budget()
    needed = budget |> Keyword.values() |> Enum.sum()
    timeout = timeout_stop_ms(File.read!(@unit))

    assert timeout >= needed,
           "TimeoutStopSec in deploy/systemd/bezgelor@.service (#{timeout} ms) is below the " <>
             "worst case of a clean stop (#{needed} ms: #{inspect(budget)})"
  end

  test "the budget is the timeouts the code uses" do
    budget = WorldApplication.stop_budget()

    assert budget[:write_behind] == BezgelorDb.WriteBehind.Writer.shutdown_ms()
    assert budget[:write_behind] == 30_000

    {:ok, zones} =
      :supervisor.get_childspec(BezgelorWorld.Supervisor, BezgelorWorld.Zone.InstanceSupervisor)

    assert budget[:zones] == zones.shutdown
    assert budget[:world_connections] == BezgelorProtocol.TcpListener.connection_shutdown_ms()
  end

  test "TimeoutStopSec is read in seconds and minutes" do
    assert timeout_stop_ms("TimeoutStopSec=90\n") == 90_000
    assert timeout_stop_ms("TimeoutStopSec=3min\n") == 180_000
    assert timeout_stop_ms("TimeoutStopSec=2min 30s\n") == 150_000
  end

  test "the world application stops before the database" do
    # OTP starts an application's dependencies first and stops them after it.
    assert :bezgelor_db in Application.spec(:bezgelor_world, :applications)
  end
end
