defmodule BezgelorWorld.Spell.PrimaryTargetReachTest do
  @moduledoc """
  A targeted hit between a player and a creature lands only in reach and in the player's view
  of the creature, the same either way (`BezgelorWorld.Sight.reaches/4`, through
  `Spell.Caster`'s primary target): a Virtual Defense Dagun's swing (Spell4 372, range 5) at a
  player, and a Spellslinger's Pistol Shot (435, the class's auto-attack, range 25) at a
  creature. Report 29's distance, 6.3 m, is in the Dagun's reach (5 + its 2 m hit radius + the
  player's 1 m + the 3 m margin).
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.Caster

  @dagun_swing 372
  @pistol_shot 435

  defp player(position, unseen \\ []) do
    %{
      guid: 0x2000_0001,
      type: :player,
      entity_type: 20,
      position: position,
      rotation: {0.0, 0.0, 0.0},
      hit_radius: 1.0,
      faction: 166,
      level: 3,
      health: 300,
      max_health: 300,
      shield: 0,
      max_shield: 0,
      properties: %{},
      alive?: true,
      unseen: MapSet.new(unseen)
    }
  end

  defp dagun(position) do
    %{
      guid: 0x4000_0001,
      type: :creature,
      entity_type: 0,
      creature_id: 73_465,
      position: position,
      rotation: {0.0, 0.0, 0.0},
      hit_radius: 2.0,
      faction: 1442,
      level: 3,
      health: 250,
      max_health: 250,
      shield: 0,
      max_shield: 0,
      properties: %{},
      alive?: true
    }
  end

  defp world(units) do
    %{
      units_near: fn _position, _radius -> units end,
      unit: fn guid -> Enum.find(units, &(&1.guid == guid)) end,
      # No deflect, no crit, the middle of a damage range (as Spell.DefaultAttackCastTest).
      random: fn
        1, 10_000 -> 9_999
        lo, hi -> div(lo + hi, 2)
      end
    }
  end

  # Cast `spell4_id` from `caster` at `target`; the guids its execution hit.
  defp hit(spell4_id, caster, target) do
    world = world([caster, target])

    {c, actions} =
      Caster.cast(
        Caster.new(),
        %{spell4_id: spell4_id, target_id: target.guid, user_initiated: false},
        caster,
        0
      )

    [id] = for {:schedule, _delay, id} <- actions, do: id
    {_c, actions} = Caster.execute(c, id, caster, 0, world)

    for {:spell_success, ^spell4_id, hit} <- actions,
        guid <- hit,
        guid != caster.guid,
        uniq: true,
        do: guid
  end

  describe "a creature's swing at a player" do
    test "lands at 6.3 m (report 29), not at 20 m" do
      me = player({0.0, 0.0, 0.0})
      assert hit(@dagun_swing, dagun({1.7, 0.0, 6.1}), me) == [me.guid]

      assert hit(@dagun_swing, dagun({20.0, 0.0, 0.0}), me) == []
    end

    test "does not land on a player whose client is not shown the creature" do
      mob = dagun({1.7, 0.0, 6.1})
      unseen = player({0.0, 0.0, 0.0}, [mob.guid])
      assert hit(@dagun_swing, mob, unseen) == []
    end
  end

  describe "a player's shot at a creature" do
    test "lands within the shot's 25 m, not beyond" do
      me = player({0.0, 0.0, 0.0})
      assert hit(@pistol_shot, me, dagun({0.0, 0.0, 25.0})) == [0x4000_0001]
      assert hit(@pistol_shot, me, dagun({0.0, 0.0, 40.0})) == []
    end

    test "does not land on a creature the player's client is not shown" do
      mob = dagun({0.0, 0.0, 10.0})
      assert hit(@pistol_shot, player({0.0, 0.0, 0.0}, [mob.guid]), mob) == []
    end
  end
end
