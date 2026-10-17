defmodule BezgelorWorld.Zone.ScriptsTimersTest do
  @moduledoc "Script timers and their hold (`Scripts.hold_timers/3`, for tests that fire hooks by hand)."
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorWorld.Zone.Scripts

  @key {:map, 1, __MODULE__}

  defp scripts do
    Scripts.add(Scripts.new([]), @key, :map, __MODULE__, %{name: "Held"}, nil)
  end

  defp pending, do: for(n <- [:short, :long], receive_timer?(n), do: n)

  defp receive_timer?(name) do
    receive do
      {:script_timer, @key, ^name, _token, _data} -> true
    after
      150 -> false
    end
  end

  test "a timer runs and arrives" do
    s = Scripts.start_timer(scripts(), @key, :short, 10, nil)
    assert pending() == [:short]
    assert is_map(s)
  end

  test "held timers of min_ms or more are dropped, shorter ones keep running" do
    s = scripts() |> Scripts.hold_timers(@key, 500)
    s = Scripts.start_timer(s, @key, :short, 20, nil)
    s = Scripts.start_timer(s, @key, :long, 500, nil)
    assert Map.keys(Scripts.get(s, @key).timers) == [:short]
    assert pending() == [:short]
  end

  test "hold cancels the running timers with that much time left, and release starts timers again" do
    s = scripts() |> Scripts.start_timer(@key, :long, 60_000, nil) |> Scripts.start_timer(@key, :short, 20, nil)
    s = Scripts.hold_timers(s, @key, 1_000)
    assert Map.keys(Scripts.get(s, @key).timers) == [:short]

    # A held start replaces (so cancels) a running timer of the same name.
    s = Scripts.start_timer(s, @key, :short, 5_000, nil)
    assert Scripts.get(s, @key).timers == %{}

    s = s |> Scripts.release_timers(@key) |> Scripts.start_timer(@key, :long, 30, nil)
    assert Map.keys(Scripts.get(s, @key).timers) == [:long]
    assert pending() == [:long]
  end
end
