defmodule BezgelorWorld.Ability.AmpProgressionTest do
  @moduledoc """
  AMP power and ability tier points by level, 1 to 30, for the six classes (checks A and B of
  docs/plans/2026-11-01-amp-per-class-tests.md, section 3), and the level at which each of the
  18 AMP-gated class abilities first becomes takeable.

  Pure data, no process and no database. The expected numbers are the server's own formula
  results (section 8 of the plan: GameFormula 942, base 7 from level 10, +1 per level; one
  tier point per level from 10), not tables copied from the client.

  Set `AMP_TABLE=1` to print the per-class, per-level table.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.{Abilities, Amps, Store}
  alias BezgelorProtocol.AbilityPackets

  @classes [1, 2, 3, 4, 5, 7]
  @levels 1..30

  # Section 8 of the plan: level => unlocked action slots of 0 to 9.
  @slots %{
    1 => 5,
    2 => 5,
    3 => 5,
    4 => 6,
    5 => 7,
    6 => 7,
    7 => 8,
    8 => 8,
    9 => 9
  }

  defp expected_power(level) when level < 10, do: 0
  defp expected_power(level), do: 7 + (level - 10)

  defp expected_tier_points(level) when level < 10, do: 0
  defp expected_tier_points(level), do: level - 9

  defp expected_slots(level), do: Map.get(@slots, level, 10)

  defp ctx(class, level, bonus \\ 0),
    do: %{class: class, level: level, bonus_power: bonus, unlocked: []}

  # Rings 1 with nothing to unlock them: the AMPs a character can take first.
  defp free_ring1(class) do
    Enum.filter(
      Amps.catalog(class),
      &(&1.categoryTier == 0 and &1.eldanAugmentationIdRequired == 0 and &1.item2IdUnlock == 0 and
          &1.powerCost > 0)
    )
  end

  # Sums reachable from `amps` (each used once): %{sum => [amp, ...]}, sums up to `limit`.
  defp reachable(amps, limit) do
    Enum.reduce(amps, %{0 => []}, fn amp, acc ->
      Enum.reduce(acc, acc, fn {sum, picked}, acc2 ->
        new = sum + amp.powerCost

        if new <= limit and not Map.has_key?(acc2, new),
          do: Map.put(acc2, new, [amp | picked]),
          else: acc2
      end)
    end)
  end

  defp gated_rows do
    for class <- @classes,
        entry <- Store.get_class_spell_levels(class),
        entry.prerequisiteId != 0,
        {:ok, %{prerequisiteTypeId0: 227, objectId0: amp}} <- [
          Store.get_prerequisite(entry.prerequisiteId)
        ],
        do: {class, amp, AbilityPackets.spell4_base(entry.spell4Id)}
  end

  # The cheapest legal set that holds a ring 3 AMP (categoryTier 2, nothing required, nothing to inlay):
  # ring 1 power must reach the category's tier 2 cost, and rings 1 plus 2 its tier 3 cost. Searches
  # every ring 1 and ring 2 subset sum for the least total. Returns the ids.
  defp cheapest_set(
         class,
         %{categoryTier: 2, eldanAugmentationIdRequired: 0, item2IdUnlock: 0} = amp
       ) do
    {:ok, cat} = Store.get_eldan_category(amp.eldanAugmentationCategoryId)

    pool = fn tier ->
      Enum.filter(
        Amps.catalog(class),
        &(&1.categoryTier == tier and &1.eldanAugmentationCategoryId == cat.id and
            &1.eldanAugmentationIdRequired == 0 and &1.item2IdUnlock == 0 and &1.powerCost > 0)
      )
    end

    ring1 = reachable(pool.(0), 40)
    ring2 = reachable(pool.(1), 40)

    {_total, picked} =
      for {s1, p1} <- ring1,
          s1 >= cat.tier2CostAmount00,
          {s2, p2} <- ring2,
          s1 + s2 >= cat.tier3CostAmount00 do
        {s1 + s2, p1 ++ p2}
      end
      |> Enum.min_by(&elem(&1, 0))

    [amp.id | Enum.map(picked, & &1.id)]
  end

  defp first_level(ids) do
    cost = Amps.power_used(ids)
    Enum.find(@levels, &(Abilities.amp_power(&1) >= cost)) || :never
  end

  test "AMP power (check A): 0 below level 10, 7 at 10, then +1 per level" do
    for level <- @levels do
      assert Abilities.amp_power(level) == expected_power(level), "level #{level}"
      # bonus power counts from the start level only
      assert Abilities.amp_power(level, 5) ==
               if(level < 10, do: 0, else: expected_power(level) + 5)
    end

    assert Abilities.amp_power(9) == 0
    assert Abilities.amp_power(10) == 7
    assert Abilities.amp_power(15) == 12
    assert Abilities.amp_power(30) == 27
    assert Enum.map(10..30, &Abilities.amp_power/1) == Enum.to_list(7..27)
  end

  test "a set that costs exactly the level's power is legal; one power more is refused (check A)" do
    for class <- @classes, level <- @levels do
      power = expected_power(level)
      pool = free_ring1(class)

      assert {^power, picked} = {power, Map.get(reachable(pool, power), power)},
             "class #{class} level #{level}: no ring 1 set of exactly #{power}"

      ids = Enum.map(picked, & &1.id)
      assert Amps.power_used(ids) == power
      assert Amps.validate(ids, ctx(class, level)) == :ok, "class #{class} level #{level}"

      extra = Enum.find(pool, &(&1.id not in ids))

      assert {:error, :not_enough_power, nil} = Amps.validate([extra.id | ids], ctx(class, level)),
             "class #{class} level #{level}: one AMP more than the power allows"

      # bonus power (admin) opens room for exactly that much, from the start level
      if level >= 10,
        do: assert(Amps.validate([extra.id | ids], ctx(class, level, extra.powerCost)) == :ok)
    end
  end

  test "below level 10 no AMP can be taken (check A, the power is 0)" do
    for class <- @classes, level <- 1..9 do
      assert Amps.validate([], ctx(class, level)) == :ok

      for amp <- Enum.take(free_ring1(class), 5) do
        assert {:error, :not_enough_power, nil} = Amps.validate([amp.id], ctx(class, level))
      end
    end
  end

  test "ability tier points (check B): 0 below level 10, then level - 9" do
    for level <- @levels do
      assert Abilities.tier_points(level) == expected_tier_points(level), "level #{level}"
      assert Abilities.available_tier_points(level, 0, %{}) == expected_tier_points(level)
      assert Abilities.available_tier_points(level, 3, %{}) == expected_tier_points(level) + 3
    end

    assert Abilities.tier_points(10) == 1
    assert Abilities.tier_points(15) == 6
    assert Abilities.tier_points(30) == 21
  end

  test "action slots unlocked by level (slots 0 to 9)" do
    for level <- @levels do
      open = Enum.count(0..9, &Abilities.slot_unlocked?(&1, level))
      assert open == expected_slots(level), "level #{level}"
    end

    refute Abilities.slot_unlocked?(10, 30)
    refute Abilities.slot_unlocked?(11, 30)
  end

  describe "the AMP-gated class abilities" do
    test "each class has 3, and each is takeable at the level its cheapest legal set becomes affordable" do
      rows = gated_rows()
      assert length(rows) == 18

      table =
        for {class, amp_id, _base} <- rows do
          {:ok, gated} = Amps.get(amp_id)
          ids = cheapest_set(class, gated)
          assert amp_id in ids
          cost = Amps.power_used(ids)

          # the floor for a ring 3 AMP with no chain: its own cost plus the power rings 1 and 2 must hold
          {:ok, amp} = Amps.get(amp_id)
          {:ok, cat} = Store.get_eldan_category(amp.eldanAugmentationCategoryId)

          assert {amp.categoryTier, amp.eldanAugmentationIdRequired, amp.item2IdUnlock} ==
                   {2, 0, 0}

          assert cost == amp.powerCost + cat.tier3CostAmount00,
                 "class #{class} AMP #{amp_id}: cost #{cost}, own #{amp.powerCost}, t2 #{cat.tier2CostAmount00}, t3 #{cat.tier3CostAmount00}"

          level = first_level(ids)

          assert is_integer(level),
                 "class #{class} AMP #{amp_id}: not affordable by level 30 (cost #{cost})"

          # affordable exactly at `level`: legal there, refused one level earlier
          assert Amps.validate(ids, ctx(class, level)) == :ok,
                 "class #{class} AMP #{amp_id} at level #{level}"

          if level > 1 do
            assert {:error, :not_enough_power, nil} = Amps.validate(ids, ctx(class, level - 1))
          end

          {class, amp_id, cost, level}
        end

      if System.get_env("AMP_TABLE") == "1",
        do: IO.inspect(table, label: "class, amp, cheapest power, first level", limit: :infinity)

      # All 18 are ring 3 AMPs: 13 power in all (their own 2 on top of the 11 that rings 1 and 2 must
      # hold), and power 13 is reached at level 16, the level the abilities themselves are granted at.
      assert Enum.uniq(for {_class, _amp, cost, level} <- table, do: {cost, level}) == [{13, 16}]
      assert Abilities.amp_power(15) < 13 and Abilities.amp_power(16) == 13

      assert Enum.frequencies(for {class, _amp, _cost, _level} <- table, do: class) ==
               Map.new(@classes, &{&1, 3})
    end
  end

  if System.get_env("AMP_TABLE") == "1" do
    test "print the table" do
      for class <- @classes, level <- @levels do
        IO.puts(
          "class #{class} level #{level}: power #{Abilities.amp_power(level)} tier points #{Abilities.tier_points(level)}"
        )
      end
    end
  end
end
