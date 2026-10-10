defmodule BezgelorWorld.ItemPropertiesTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.ItemProperties

  # A level-2 Warrior starter kit (the dev Tester's gear): five armor pieces
  # (family 1), a two-handed sword (family 2) and a shield (family 15).
  @chest 81359
  @sword 81346
  @shield 8534

  test "armor gives max health, armor and a little assault rating" do
    props = ItemProperties.properties(@chest)
    assert_in_delta props[7], 150.0, 1.0e-6
    assert_in_delta props[42], 62.5, 1.0e-6
    assert_in_delta props[35], 8.91, 1.0e-6
  end

  test "weapons give assault and support rating split by the item's support power" do
    props = ItemProperties.properties(@sword)
    assert_in_delta props[35], 165.391875, 1.0e-4
    assert_in_delta props[36], 55.130625, 1.0e-4
    refute Map.has_key?(props, 42)
  end

  test "shields give shield capacity, mitigation, regen and reboot time" do
    props = ItemProperties.properties(@shield)
    assert_in_delta props[41], 450.0, 1.0e-6
    assert_in_delta props[175], 0.625, 1.0e-6
    assert_in_delta props[176], 0.15, 1.0e-6
    assert_in_delta props[178], 5125.0, 1.0e-3
  end

  test "sum adds the items' properties; unknown items give nothing" do
    sum = ItemProperties.sum([@chest, @chest, @sword, 999_999_999])
    assert_in_delta sum[35], 2 * 8.91 + 165.391875, 1.0e-4
    assert ItemProperties.properties(999_999_999) == %{}
  end
end
