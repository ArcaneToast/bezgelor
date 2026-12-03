defmodule BezgelorWorld.Spell.PrerequisitePositionalConeTest do
  @moduledoc """
  Prerequisite type 108 (positional cones: where the caster stands round its target,
  DB/PositionalRequirement.tbl) and unhandled "not equal" conditions holding.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.{PlayerProperties, Prerequisite}

  @pos {100.0, 0.0, 100.0}
  @yaw 1.5
  @warrior 1

  defp player(level, extra) do
    Map.merge(
      %{
        guid: 0x2000_0001,
        type: :player,
        entity_type: 20,
        class: @warrior,
        race: 1,
        sex: 0,
        position: @pos,
        rotation: {@yaw, 0.0, 0.0},
        hit_radius: 1.0,
        faction: 166,
        level: level,
        health: 1_000,
        max_health: 5_000,
        shield: 0,
        max_shield: 0,
        properties: PlayerProperties.base(@warrior, level) |> Map.put(35, 300.0),
        alive?: true,
        vitals: %{},
        auras: [],
        abilities: [],
        action_set: []
      },
      extra
    )
  end

  describe "unhandled conditions" do
    test "an unhandled \"not equal\" condition holds and its \"equal\" fails (type 56)" do
      unit = player(24, %{})
      refute 56 in Prerequisite.handled_types()
      assert Prerequisite.met?(11_176, unit)
      refute Prerequisite.met?(4_016, unit)
    end
  end

  describe "positional prerequisites (type 108, DB/PositionalRequirement.tbl)" do
    # A point `degrees` round from straight behind the unit at @pos facing @yaw (a unit faces
    # atan2(dx, dz) = yaw + pi, so straight behind is the bearing yaw).
    defp around(degrees) do
      {x, y, z} = @pos
      a = @yaw + degrees * :math.pi() / 180
      %{guid: 7, position: {x + 3.0 * :math.sin(a), y, z + 3.0 * :math.cos(a)}}
    end

    test "7295 / 7296: the caster within the target's 90-degree rear cone (row 1), or not" do
      target = player(24, %{})
      assert Prerequisite.met?(7_295, target, around(0))
      assert Prerequisite.met?(7_295, target, around(-40))
      refute Prerequisite.met?(7_295, target, around(90))
      refute Prerequisite.met?(7_295, target, around(180))
      refute Prerequisite.met?(7_296, target, around(0))
      assert Prerequisite.met?(7_296, target, around(180))
      # With no other unit "=" fails and "!=" holds.
      refute Prerequisite.met?(7_295, target)
      assert Prerequisite.met?(7_296, target)
    end

    test "Stalker Stagger's 5734 / 5735: the caster within the target's 140-degree front (row 53)" do
      target = player(24, %{})
      assert Prerequisite.met?(5_734, target, around(180))
      refute Prerequisite.met?(5_734, target, around(0))
      assert Prerequisite.met?(5_735, target, around(0))
      assert Prerequisite.handled?(5_734)
    end
  end
end
