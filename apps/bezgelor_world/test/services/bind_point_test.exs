defmodule BezgelorWorld.BindPointTest do
  @moduledoc "Bind points from BindPoint.tbl, Creature2.bindPointId and NexusForever's BindPoint entity spawns."
  use ExUnit.Case, async: true

  alias BezgelorWorld.{BindPoint, Recall}

  test "every BindPoint.tbl row is listed, those with a known place located" do
    rows = BindPoint.rows()
    assert length(rows) == 62
    located = Enum.filter(rows, & &1.located?)
    assert length(located) == map_size(BindPoint.all())
    assert length(located) > 30
  end

  test "Gallow's Transmat Terminal" do
    assert %{
             id: 6,
             creature_id: 10_483,
             world_id: 51,
             zone_id: 21,
             name: "Gallow",
             faction: 1,
             position: {4136.58, -1058.25, -4088.81}
           } = BindPoint.get(6)
  end

  test "Thayd's Transmat Terminal" do
    assert %{id: 21, world_id: 51, zone_id: 122, name: "Thayd", faction: 1} = BindPoint.get(21)
  end

  test "a creature's bind point is Creature2.bindPointId" do
    assert BindPoint.for_creature(10_483) == 6
    assert BindPoint.for_creature(20_897) == 21
    assert BindPoint.for_creature(24_491) == nil
    assert BindPoint.for_creature(nil) == nil
  end

  test "the faction decides who can bind (0 anyone, 1 Exile, 2 Dominion)" do
    exile = 167
    dominion = 166
    assert BindPoint.faction_allowed?(%{faction: 0}, dominion)
    assert BindPoint.faction_allowed?(%{faction: 1}, exile)
    refute BindPoint.faction_allowed?(%{faction: 1}, dominion)
    assert BindPoint.faction_allowed?(%{faction: 2}, dominion)
    refute BindPoint.faction_allowed?(%{faction: 2}, exile)
  end

  test "a recall arrives 3 units in front of the terminal, facing the same way" do
    bind_point = BindPoint.get(6)
    arrival = BindPoint.arrival(bind_point)
    {x, y, z} = bind_point.position
    {ax, ay, az} = arrival.position

    assert arrival.world_id == 51
    assert arrival.zone_id == 21
    assert ay == y
    assert_in_delta :math.sqrt(:math.pow(ax - x, 2) + :math.pow(az - z, 2)), 3.0, 1.0e-6
    assert {yaw, +0.0, +0.0} = arrival.rotation
    assert yaw == bind_point.yaw
  end

  describe "the Recall cooldown" do
    test "20 minutes (SpellCoolDown 168)" do
      assert Recall.cooldown_ms() == 1_200_000
    end

    test "a running cooldown is carried to login for the recall spells that share it" do
      now = ~U[2026-10-11 12:00:00Z]
      ready = DateTime.add(now, 90, :second)

      assert %{8568 => 90_000, 49881 => 90_000} =
               Recall.persisted_cooldowns(%{recall_ready_at: ready}, now)

      assert %{} == Recall.persisted_cooldowns(%{recall_ready_at: now}, now)
      assert %{} == Recall.persisted_cooldowns(%{recall_ready_at: nil}, now)
      assert %{} == Recall.persisted_cooldowns(%{}, now)
    end

    test "the spells the client casts are GameFormula 971 and 972" do
      {:ok, f971} = BezgelorData.Store.get_game_formula(971)
      {:ok, f972} = BezgelorData.Store.get_game_formula(972)
      assert Recall.spell_bind() == f971.dataint0
      assert Recall.spell_house() == f972.dataint0
    end
  end

  test "recall to a house has a hook that answers no residence until housing sets it" do
    assert {:error, :no_residence} = Recall.house_destination(1)
  end
end
