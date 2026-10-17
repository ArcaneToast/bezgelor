defmodule BezgelorWorld.Memory.ConversationTest do
  @moduledoc "`!remember` as a state machine: help, recording, picking a quest, limits, expiry."
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorWorld.Memory.Conversation

  @quests [%{id: 3480, title: "Reporting for Duty"}, %{id: 3481, title: "Shellshock!"}]
  defp ctx, do: %{quests: fn -> @quests end}

  defp step(conv, input, now \\ 1_000), do: Conversation.handle(conv, input, ctx(), now)

  test "no words: says what it is for, and does not record" do
    {nil, lines, []} = step(nil, "")
    text = Enum.join(lines, " ")
    assert text =~ "/c remember <what you remember>"
    assert text =~ "checked against other sources"
  end

  test "words are recorded at once, with no quest" do
    assert {nil, [], [{:submit, %{text: "Stormtalon's lightning came about every 30 seconds", quest_id: nil}}]} =
             step(nil, "Stormtalon's lightning came about every 30 seconds")
  end

  test "blanks and control characters are tidied" do
    assert {nil, [], [{:submit, %{text: "a b c"}}]} = step(nil, "  a \t b\n c ")
  end

  test "more than 500 characters is refused, not cut" do
    long = String.duplicate("x", 501)
    {conv, lines, events} = step(nil, long)
    assert conv == nil and events == []
    assert Enum.join(lines, " ") =~ "too long"
    assert {nil, [], [{:submit, _}]} = step(nil, String.duplicate("x", 500))
  end

  test "!remember quest lists the quests, a number picks one, the next memory carries it" do
    {conv, lines, []} = step(nil, "quest")
    assert Enum.join(lines, "\n") =~ "1. Reporting for Duty"
    assert Enum.join(lines, "\n") =~ "0. None of these"

    {conv, lines, []} = step(conv, "quest 2")
    assert Enum.join(lines, " ") =~ "Shellshock!"
    assert conv.quest_id == 3481

    assert {nil, [], [{:submit, %{text: "the boss was a yeti", quest_id: 3481}}]} = step(conv, "the boss was a yeti")
  end

  test "quest 0 and quest none drop the quest; a number outside the list is told so" do
    {conv, _, _} = step(nil, "quest")
    {conv, lines, []} = step(conv, "quest 9")
    assert Enum.join(lines, " ") =~ "no number 9"
    assert conv.step == :listed
    assert {nil, lines, []} = step(conv, "quest none")
    assert Enum.join(lines, " ") =~ "no quest"
  end

  test "a number without a list first points at !remember quest; words starting with quest are a memory" do
    {nil, lines, []} = step(nil, "quest 1")
    assert Enum.join(lines, " ") =~ "/c remember quest first"
    assert {nil, [], [{:submit, %{text: "quest rewards were different"}}]} = step(nil, "quest rewards were different")
  end

  test "no quests: says so and offers to record without one" do
    {nil, lines, []} = Conversation.handle(nil, "quest", %{quests: fn -> [] end}, 0)
    assert Enum.join(lines, " ") =~ "no quests"
  end

  test "a picked quest expires after ten minutes" do
    {conv, _, _} = step(nil, "quest", 0)
    {conv, _, _} = step(conv, "quest 1", 1_000)
    later = 1_000 + Conversation.ttl_ms() + 1
    assert {nil, [], [{:submit, %{quest_id: nil}}]} = step(conv, "words", later)
  end

  test "cancel drops the pending quest" do
    {conv, _, _} = step(nil, "quest")
    {conv, _, _} = step(conv, "quest 1")
    assert {nil, lines, []} = step(conv, "cancel")
    assert Enum.join(lines, " ") =~ "dropped"
    assert {nil, lines, []} = step(nil, "cancel")
    assert Enum.join(lines, " ") =~ "nothing to cancel"
  end
end
