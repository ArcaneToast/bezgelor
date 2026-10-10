defmodule BezgelorWorld.Spell.VitalTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.Vital

  # Warrior: ResourceMax1 (property 10) = 1000.
  @warrior %{10 => 1000.0}

  test "Kinetic Energy (Resource1) is Stat 3, capped by property 10" do
    assert {:ok, 3, 10} = Vital.resource(6)
    assert :error = Vital.resource(1)
  end

  test "modify adds, clamps to 0..max and reports the stat to send" do
    assert {:changed, %{6 => 180.0}, 3, 180.0} = Vital.modify(%{}, @warrior, 6, 180)
    assert {:changed, %{6 => 1000.0}, 3, 1000.0} = Vital.modify(%{6 => 900.0}, @warrior, 6, 180)
    assert :unchanged = Vital.modify(%{6 => 1000.0}, @warrior, 6, 180)
    # Drain ticks (Augmented Blade: -5) stop at 0.
    assert {:changed, %{6 => 0.0}, 3, 0.0} =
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
end
