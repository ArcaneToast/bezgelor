defmodule BezgelorWorld.TestHelpers do
  @moduledoc """
  Helpers for tests that start zone instances.

  Zone instances live in a global registry under a global supervisor, so a test that
  asserts on "all running instances" must start from a known state: `stop_all_instances/0`
  stops every instance and waits until the registry shows none. (Stopping an instance
  is synchronous, but the registry drops the dead process's entry a moment later; a
  test reading it straight away saw the stale entry.)
  """

  import ExUnit.Assertions, only: [flunk: 1]

  alias BezgelorWorld.Zone.InstanceSupervisor

  @doc "Stops every zone instance and waits until none is registered."
  @spec stop_all_instances() :: :ok
  def stop_all_instances do
    for {zone_id, instance_id, pid} <- InstanceSupervisor.list_instances(), Process.alive?(pid) do
      ref = Process.monitor(pid)
      InstanceSupervisor.stop_instance(zone_id, instance_id)

      receive do
        {:DOWN, ^ref, :process, ^pid, _reason} -> :ok
      after
        5_000 -> flunk("zone instance #{zone_id}/#{instance_id} did not stop")
      end
    end

    wait_until(fn -> InstanceSupervisor.list_instances() == [] end)
  end

  @doc """
  Polls `fun` until it returns true (default 2 s, every 10 ms); flunks otherwise.
  Use it for state that settles asynchronously instead of sleeping a fixed time.
  """
  @spec wait_until((-> boolean()), non_neg_integer()) :: :ok
  def wait_until(fun, timeout \\ 2_000) do
    deadline = System.monotonic_time(:millisecond) + timeout
    do_wait(fun, deadline)
  end

  defp do_wait(fun, deadline) do
    cond do
      fun.() ->
        :ok

      System.monotonic_time(:millisecond) > deadline ->
        flunk("condition not reached in time")

      true ->
        Process.sleep(10)
        do_wait(fun, deadline)
    end
  end
end
