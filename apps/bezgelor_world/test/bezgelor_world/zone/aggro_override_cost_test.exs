defmodule BezgelorWorld.Zone.AggroOverrideCostTest do
  @moduledoc """
  A player under a ReputationModify aura carries `:reputation_overrides`, and the idle aggro scan asks of every
  creature near it whether the override leaves that creature at peace. The question needs the creature's faction
  alone, and only of a creature in range: building the whole spell unit for it (every property of its level),
  for thousands of creatures and mostly for ones far out of range, is the whole of a slow tick.
  """
  use ExUnit.Case, async: false

  alias BezgelorCore.{AI, Entity}
  alias BezgelorWorld.Spell.Unit
  alias BezgelorWorld.Zone.CreatureCombat

  import BezgelorWorld.Test.CallCount

  defp creature(position) do
    %{
      entity: %Entity{
        guid: 1,
        type: :creature,
        creature_id: 2,
        faction: 281,
        level: 11,
        position: position,
        health: 1000,
        max_health: 1000
      },
      ai: AI.new(position, wander_enabled: false),
      spawn_def: %{faction1: 281, faction2: 281, entity_type: 0}
    }
  end

  defp player(position) do
    %{
      position: position,
      hit_radius: 1.0,
      faction: 167,
      level: 11,
      alive?: true,
      connection: nil,
      world_id: nil,
      reputation_overrides: %{281 => 32_000}
    }
  end

  test "no unit is built for a creature out of range of a player with an override" do
    c = creature({0.0, 0.0, 0.0})
    players = %{10 => player({200.0, 0.0, 0.0})}

    {answer, built} = calls({Unit, :from_creature, 1}, fn -> CreatureCombat.aggro_target(c, players, c.entity.position) end)

    assert answer == nil
    assert built == 0
  end

  test "nor for one in range" do
    c = creature({0.0, 0.0, 0.0})
    players = %{10 => player({3.0, 0.0, 0.0})}

    {_answer, built} = calls({Unit, :from_creature, 1}, fn -> CreatureCombat.aggro_target(c, players, c.entity.position) end)

    assert built == 0
  end
end
