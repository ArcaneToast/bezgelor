defmodule BezgelorWorld.Tradeskills.RulesTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.Tradeskills.Rules

  @mining 13
  @survivalist 15
  @weaponsmith 1
  @cooking 2

  defp t(id, xp \\ 0, active \\ true), do: %{Rules.new(id) | xp: xp, active: active}
  defp ctx(opts \\ []), do: Map.merge(%{cooldown_remaining_s: 0, relearn_count: 0, credits: 0}, Map.new(opts))

  describe "learning" do
    test "the first two primary tradeskills are free" do
      assert {:ok, %{cost: 0, cooldown_s: 0, dropped: nil, relearn: false} = r} = Rules.learn([], @mining, 0, ctx())
      assert {:ok, %{tradeskills: list}} = Rules.learn(r.tradeskills, @weaponsmith, 0, ctx())
      assert Enum.map(Rules.active_primary(list), & &1.tradeskill_id) == [@weaponsmith, @mining]
    end

    test "a third needs a swap" do
      list = [t(@mining), t(@weaponsmith)]
      assert {:error, :max_tradeskills} = Rules.learn(list, @survivalist, 0, ctx())
      assert {:ok, %{dropped: %{tradeskill_id: @mining, active: false}}} = Rules.learn(list, @survivalist, @mining, ctx())
    end

    test "hobbies and auto-learned tradeskills don't count and can't be trained" do
      list = [t(@mining), t(@weaponsmith), t(@cooking), t(20), t(22)]
      assert length(Rules.active_primary(list)) == 2
      assert {:error, :not_trainable} = Rules.learn([], @cooking, 0, ctx())
      assert {:error, :not_trainable} = Rules.learn([], 22, 0, ctx())
    end

    test "refusals" do
      assert {:error, :unknown_tradeskill} = Rules.learn([], 999, 0, ctx())
      assert {:error, :already_known} = Rules.learn([t(@mining)], @mining, 0, ctx())
      assert {:error, :invalid_drop} = Rules.learn([t(@mining), t(@weaponsmith)], @survivalist, @survivalist, ctx())
      assert {:error, :invalid_drop} = Rules.learn([t(@mining), t(@weaponsmith)], @survivalist, @cooking, ctx())

      assert {:error, :relearn_cooldown} =
               Rules.learn([t(@mining), t(@weaponsmith)], @survivalist, @mining, ctx(cooldown_remaining_s: 10))
    end

    test "a swap keeps the dropped tradeskill's XP, and relearning brings it back at its tier's cost" do
      list = [t(@mining, 5000), t(@weaponsmith), t(@survivalist, 0, false)]
      {:ok, r} = Rules.learn(list, @survivalist, @mining, ctx())
      assert %{xp: 5000, active: false} = Enum.find(r.tradeskills, &(&1.tradeskill_id == @mining))

      # Mining at 5000 XP is tier 3: relearnCost 50 000 copper
      assert Rules.relearn_cost(@mining, 5000) == 50_000
      assert {:error, :insufficient_funds} = Rules.learn(r.tradeskills, @mining, @survivalist, ctx(relearn_count: 1, credits: 49_999))

      assert {:ok, %{cost: 50_000, relearn: true, learned: %{xp: 5000}, cooldown_s: 86_400}} =
               Rules.learn(r.tradeskills, @mining, @survivalist, ctx(relearn_count: 1, credits: 60_000))
    end

    test "the first swap starts no cooldown" do
      assert {:ok, %{cooldown_s: 0}} = Rules.learn([t(@mining), t(@weaponsmith)], @survivalist, @mining, ctx(relearn_count: 0))
      assert {:ok, %{cooldown_s: 86_400}} = Rules.learn([t(@mining), t(@weaponsmith)], @survivalist, @mining, ctx(relearn_count: 1))
    end

    test "granted tradeskills: cooking, farming, runecrafting, not fishing" do
      assert Enum.map(Rules.missing_granted([]), & &1.tradeskill_id) == [2, 20, 22]
      assert Rules.missing_granted([t(2), t(20), t(22)]) == []
    end
  end

  describe "tiers and XP" do
    test "tier from XP (TradeskillTier.requiredXp)" do
      assert Rules.tier(@mining, 0) == 1
      assert Rules.tier(@mining, 1200) == 2
      assert Rules.tier(@mining, 56_700) == 5
      assert Rules.tiers([t(@mining, 4500), t(@weaponsmith, 0, false)]) == %{@mining => 3}
    end

    test "XP is capped at the top tier and reports tier changes" do
      assert {%{xp: 1250}, 50, 2, 2} = Rules.add_xp(t(@mining, 1200), 50)
      assert {%{xp: 1200}, 10, 1, 2} = Rules.add_xp(t(@mining, 1190), 10)
      assert {%{xp: 56_700}, 700, 4, 5} = Rules.add_xp(t(@mining, 56_000), 10_000)
      assert {_, 0, 5, 5} = Rules.add_xp(t(@mining, 56_700), 100)
    end

    test "craft and harvest XP come from the tier rows" do
      assert Rules.craft_xp(%{tradeSkillId: @weaponsmith, tier: 1}, :pass) == 10
      assert Rules.craft_xp(%{tradeSkillId: @weaponsmith, tier: 2}, :fail) == 4
      assert Rules.craft_xp(%{tradeSkillId: @weaponsmith, tier: 0}, :pass) == 10
      assert Rules.harvest_xp(@mining, 1) == 60
      assert Rules.harvest_xp(@mining, 2) == 180
      assert Rules.harvest_xp(nil, nil) == 0
    end
  end
end
