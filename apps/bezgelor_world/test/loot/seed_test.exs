defmodule BezgelorWorld.Loot.SeedTest do
  @moduledoc """
  The test-only fixed loot seed (`BezgelorWorld.Loot.Seed`): off, the draws are the process's own; on, the same seed and key
  give the same draws, different keys different ones, and the process's own generator is left alone. The over-the-wire
  reward checks that rely on it are in `test/e2e/stormtalons_lair_session_test.exs`, `kel_voreth_group_session_test.exs` and
  `rage_logic_group_session_test.exs`.
  """
  # (async: false: the seed is in the application environment)
  use ExUnit.Case, async: false

  alias BezgelorWorld.Loot.{Config, Profile, Roller, Seed}

  @moduletag :no_client_data

  setup do
    Seed.clear()
    on_exit(&Seed.clear/0)
  end

  defp draws(fun, n), do: for(_ <- 1..n, do: fun.())

  test "without a seed the source is the process's own generator" do
    assert Seed.seed() == nil
    assert Seed.rand({:kill, 17_163}) == (&:rand.uniform/0)
  end

  test "with a seed, the same key gives the same draws every time; another key or seed gives others" do
    Seed.put!(42)
    a = draws(Seed.rand({:kill, 17_163}), 20)
    assert a == draws(Seed.rand({:kill, 17_163}), 20)
    assert Enum.all?(a, &(&1 >= 0.0 and &1 < 1.0))
    refute a == draws(Seed.rand({:kill, 32_531}), 20)

    Seed.put!(43)
    refute a == draws(Seed.rand({:kill, 17_163}), 20)
  end

  test "a seeded source leaves the process's own generator as it was" do
    Seed.put!(42)
    :rand.seed(:exsss, {1, 2, 3})
    expected = draws(&:rand.uniform/0, 5)

    :rand.seed(:exsss, {1, 2, 3})
    _ = draws(Seed.rand({:roll, 17_163, 8361, 0}), 50)
    assert draws(&:rand.uniform/0, 5) == expected
  end

  test "the roller with a seeded source gives the same credits for the same kill" do
    Seed.put!(7)
    # Credits only (no table is read): the spread is the draw.
    standard = %{junk: 0.0, material: 0.0, sign: 0.0, gear: [], gear_rolls: 0}
    config = Map.put(Config.defaults(), :tiers, %{standard: standard})

    profile = %Profile{
      level: 20,
      tier: :standard,
      weight: 1.0,
      family: "humanoid",
      body: "humanoid"
    }

    roll = fn key -> Roller.roll(profile, config: config, rand: Seed.rand(key)) end

    assert [%{kind: :cash, count: credits}] = roll.({:kill, 1})

    assert roll.({:kill, 1}) == [
             %{kind: :cash, item_id: 1, count: credits, quality: 0, source: :credits}
           ]

    assert Enum.uniq(for(k <- 1..10, do: roll.({:kill, k}))) |> length() > 1
  end

  test "a seed is an integer" do
    assert_raise ArgumentError, fn -> Seed.put!("42") end
  end
end
