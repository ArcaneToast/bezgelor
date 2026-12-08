defmodule BezgelorWorld.EscortNotAttackableTest do
  @moduledoc """
  Fair Trade (6588), player reports 1111, 1233 and 1823: the escorted Stormseeker Arcanist
  (Creature2 31223, Faction2 219 "Friendly To All", the walker of escort_routes.json for objective
  10421) can be attacked and killed by the player escorting it.
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.Faction

  @dominion 166
  @exile 167

  defp may_hurt?(player_faction, creature_id) do
    {:ok, creature} = BezgelorData.Store.get_creature_full(creature_id)

    Faction.units_hostile?(
      %{type: :player, faction: player_faction, reputation: %{}},
      %{type: :creature, creature_id: creature_id, faction: creature.factionId}
    )
  end

  test "a player cannot hurt the escorted Arcanist" do
    refute may_hurt?(@dominion, 31_223)
  end

  test "nor the other Friendly To All walkers of an escort" do
    # Spatial Anomaly (4526), Sera Melfield (5014), Myyn Longweed (8816), Pack Kurg's second (4749).
    for id <- [12_535, 23_393, 51_201, 19_720, 46_664, 56_492],
        faction <- [@dominion, @exile],
        do: refute(may_hurt?(faction, id), "#{id}")
  end

  test "a unit of the same camp that nobody escorts is as before" do
    # The Stormseeker Arcanist Pell Hydris (30507, Faction2 1018): neutral, and no walker.
    assert may_hurt?(@dominion, 30_507)
  end

  test "switched off, the Arcanist is attackable as before" do
    Application.put_env(:bezgelor_world, :escorts_protected, false)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :escorts_protected) end)
    assert may_hurt?(@dominion, 31_223)
  end
end
