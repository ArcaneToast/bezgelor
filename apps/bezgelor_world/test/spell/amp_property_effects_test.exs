defmodule BezgelorWorld.Spell.AmpPropertyEffectsTest do
  @moduledoc """
  The AMP effects that change what other spells cost, how long they rest and how much they heal.
  An AMP's augment spell is a lasting UnitPropertyModifier on its owner (Spell.PropertyModifiers);
  these tests give the caster the property the AMP would leave it with and check that the spell
  pipeline reads it:

    * UnitProperty2 136 CooldownReductionModifier: a multiplier on the spell's own cooldown
      (the 18 AMPs "Cooldown Reduction" ranks: -0.05 on the 1.0 default each).
    * UnitProperty2 135 FocusCostModifier: a multiplier on Focus costs (9 AMPs, -0.02 each).
    * UnitProperty2 162 and 163 HealingMultiplierOutgoing and Incoming: multipliers on what a Heal
      restores (the healer's and the healed unit's).

  Each is the identity at the default 1.0, so a character with none of those AMPs casts as before.
  """
  use ExUnit.Case, async: true

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.Spell.{Caster, PlayerProperties}

  @pos {100.0, 0.0, 100.0}
  @yaw 1.5

  # Esper abilities of the level 1 to 6 kit: Mind Over Body (22 Focus, 1250 ms cast, heals) and
  # Phantasmal Armor (45 s cooldown, a shield).
  @mind_over_body 19030
  @phantasmal_armor 19033
  @phantasmal_armor_cooldown_ms 45_000

  defp player(properties) do
    %{
      guid: 0x2000_0001,
      type: :player,
      entity_type: 20,
      position: @pos,
      rotation: {@yaw, 0.0, 0.0},
      hit_radius: 1.0,
      faction: 166,
      level: 6,
      health: 300,
      max_health: 600,
      shield: 0,
      max_shield: 0,
      properties: Map.merge(PlayerProperties.base(3, 6) |> Map.put(36, 100.0) |> Map.put(35, 100.0), properties),
      alive?: true,
      class: 3,
      vitals: %{15 => 1000.0},
      abilities: [],
      action_set: [],
      auras: []
    }
  end

  defp enemy do
    %{
      guid: 0x4000_0001,
      type: :creature,
      entity_type: 0,
      position: Telegraph.point_for_telegraph(@pos, @yaw + :math.pi() / 2, 5.0),
      rotation: {0.0, 0.0, 0.0},
      hit_radius: 1.0,
      faction: 171,
      level: 3,
      health: 5_000,
      max_health: 5_000,
      shield: 0,
      max_shield: 0,
      properties: %{},
      alive?: true,
      vitals: %{}
    }
  end

  # Variance 100%, crit rolls fail.
  defp world(units) do
    counter = :counters.new(1, [])

    %{
      units_near: fn _position, _radius -> units end,
      unit: fn guid -> Enum.find(units, &(&1.guid == guid)) end,
      random: fn
        95, 103 -> 100
        1, 10_000 -> 9_999
        0, _total -> 0
      end,
      effect_id: fn ->
        :counters.add(counter, 1, 1)
        :counters.get(counter, 1)
      end
    }
  end

  # Cast and run the first execution; returns the caster, and the actions of the cast and of it.
  defp cast_and_execute(unit, request, target \\ nil) do
    {c, actions} = Caster.cast(Caster.new(), request, unit, 0)
    [{:schedule, delay, id}] = for {:schedule, _, _} = a <- actions, do: a
    {c, more} = Caster.execute(c, id, unit, delay, world(List.wrap(target)))
    {c, actions ++ more}
  end

  defp cooldown_packets(actions), do: for({_, :server_spell_cooldown_start, bin} <- actions, do: bin)

  describe "CooldownReductionModifier (property 136)" do
    test "a character without it rests the table's cooldown" do
      {c, actions} = cast_and_execute(player(%{}), %{spell4_base_id: @phantasmal_armor})
      assert Map.values(c.cooldowns) == [@phantasmal_armor_cooldown_ms]
      assert [_] = cooldown_packets(actions)
    end

    test "-5% per rank shortens the cooldown the caster rests and the client is told" do
      {c0, a0} = cast_and_execute(player(%{}), %{spell4_base_id: @phantasmal_armor})
      {c1, a1} = cast_and_execute(player(%{136 => 0.85}), %{spell4_base_id: @phantasmal_armor})

      assert Map.values(c0.cooldowns) == [@phantasmal_armor_cooldown_ms]
      assert Map.values(c1.cooldowns) == [round(@phantasmal_armor_cooldown_ms * 0.85)]
      assert cooldown_packets(a1) != cooldown_packets(a0)
      assert length(cooldown_packets(a1)) == 1
    end

    test "a modifier of 0 leaves no cooldown" do
      {c, actions} = cast_and_execute(player(%{136 => 0.0}), %{spell4_base_id: @phantasmal_armor})
      assert c.cooldowns == %{}
      assert cooldown_packets(actions) == []
    end
  end

  describe "FocusCostModifier (property 135)" do
    defp focus_spent(actions), do: for({:modify_vital, _guid, 15, delta} <- actions, do: delta)

    test "without it Mind Over Body costs its 22 Focus" do
      foe = enemy()
      {_c, actions} = cast_and_execute(player(%{}), %{spell4_base_id: @mind_over_body, target_id: foe.guid}, foe)
      assert focus_spent(actions) == [-22]
    end

    test "-2% per rank takes that share off the Focus cost" do
      foe = enemy()

      {_c, actions} =
        cast_and_execute(player(%{135 => 0.94}), %{spell4_base_id: @mind_over_body, target_id: foe.guid}, foe)

      assert [spent] = focus_spent(actions)
      assert_in_delta spent, -22 * 0.94, 1.0e-9
    end

    test "the cost is checked at the scaled amount" do
      foe = enemy()
      # 21.5 Focus: short of 22, enough at 94% of it (20.68).
      poor = %{player(%{}) | vitals: %{15 => 21.5}}
      cheap = %{player(%{135 => 0.94}) | vitals: %{15 => 21.5}}
      request = %{spell4_base_id: @mind_over_body, target_id: foe.guid, client_cast_id: 3}

      {_c, refused} = Caster.cast(Caster.new(), request, poor, 0)
      assert [{:to_caster, :server_spell_cast_result, _}] = refused

      {_c, started} = Caster.cast(Caster.new(), request, cheap, 0)
      assert Enum.any?(started, &match?({:schedule, _, _}, &1))
    end
  end

  describe "HealingMultiplierOutgoing and Incoming (properties 162 and 163)" do
    defp healed(properties) do
      foe = enemy()
      unit = player(properties)
      {_c, actions} = cast_and_execute(unit, %{spell4_base_id: @mind_over_body, target_id: foe.guid}, [foe, unit])
      [amount] = for {:heal, _guid, amount} <- actions, do: amount
      amount
    end

    test "the healer's outgoing multiplier scales a Heal" do
      base = healed(%{})
      assert base > 0
      assert healed(%{162 => 2.0}) == base * 2
    end

    test "the healed unit's incoming multiplier scales it too" do
      base = healed(%{})
      assert healed(%{163 => 1.5}) == trunc(base * 1.5)
    end

    test "an AMP's +1% outgoing is the 1.01 the property ends at" do
      base = healed(%{})
      assert healed(%{162 => 1.01}) == trunc(base * 1.01)
    end
  end
end
