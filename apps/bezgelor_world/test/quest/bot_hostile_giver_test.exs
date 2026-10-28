defmodule BezgelorWorld.DayOne.HostileGiverTest do
  @moduledoc """
  "Support Training: Healing" (10073) is open to both factions (Quest2 questPlayerFactionEnum
  2), but its giver (70963, Deradune) is a Dominion creature and its objective's TargetGroup
  (14055) holds the Dominion M.A.C. (70966). Every Exile lane of the levelling rounds walked
  into Deradune, took it, and was stuck on "Heal M.A.C. to full health" 0/4: an Exile can't
  heal an enemy (the heal on the Dominion M.A.C. is refused, a Dominion player's is not), and
  no client lets a player talk to an enemy to take the quest. The bot offers a quest only
  from the givers its side can talk to.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.DayOne.Knowledge

  @dominion 166
  @exile 167

  test "the Dominion giver of Support Training: Healing is an enemy to an Exile only" do
    assert Knowledge.hostile_to?(70_963, @exile)
    refute Knowledge.hostile_to?(70_963, @dominion)
    # The Exile twin (10043) and its giver.
    refute Knowledge.hostile_to?(70_962, @exile)
    assert Knowledge.hostile_to?(70_962, @dominion)
  end

  test "a creature that is not in the tables is nobody's enemy" do
    refute Knowledge.hostile_to?(0, @exile)
  end

  test "no quest of a side loses all its givers to the rule" do
    # The rule must not hide quests a side can take: every quest for Exile (enum 0) or for
    # Dominion (enum 1), offered by someone, keeps a giver that side can talk to.
    for {side, enum} <- [{@exile, 0}, {@dominion, 1}],
        world <- BezgelorData.Store.get_all_spawn_zones() |> Enum.map(& &1.world_id) |> Enum.uniq(),
        {quest_id, givers} <- Knowledge.quests_offered(world),
        info = Knowledge.info(quest_id),
        info != nil,
        BezgelorWorld.Quest.Info.field(info, :questPlayerFactionEnum) == enum do
      assert Enum.any?(givers, fn {cid, _} -> not Knowledge.hostile_to?(cid, side) end),
             "quest #{quest_id} in world #{world}: every giver #{inspect(givers)} is an enemy to #{side}"
    end
  end
end
