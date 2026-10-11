defmodule BezgelorWorld.KillLootTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.KillLoot

  @snowstalker 11441

  test "a level 3 yeti drops credits and, half the time, yeti junk near its level" do
    assert %{credits: 11, items: []} = KillLoot.roll(@snowstalker, 3, fn -> 0.9 end)
    assert %{credits: 11, items: [{item, 1}]} = KillLoot.roll(@snowstalker, 3, fn -> 0.1 end)
    # Chipped Yeti Claw (power level 3)
    assert item == 7078
    {:ok, name} = BezgelorData.get_text(elem(BezgelorData.Store.get(:items, item), 1).name_text_id)
    assert name =~ "Yeti"
  end

  test "higher level creatures drop more and higher junk" do
    assert KillLoot.roll(@snowstalker, 30, fn -> 0.9 end).credits > 11
    assert KillLoot.junk_for(@snowstalker, 55) == 7311
  end

  test "creatures without data drop nothing" do
    assert %{credits: 0, items: []} = KillLoot.roll(nil, 3)
    assert %{credits: 0, items: []} = KillLoot.roll(999_999_999, 3, fn -> 0.1 end)
  end
end
