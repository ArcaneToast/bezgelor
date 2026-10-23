defmodule BezgelorWorld.Spell.UnitTest do
  use ExUnit.Case, async: true

  alias BezgelorCore.Entity
  alias BezgelorWorld.Spell.{PlayerProperties, Unit}

  test "player base properties (NexusForever property_base)" do
    props = PlayerProperties.base(1, 3)
    # Assault / Support Rating 18 per level, base HP 200 per level
    assert props[35] == 54.0
    assert props[36] == 54.0
    assert props[7] == 600.0
    # 5% deflect and crit, 30% glance amount
    assert props[101] == 0.05
    assert props[102] == 0.05
    assert props[195] == 0.3
    # Warrior kinetic energy cap; other classes don't get it
    assert props[10] == 1000.0
    refute Map.has_key?(PlayerProperties.base(5, 3), 10)
  end

  test "a player's unit carries its faction, level and base properties" do
    entity = %Entity{
      guid: 0x2000_0001,
      type: :player,
      level: 3,
      position: {1.0, 2.0, 3.0},
      health: 600,
      max_health: 600
    }

    unit = Unit.from_player(entity, %{faction_id: 166, class: 1, level: 3})

    assert %{guid: 0x2000_0001, type: :player, faction: 166, level: 3, health: 600} = unit
    assert unit.properties[35] == 54.0
    assert Unit.attackable?(unit)
  end

  test "a creature with no model info takes its display's hit radius, else 1.0" do
    # Creature2 71123 (creature2ModelInfoId 0, display 27559: hitRadius 2.0, scale 1.0).
    assert Unit.hit_radius(71_123) == 2.0
    # Creature2 23700 has model info 3160 (hitRadius 1.0): the model path, unchanged.
    assert Unit.hit_radius(23_700) == 1.0
    assert Unit.hit_radius(nil) == 1.0
  end

  test "a creature's unit: spawn faction, model hit radius, attackable by entity type" do
    # Creature2 72051 uses model info 3344 at scale 2.0.
    entity = %Entity{
      guid: 0x4000_0001,
      type: :creature,
      level: 2,
      creature_id: 72051,
      health: 100,
      max_health: 100
    }

    unit =
      Unit.from_creature(%{
        entity: entity,
        template: %{},
        ai: %{state: :idle},
        spawn_def: %{faction1: 171, entity_type: 0}
      })

    assert %{faction: 171, level: 2, health: 100, alive?: true, type: :creature} = unit
    assert unit.hit_radius == BezgelorData.Store.get_model_hit_radius(3344) * 2.0
    assert Unit.attackable?(unit)

    refute Unit.attackable?(%{unit | entity_type: 10})
    refute Unit.from_creature(%{entity: entity, template: %{}, ai: %{state: :dead}}).alive?
  end
end
