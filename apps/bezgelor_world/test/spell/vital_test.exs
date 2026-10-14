defmodule BezgelorWorld.Spell.VitalTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.Vital

  # Warrior: ResourceMax1 (property 10) = 1000.
  @warrior %{10 => 1000.0}

  test "Kinetic Energy (Resource1) is Stat 3, capped by property 10" do
    assert {:ok, 6, 3, 10} = Vital.resource(6)
    assert :error = Vital.resource(1)
  end

  test "modify adds, clamps to 0..max and reports the stat to send" do
    assert {:changed, %{6 => 180.0}, 3, 180.0} = Vital.modify(%{}, @warrior, 6, 180)
    assert {:changed, %{6 => 1000.0}, 3, 1000.0} = Vital.modify(%{6 => 900.0}, @warrior, 6, 180)
    assert :unchanged = Vital.modify(%{6 => 1000.0}, @warrior, 6, 180)
    # Drain ticks (Augmented Blade: -5) stop at 0.
    assert {:changed, %{6 => +0.0}, 3, +0.0} =
             Vital.modify(%{6 => 3.0}, @warrior, 6, Vital.signed(4_294_967_291))

    # Not a class resource.
    assert :unchanged = Vital.modify(%{}, @warrior, 1, 50)
  end

  test "VitalModifier amounts are signed 32-bit" do
    assert Vital.signed(180) == 180
    assert Vital.signed(4_294_967_291) == -5
    assert Vital.signed(nil) == 0
  end

  test "requirements: eval 2 is at least; other evals aren't enforced" do
    rampage = [[6, 250, 2]]
    assert {:error, 6} = Vital.check_requirements(%{vitals: %{6 => 249.0}}, rampage)
    assert :ok = Vital.check_requirements(%{vitals: %{6 => 250.0}}, rampage)
    assert :ok = Vital.check_requirements(%{}, [[6, 100, 4]])
    assert :ok = Vital.check_requirements(%{}, [])
    assert Vital.cast_result(6) == 0x33
    assert Vital.cast_result(1) == 0xAF
  end

  # -- other classes (Class.vitalEnumResource aliases, costs, regen) -----------

  test "class vitals resolve to their resource slot (Class.vitalEnumResource)" do
    # Medic Actuator (18) is slot 1 = Resource1 (6): Stat 3, ResourceMax_1 (10).
    assert {:ok, 6, 3, 10} = Vital.resource(18, 4)
    # Stalker Suit Power (12) is slot 3 = Resource3 (8): Stat 5, property 12.
    assert {:ok, 8, 5, 12} = Vital.resource(12, 5)
    # Spellslinger Spell Surge (19) is slot 4 = Resource4 (9): Stat 6, property 13.
    assert {:ok, 9, 6, 13} = Vital.resource(19, 7)
    # Engineer Volatility (26) is slot 1.
    assert {:ok, 6, 3, 10} = Vital.resource(26, 2)
    # Focus is Stat 1, capped by BaseFocusPool (5).
    assert {:ok, 15, 1, 5} = Vital.resource(15, 3)
    # A Medic has no Suit Power.
    assert :error = Vital.resource(12, 4)

    # A Medic's Actuators read the same whichever vital names them.
    medic = %{class: 4, vitals: %{6 => 2.0}}
    assert Vital.value(medic, 18) == 2.0
    assert Vital.value(medic, 6) == 2.0
  end

  test "cast results name the class's resource slot" do
    assert Vital.cast_result(18, 4) == 0x33
    assert Vital.cast_result(12, 5) == 0x35
    assert Vital.cast_result(15, 3) == 0xA7
  end

  test "innate costs come from Spell4 (Spell4Casting.json)" do
    # Gamma Rays: 2 Actuators (18). Mind Burst: 1 Psi Point, EMM 4.
    assert [%{vital: 18, amount: 2, emm: 0}] = Vital.costs(29874)
    assert [%{vital: 6, amount: 1, emm: 4}] = Vital.costs(32809)
    # Reverie: 1 Psi Point (EMM 7) and 89 Focus.
    assert [%{vital: 6, amount: 1, emm: 7}, %{vital: 15, amount: 89, emm: 0}] = Vital.costs(33181)
    assert [] = Vital.costs(32078)
  end

  test "an EMM cost spends up to its extra and picks effects by it" do
    costs = Vital.costs(32809)
    esper = fn psi -> %{class: 3, vitals: %{6 => psi}} end

    assert {:error, 6} = Vital.check_costs(esper.(0.0), costs)
    assert {[{6, 1}], 0} = Vital.spend(esper.(1.0), costs)
    assert {[{6, 3}], 2} = Vital.spend(esper.(3.0), costs)
    # Five Psi Points: 1 + the most extra (4).
    assert {[{6, 5}], 4} = Vital.spend(esper.(5.0), costs)

    assert Vital.emm_applies?(%{emmValue: 2}, 2)
    refute Vital.emm_applies?(%{emmValue: 2}, 3)
    assert Vital.emm_applies?(%{emmComparison: 1, emmValue: 2}, 3)
    # No EMM cost: every effect applies.
    assert Vital.emm_applies?(%{emmValue: 4}, nil)
  end

  test "regenerating resources start full and refill per second" do
    # Endurance and Dash (every class) are full here: only the class resource moves.
    full = %{5 => 500.0, 16 => 200.0}
    stalker = BezgelorWorld.Spell.PlayerProperties.base(5, 3)
    assert %{8 => 100.0} = Vital.initial(stalker)
    # 3.5% of 100 per second.
    assert [{8, delta}] = Vital.regen(Map.put(full, 8, 50.0), stalker, true, 1000)
    assert_in_delta delta, 3.5, 0.001
    assert [] = Vital.regen(Map.put(full, 8, 100.0), stalker, true, 1000)

    esper = BezgelorWorld.Spell.PlayerProperties.base(3, 3)
    assert %{15 => 1000.0} = Vital.initial(esper)
    assert [{15, focus}] = Vital.regen(Map.put(full, 15, 0.0), esper, false, 1000)
    assert_in_delta focus, 11.0, 0.001

    # Warriors have no class resource that regenerates (Kinetic Energy only
    # drains); only the sprint meter and Dash.
    assert Vital.initial(BezgelorWorld.Spell.PlayerProperties.base(1, 3)) == full
  end
end
