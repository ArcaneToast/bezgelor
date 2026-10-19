defmodule BezgelorWorld.Loot.RollerTest do
  @moduledoc """
  The loot roller against the generated tables: what a kill gives, and the
  drop rates over many seeded kills (statistical: each observed rate within a
  tolerance of the configured one).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Loot
  alias BezgelorWorld.Loot.{Config, Profile, Roller}

  # Famished Boreal Snowstalker: a Challenger yeti (solo, standard tier).
  @snowstalker 11441
  # Chompy the Devourer: a solo Prime chompacabra.
  @chompy 23428
  # Stormtalon: a group Prime (dungeon boss), vulcarrion model.
  @stormtalon 17163
  # Amylee Silverstand: a humanoid NPC.
  @amylee 312
  # Elderoot Deathcap: a level 3-4 standard creature in Everstar Grove whose archived
  # Jabbithole page lists item 14400 (Salvaged Machine Parts) at 342 of 2845 drops.
  @elderoot 36_173
  @settler_resource 14_400

  @warrior 1
  @esper 3

  defp config(overrides \\ %{}),
    do: Config.defaults() |> Map.merge(overrides) |> Map.put(:multipliers, %{credits: 1.0, gear: 1.0, junk: 1.0, materials: 1.0})

  defp seeded(seed) do
    :rand.seed(:exsss, {seed, seed * 7 + 1, seed * 13 + 2})
    &:rand.uniform/0
  end

  defp kills(profile, n, opts) do
    rand = seeded(Keyword.get(opts, :seed, 42))
    cfg = Keyword.get(opts, :config, config())
    for _ <- 1..n, do: Roller.roll(profile, config: cfg, classes: Keyword.get(opts, :classes, []), rand: rand)
  end

  test "profiles: rank, group, tier and tagging from Creature2Difficulty" do
    p = Profile.for_creature(@snowstalker, 3)
    assert %Profile{rank: :challenger, group: :solo, tier: :standard, family: "yeti", body: "beast", hard_tag: false} = p
    assert p.weight == 0.8

    assert %Profile{tier: :prime, hard_tag: false} = Profile.for_creature(@chompy, 10)
    assert %Profile{rank: :prime, group: :group, tier: :group_boss, hard_tag: true} = Profile.for_creature(@stormtalon, 20)
    assert %Profile{family: "humanoid", body: "humanoid"} = Profile.for_creature(@amylee, 5)

    assert Profile.rank_group(1) == {:fodder, :solo}
    assert Profile.rank_group(18) == {:prime, :raid20}
    assert Profile.rank_group(19) == {:fodder, :raid40}
    assert Profile.rank_group(0) == {nil, nil}
    assert Profile.for_creature(nil, 3) == nil
  end

  test "credits scale with level squared and the difficulty weight" do
    cfg = config()
    low = Profile.for_creature(@snowstalker, 3)
    high = %{low | level: 30}
    boss = Profile.for_creature(@stormtalon, 30)

    assert_in_delta Roller.base_credits(low, cfg), 1.25 * 9 * 0.8, 0.001
    assert Roller.base_credits(high, cfg) == 100 * Roller.base_credits(low, cfg)
    assert Roller.base_credits(boss, cfg) > 10 * Roller.base_credits(high, cfg)

    # The spread: within +-25% of the base.
    for drops <- kills(high, 200, seed: 1) do
      [%{kind: :cash, count: c}] = Enum.filter(drops, &(&1.kind == :cash))
      assert c >= round(900 * 0.75) and c <= round(900 * 1.25)
    end
  end

  test "a yeti's junk is yeti junk near its level" do
    p = Profile.for_creature(@snowstalker, 3)
    pool = Roller.junk_pool(p, config())
    assert pool != []
    assert Enum.all?(pool, &(&1.pl in -4..5))
    names = Enum.map(pool, & &1.name)
    assert "Chipped Yeti Claw" in names
    assert Enum.all?(names, &String.contains?(&1, "Yeti"))

    # At 40: the power-40/45 grey items.
    pool = Roller.junk_pool(%{p | level: 40}, config())
    assert Enum.all?(pool, &(&1.pl >= 33 and &1.pl <= 42))
  end

  test "humanoids drop humanoid trinkets; families without named junk fall back to their body type" do
    pool = Roller.junk_pool(Profile.for_creature(@amylee, 10), config())
    assert pool != []
    assert Enum.all?(pool, &(&1.type in [234, 236, 239, 250]))
  end

  test "gear is usable by the looter's class and within the level band" do
    p = Profile.for_creature(@chompy, 20)
    cfg = config()
    rand = seeded(3)

    for _ <- 1..50 do
      item = Roller.gear_item(p, 3, cfg, [@esper], rand)
      assert item.rl in 17..20
      assert Loot.usable_by?(item, @esper)
      # Light armor or psyblades only.
      assert item.prof in [8, 262_144]
    end

    warrior = Roller.gear_item(p, 4, cfg, [@warrior], rand)
    assert Loot.usable_by?(warrior, @warrior)
    refute Loot.usable_by?(warrior, @esper)
  end

  test "statistical: drop rates of a standard creature match the configured chances" do
    p = Profile.for_creature(@snowstalker, 10)
    tier = Config.tier(config(), :standard)
    n = 20_000
    all = kills(p, n, seed: 7, classes: [@warrior])

    rate = fn source -> Enum.count(all, fn drops -> Enum.any?(drops, &(&1.source == source)) end) / n end

    assert_in_delta rate.(:credits), 1.0, 0.0
    assert_in_delta rate.(:junk), tier.junk, 0.02
    assert_in_delta rate.(:material), tier.material, 0.02
    assert_in_delta rate.(:sign), tier.sign, 0.006

    gear = all |> List.flatten() |> Enum.filter(&(&1.source == :gear))
    by_q = Enum.frequencies_by(gear, & &1.quality)
    assert_in_delta Map.get(by_q, 3, 0) / n, 0.040, 0.006
    assert_in_delta Map.get(by_q, 4, 0) / n, 0.006, 0.002
    assert Map.get(by_q, 5, 0) / n < 0.002
    assert Enum.all?(gear, &Loot.usable_by?(Loot.gear_item(&1.item_id), @warrior))
  end

  test "statistical: a dungeon boss always drops two pieces, mostly blue" do
    p = Profile.for_creature(@stormtalon, 20)
    n = 2_000
    all = kills(p, n, seed: 11, classes: [@warrior, @esper])
    guaranteed = all |> Enum.map(fn d -> Enum.count(d, &(&1.source == :gear and &1.quality >= 4)) end)
    assert Enum.all?(guaranteed, &(&1 >= 2))

    purple =
      all |> List.flatten() |> Enum.filter(&(&1.source == :gear and &1.quality == 5)) |> length()

    assert_in_delta purple / (2 * n), 0.25, 0.04
  end

  test "realm multipliers scale credits and chances" do
    p = Profile.for_creature(@snowstalker, 10)
    doubled = config() |> Map.put(:multipliers, %{credits: 2.0, gear: 3.0, junk: 1.0, materials: 0.0})
    all = kills(p, 5_000, seed: 5, config: doubled)

    credits = all |> Enum.map(fn d -> d |> Enum.find(&(&1.kind == :cash)) |> Map.fetch!(:count) end)
    assert_in_delta Enum.sum(credits) / length(credits), 2 * 1.25 * 100 * 0.8, 10

    refute Enum.any?(List.flatten(all), &(&1.source in [:material, :sign]))
    greens = all |> List.flatten() |> Enum.count(&(&1.source == :gear and &1.quality == 3))
    assert_in_delta greens / 5_000, 0.12, 0.02
  end

  test "path resources drop at the archived page's share" do
    p = Profile.for_creature(@elderoot, 4)
    cfg = config()
    rand = seeded(17)
    n = 2_000

    drops = for _ <- 1..n, do: Roller.roll(p, config: cfg, rand: rand)

    got =
      for ds <- drops, d <- ds, d.source == :path_resource, d.item_id == @settler_resource, do: d
    # The page's share, 342/2845 = 12.0%, used as the chance per kill.
    assert_in_delta length(got) / n, 342 / 2845, 0.03
    assert Enum.all?(got, &(&1.kind == :item and &1.count == 1 and &1.quality == 2))
  end

  test "path resources are in the table: the source is a reference, the per-kill rate a guess" do
    rows = Loot.path_resource_drops(@elderoot)
    row = Enum.find(rows, &(&1.item_id == @settler_resource))
    assert row.count == 342 and row.of == 2845
    # A share of recorded drops, not of kills.
    assert row.provenance == "guess"
    assert row.basis =~ "elderoot-deathcap-27"
    assert Loot.path_resource_item(@settler_resource).provenance == "reference"
  end

  test "objects and unknown creatures drop nothing" do
    assert Roller.roll(nil) == []
    # Stormtalon's Lair (difficulty 0, a prop model)
    assert Roller.roll(Profile.for_creature(23_700, 20)) == []
  end

  test "roll_quality picks the best band a single draw falls in" do
    bands = [{3, 0.1}, {5, 0.01}, {4, 0.04}]
    assert Roller.roll_quality(bands, 1.0, fn -> 0.005 end) == 5
    assert Roller.roll_quality(bands, 1.0, fn -> 0.02 end) == 4
    assert Roller.roll_quality(bands, 1.0, fn -> 0.10 end) == 3
    assert Roller.roll_quality(bands, 1.0, fn -> 0.2 end) == nil
    assert Roller.roll_quality(bands, 2.0, fn -> 0.2 end) == 3
  end
end
