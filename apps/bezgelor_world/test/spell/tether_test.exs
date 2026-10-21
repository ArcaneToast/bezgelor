defmodule BezgelorWorld.Spell.TetherTest do
  @moduledoc """
  The Tether (CCState 20, `BezgelorWorld.Spell.Tether`) with the real data: its length from the
  CCStateSet row's CCStateAdditionalData (`dataBits07`), the anchor, the circle a creature is held
  in, and the packet a tethered player is sent.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorProtocol.{ClientOracle, PacketReader}
  alias BezgelorWorld.Spell.{AuraEffects, Tether}
  alias BezgelorWorld.Zone.PlayerAuras

  # Tether Mine's tether, Spell4 38861, and its CCStateSet row 84111.
  @tether 38_861
  @row 84_111

  defp row, do: Enum.find(Store.get_spell4_effects(@tether), &(&1.id == @row))

  test "the data: 38861's CCStateSet is a Tether naming CCStateAdditionalData 193, 3 m" do
    row = row()

    assert {row.effectType, row.dataBits00, row.dataBits07, row.durationTime} ==
             {4, 20, 193, 7_500}

    assert %{ccStatesId: 20, dataFloat00: 3.0} = Store.cc_state_additional_data(193)
    assert Tether.tether_length(row) == 3.0
  end

  test "a row naming no CCStateAdditionalData has the client's default, GameFormula 988 (10 m)" do
    assert Tether.tether_length(%{dataBits00: 20}) == 10.0
    assert Tether.tether_length(%{dataBits00: 20, dataBits07: 0}) == 10.0
  end

  test "the Tether aura is anchored on its caster, or on the unit its cast comes from" do
    {:ok, spell4} = Store.get(:spells, @tether)
    caster = %{guid: 7, position: {1.0, 0.0, 1.0}, rotation: {0.0, 0.0, 0.0}}

    aura =
      AuraEffects.aura(row(), 99, spell4, caster, %{
        cc_state: 20,
        tether: Tether.for_effect(row(), caster)
      })

    assert %{anchor_id: 7, anchor_position: {1.0, 0.0, 1.0}, length: 3.0} = aura.tether

    assert %{tether: %{anchor_id: 42, anchor_position: {5.0, 0.0, 5.0}, length: 3.0}} =
             Tether.anchored(aura, %{guid: 42, position: {5.0, 0.0, 5.0}})

    assert Tether.anchored(aura, nil) == aura

    assert Tether.anchored(%{cc_state: 0}, %{guid: 42, position: {5.0, 0.0, 5.0}}) == %{
             cc_state: 0
           }
  end

  test "clamp: inside the circle a spot is kept; outside, it is cut at the circle (height kept)" do
    tether = %{anchor_id: 1, anchor_position: {100.0, 0.0, 100.0}, length: 3.0}
    assert Tether.clamp({101.0, 2.0, 101.0}, tether) == {101.0, 2.0, 101.0}
    assert Tether.clamp({90.0, 4.0, 100.0}, tether) == {97.0, 4.0, 100.0}
    assert Tether.clamp({90.0, 4.0, 100.0}, nil) == {90.0, 4.0, 100.0}
  end

  test "active: the live Tether aura's tether, not an expired one" do
    tether = %{anchor_id: 1, anchor_position: {0.0, 0.0, 0.0}, length: 3.0}

    auras = %{
      1 => %{cc_state: 20, tether: tether, expires_at: 1_000},
      2 => %{cc_state: 2, expires_at: nil}
    }

    assert Tether.active(auras, 999) == tether
    assert Tether.active(auras, 1_000) == nil
    assert Tether.active(%{}, 0) == nil
  end

  test "a tethered player is sent ServerEntityCCTetherUnit naming the anchor, the client accepts it" do
    tether = %{anchor_id: 0x4000_0021, anchor_position: {0.0, 0.0, 0.0}, length: 3.0}

    aura = %{
      effect_unique_id: 5,
      effect_id: @row,
      spell4_id: @tether,
      type: 4,
      cc_state: 20,
      tether: tether,
      caster_guid: 9,
      duration: 7_500,
      persistence: [],
      cast_id: 3
    }

    {_info, out, _changes} = PlayerAuras.apply(%{auras: %{}}, 0x2000_0001, aura, 0)

    assert [bin] = for({:to_player, :server_entity_cc_tether_unit, bin} <- out, do: bin)
    assert {:ok, 0x4000_0021, _} = PacketReader.read_uint32(PacketReader.new(bin))
    assert Enum.any?(out, &match?({:to_all, :server_entity_cc_state_set, _}, &1))

    if ClientOracle.available?() do
      assert :ok = ClientOracle.accepts?(:server_entity_cc_tether_unit, bin)
    end
  end
end
