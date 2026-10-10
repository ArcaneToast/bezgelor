defmodule BezgelorWorld.Spell.ThresholdTest do
  @moduledoc """
  Threshold (multi-tap) spells in the Caster: Relentless Strikes (Spell4 32078,
  thresholdTime 4000 ms, Spell4Thresholds 32079 then 32080) and Rampage (58524,
  8 s cooldown, three follow-ups). Every packet is checked against the client's
  parser.
  """
  use ExUnit.Case, async: true

  alias BezgelorProtocol.ClientOracle
  alias BezgelorWorld.Spell.Caster

  @relentless_base 18309
  @rampage_base 37968
  @unit %{guid: 0x2000_0001, position: {1.0, 2.0, 3.0}, rotation: {1.5, 0.0, 0.0}}

  defp press(caster, base, now) do
    {caster, actions} = Caster.cast(caster, %{spell4_base_id: base}, @unit, now)

    for {_, opcode, payload} <- actions, is_binary(payload),
        do: assert({^opcode, :ok} = {opcode, ClientOracle.accepts?(opcode, payload)})

    # Run the cast (instant) so it's no longer pending.
    caster =
      Enum.reduce(actions, caster, fn
        {:schedule, 0, id}, caster -> elem(Caster.execute(caster, id, @unit, now), 0)
        _, caster -> caster
      end)

    {caster, actions}
  end

  defp ops(actions), do: for(a <- actions, do: elem(a, 1))

  # Press and report which spell4 the press cast (from its pending entry).
  defp cast_spell(caster, base, now) do
    {caster, actions} = Caster.cast(caster, %{spell4_base_id: base}, @unit, now)
    spell = for({:schedule, 0, id} <- actions, do: caster.pending[id].spell4.id) |> List.first()
    {caster, actions, spell}
  end

  test "Relentless Strikes chains 32078 -> 32079 -> 32080, then starts over" do
    {c, a, spell} = cast_spell(Caster.new(), @relentless_base, 0)
    assert spell == 32078
    assert :server_spell_threshold_start in ops(a)
    assert {:schedule_threshold, 4000, 32078} in a

    {c, a, spell} = cast_spell(c, @relentless_base, 800)
    assert spell == 32079
    assert :server_spell_threshold_update in ops(a)
    assert c.pending |> Map.values() |> Enum.any?(&(&1.root_spell4_id == 32078))

    {c, a, spell} = cast_spell(c, @relentless_base, 1600)
    assert spell == 32080
    assert [:server_spell_threshold_update, :server_spell_threshold_clear] =
             Enum.filter(ops(a), &(&1 in [:server_spell_threshold_update, :server_spell_threshold_clear]))

    {_c, a, spell} = cast_spell(c, @relentless_base, 2400)
    assert spell == 32078
    assert :server_spell_threshold_start in ops(a)
  end

  test "the window expires: ThresholdClear, and the next press starts over" do
    {c, _a, _} = cast_spell(Caster.new(), @relentless_base, 0)

    assert {^c, []} = Caster.threshold_expired(c, 32078, 3_999)
    {c, a} = Caster.threshold_expired(c, 32078, 4_000)
    assert [:server_spell_threshold_clear] = ops(a)

    {_c, _a, spell} = cast_spell(c, @relentless_base, 4_100)
    assert spell == 32078
  end

  test "Rampage's cooldown starts when its window closes, not on the first press" do
    {c, a} = press(Caster.new(), @rampage_base, 0)
    refute :server_spell_cooldown_start in ops(a)

    # Still inside the window: the second press is Rampage 2, not a cooldown rejection.
    {c, a} = press(c, @rampage_base, 600)
    refute :server_spell_cast_result in ops(a)

    {c, a} = Caster.threshold_expired(c, 58524, 4_000)
    assert [:server_spell_threshold_clear, :server_spell_cooldown_start] = ops(a)

    {_c, a} = Caster.cast(c, %{spell4_base_id: @rampage_base}, @unit, 5_000)
    assert [:server_spell_cast_result] = ops(a)
  end

  test "all threshold packets parse in the client" do
    {c, a1} = press(Caster.new(), @relentless_base, 0)
    {c, a2} = press(c, @relentless_base, 800)
    {_c, a3} = press(c, @relentless_base, 1600)
    assert length(a1 ++ a2 ++ a3) > 6
  end
end
