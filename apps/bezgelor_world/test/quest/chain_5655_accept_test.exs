defmodule BezgelorWorld.Quest.Chain5655AcceptTest do
  @moduledoc """
  "The quest was never accepted" in drill 20261105T120747-03194d17 (d03, Exile warrior, overkill gear):
  the chain 5530, 5531, 5532, 5689, 5707 and then 5655 was still on 5689 when the 1200 s budget ended
  (5689 is a VirtualCollect of 15 kills of 24745 in TargetGroup 3704, whose fights the bot could not
  win in time). This test shows the accept of 5655 itself has no gate of its own: with 5707 done, a
  level 25 Exile warrior is offered it by its giver Victor Lazarin (creature 24937, `Relations.givers/1`).
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Quest.{QuestLog, Relations}

  @quest 5655
  @giver 24_937
  @exile 167
  @human 1
  @warrior 1

  defp done(quest_id), do: %{id: quest_id, state: 3, objectives: []}

  test "the giver of 5655 is Victor Lazarin, who also gives and takes its chain" do
    assert @giver in Relations.givers(@quest)
    assert @giver in Relations.receivers(5707)
  end

  test "5655 is accepted once the chain before it is done" do
    chain = for q <- [5530, 5531, 5532, 5689, 5707], do: done(q)
    log = QuestLog.new(chain)

    ctx = %{
      level: 25,
      faction: @exile,
      race: @human,
      class: @warrior,
      visible_creatures: MapSet.new([@giver])
    }

    assert {:ok, _log, _events} = QuestLog.accept(log, @quest, ctx)
  end

  test "5655 is not offered by a giver the player cannot see" do
    log = QuestLog.new(for(q <- [5530, 5531, 5532, 5689, 5707], do: done(q)))
    ctx = %{level: 25, faction: @exile, race: @human, class: @warrior, visible_creatures: MapSet.new()}

    assert {:error, _} = QuestLog.accept(log, @quest, ctx)
  end
end
