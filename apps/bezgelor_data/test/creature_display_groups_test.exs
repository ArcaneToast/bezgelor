defmodule BezgelorData.CreatureDisplayGroupsTest do
  @moduledoc """
  Creature2 names display and outfit *groups*; ServerEntityCreate carries one
  Creature2DisplayInfo / Creature2OutfitInfo id of the group. Sending the group
  id drew script-spawned creatures as the client's placeholder symbol.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store

  test "a display group resolves to its Creature2DisplayInfo" do
    # Fierce Yeti Icefang (36331), a holdout wave creature: group 24971
    {:ok, yeti} = BezgelorData.get_creature(36_331)
    assert yeti.display_group_id == 24_971
    assert Store.display_info_for_group(24_971) == 22_384

    # the copper money pinata (19830): group 28680
    assert Store.display_info_for_group(28_680) == 26_461
  end

  test "no group or an unknown group is 0" do
    assert Store.display_info_for_group(0) == 0
    assert Store.display_info_for_group(nil) == 0
    assert Store.display_info_for_group(9_999_999) == 0
    assert Store.outfit_info_for_group(0) == 0
  end

  test "a group of several picks by weight" do
    # group 28040: 25453 and 30744, weight 1 each
    assert Store.display_info_for_group(28_040, 0.0) == 25_453
    assert Store.display_info_for_group(28_040, 0.49) == 25_453
    assert Store.display_info_for_group(28_040, 0.5) == 30_744
    assert Store.display_info_for_group(28_040, 1.0) == 25_453
  end

  test "an outfit group resolves to its Creature2OutfitInfo" do
    assert Store.outfit_info_for_group(8170) == 7475
  end
end
