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

  describe "match_by_name/3" do
    @exile 167
    @dominion 166

    defp terminal(id, name, faction \\ 0),
      do: %{
        id: id,
        name: name,
        faction: faction,
        world_id: 51,
        zone_id: 0,
        position: {0.0, 0.0, 0.0},
        yaw: 0.0,
        creature_id: id
      }

    test "an exact name wins over a prefix and a substring" do
      terminals = [
        terminal(1, "Thayd"),
        terminal(2, "Thayd Station"),
        terminal(3, "Greater Thayd")
      ]

      assert {:ok, %{id: 1}} = BindPoint.match_by_name(terminals, "thayd", @exile)
      assert {:ok, %{id: 1}} = BindPoint.match_by_name(terminals, "Thayd", @exile)
    end

    test "a unique prefix, with the name's spaces and any case" do
      terminals = [terminal(1, "Tempest Refuge"), terminal(2, "Thayd")]
      assert {:ok, %{id: 1}} = BindPoint.match_by_name(terminals, "tempest re", @exile)
      assert {:ok, %{id: 1}} = BindPoint.match_by_name(terminals, "TEMPEST", @exile)
    end

    test "a substring that is neither exact nor a prefix" do
      terminals = [terminal(1, "Tempest Refuge"), terminal(2, "Thayd")]
      assert {:ok, %{id: 1}} = BindPoint.match_by_name(terminals, "refuge", @exile)
    end

    test "several matches name all of them, by id" do
      terminals = [terminal(2, "Thayd Station"), terminal(1, "Thayd Valley")]

      assert {:several, [%{id: 1}, %{id: 2}]} =
               BindPoint.match_by_name(terminals, "thayd", @exile)
    end

    test "the faction splits a shared name" do
      terminals = [terminal(1, "Fort Glory", 2), terminal(2, "Fort Glory", 1)]
      assert {:ok, %{id: 1}} = BindPoint.match_by_name(terminals, "Fort Glory", @dominion)
      assert {:ok, %{id: 2}} = BindPoint.match_by_name(terminals, "Fort Glory", @exile)
      # a faction 0 terminal is open to both, and so loses to a faction-specific one only on ties
      assert {:ok, %{id: 3}} =
               BindPoint.match_by_name(
                 terminals ++ [terminal(3, "Fort Glory", 0)],
                 "Fort Glory",
                 0
               )
    end

    test "nothing matches" do
      terminals = [terminal(1, "Thayd")]
      assert :none = BindPoint.match_by_name(terminals, "nowhere", @exile)
    end
  end

  test "find_by_name/2 over the real terminals" do
    assert {:ok, %{name: "Thayd"}} = BindPoint.find_by_name("thayd", 167)
    assert {:several, terminals} = BindPoint.find_by_name("Fort", 0)
    assert Enum.all?(terminals, &String.starts_with?(&1.name, "Fort"))
    assert :none = BindPoint.find_by_name("Not A Terminal", 167)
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
