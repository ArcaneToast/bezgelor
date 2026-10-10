defmodule BezgelorCore.EntityIdTest do
  use ExUnit.Case, async: true

  alias BezgelorCore.EntityId

  test "player ids keep the client-verified 0x2000_0000 + character id scheme" do
    assert EntityId.player(1) == 536_870_913
    assert EntityId.type(EntityId.player(1)) == :player
  end

  test "every id fits the uint32 wire field and round-trips its type" do
    for type <- [:creature, :object, :vehicle, :corpse],
        counter <- [0, 1, 12_345, 0x0FFF_FFFF, 0x7FFF_FFFF] do
      id = EntityId.build(type, counter)
      assert id > 0 and id <= 0xFFFF_FFFF
      assert EntityId.type(id) == type
    end
  end

  test "ids of different types never collide" do
    ids =
      for type <- [:creature, :object, :vehicle, :corpse], n <- 0..50, do: EntityId.build(type, n)

    ids = ids ++ Enum.map(1..50, &EntityId.player/1)
    assert length(Enum.uniq(ids)) == length(ids)
  end

  test "type predicates" do
    assert EntityId.creature?(EntityId.build(:creature, 7))
    refute EntityId.player?(EntityId.build(:creature, 7))
    refute EntityId.creature?(0)
    refute EntityId.creature?(0x1_0000_0000)
    assert EntityId.type(nil) == :unknown
  end
end
