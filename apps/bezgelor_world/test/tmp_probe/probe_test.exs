defmodule ProbeTest do
  use ExUnit.Case
  @moduletag :probe
  test "probe" do
    for {q, f} <- [{6659, :exile}, {6834, :exile}, {10072, :exile}, {5552, :dominion}, {6624, :exile}] do
      {:ok, info} = BezgelorWorld.Quest.Info.get(q) |> then(fn x -> x end)
      IO.inspect({q, BezgelorWorld.Quest.Info.field(info, :prerequisiteId)}, label: "root")
      IO.inspect(BezgelorWorld.Sweep.Planner.plan(q, f), label: "plan #{q}", limit: 30)
    end
  end
end
