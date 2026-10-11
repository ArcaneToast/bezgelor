defmodule BezgelorWorld.Appearance.CostumeRulesTest do
  @moduledoc "The dye cost, unlock cost and caps decoded from the client's GameFormula rows."
  use ExUnit.Case, async: true

  alias BezgelorWorld.Appearance.CostumeRules

  describe "dye cost per channel" do
    test "at level 10 a chest channel with a full-price ramp costs the base price" do
      # GameFormula 602 dataint0..2: 384, 256, 128 copper; 5 ^ ((10 - 10) / 10) = 1
      assert CostumeRules.channel_cost(10, 1, 0, 1.0) == 384
      assert CostumeRules.channel_cost(10, 1, 1, 1.0) == 256
      assert CostumeRules.channel_cost(10, 1, 2, 1.0) == 128
    end

    test "it grows by a factor of 5 every 10 levels" do
      assert CostumeRules.channel_cost(20, 1, 0, 1.0) == 384 * 5
      assert CostumeRules.channel_cost(30, 1, 0, 1.0) == 384 * 25
    end

    test "the ramp's multiplier scales it and the result rounds up" do
      # 384 * 0.35 = 134.4
      assert CostumeRules.channel_cost(10, 2, 0, 0.35) == 135
      # level 3: 134.4 * 5 ^ -0.7
      expected = ceil(384 * 0.35 * :math.pow(5.0, -0.7))
      assert CostumeRules.channel_cost(3, 2, 0, 0.35) == expected
    end

    test "the slot decides the factor: chest and legs 1.0, head and shoulders 0.7, feet and hands 0.8" do
      assert CostumeRules.channel_cost(10, 1, 0, 1.0) == 384
      assert CostumeRules.channel_cost(10, 2, 0, 1.0) == 384
      assert CostumeRules.channel_cost(10, 3, 0, 1.0) == ceil(384 * 0.7)
      assert CostumeRules.channel_cost(10, 4, 0, 1.0) == ceil(384 * 0.7)
      assert CostumeRules.channel_cost(10, 5, 0, 1.0) == ceil(384 * 0.8)
      assert CostumeRules.channel_cost(10, 6, 0, 1.0) == ceil(384 * 0.8)
    end

    test "dyeing a weapon is free" do
      assert CostumeRules.channel_cost(50, 20, 0, 1.0) == 0
    end

    test "a charged channel costs at least 1" do
      assert CostumeRules.channel_cost(1, 1, 2, 0.001) == 1
    end
  end

  test "service tokens: a flat 10 (GameFormula 1176)" do
    assert CostumeRules.service_token_price() == 10
  end

  test "unlocking an item costs 75 copper per item level (GameFormula 1204)" do
    assert CostumeRules.unlock_cost(0) == 0
    assert CostumeRules.unlock_cost(38) == 38 * 75
  end

  test "an account can unlock 350 items plus its AdditionalCostumeUnlocks (GameFormula 1203)" do
    assert CostumeRules.max_unlocks(0) == 350
    assert CostumeRules.max_unlocks(100) == 450
  end

  test "armor slots 1-6 and the primary weapon (20) can be in a costume" do
    for slot <- [1, 2, 3, 4, 5, 6, 20], do: assert(CostumeRules.usable_item_slot?(slot))
    for slot <- [nil, 0, 7, 24, 47, 65], do: refute(CostumeRules.usable_item_slot?(slot))
  end

  test "the swap cooldown is 15 seconds" do
    assert CostumeRules.swap_cooldown_ms() == 15_000
  end
end
