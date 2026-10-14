defmodule BezgelorWorld.Quest.CommunicatorCallsTest do
  @moduledoc """
  The communicator calls of the 2026-10-14 client finding (character "Tester",
  Exile Warrior level 14 in Thayd): ClientCommunicatorAction packets that
  arrive before ClientEnteredWorld (`EarlyCalls`), a server-started call that
  rang again at every ClientZoneChange (2099 "Professor Earp", delivering
  4985), and answering a missed call (a Mentioned quest) without a quest giver
  (10457, "Crafting for the Exiles in Thayd", delivered by call 7906).
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.Quest.{Communicator, EarlyCalls, QuestLog}
  alias BezgelorWorld.Zone.PlayerQuests

  @exile 167
  # World 51 (the Exile continent); WorldZone 1088 is inside 993 inside 29, the
  # WorldZone call 2099 is tied to.
  @world 51

  defp tester_info(overrides \\ %{}) do
    character = %{id: 1, level: 14, race: 1, class: 1, faction_id: @exile}
    Map.merge(%{character: character, quests: QuestLog.new()}, overrides)
  end

  defp calls(out) do
    for {:player, opcode, data} <- out, opcode == :server_communicator_message do
      {:ok, id, r} = BezgelorProtocol.PacketReader.read_bits(BezgelorProtocol.PacketReader.new(data), 15)
      {:ok, check, _} = BezgelorProtocol.PacketReader.read_bit(r)
      {id, check}
    end
  end

  describe "EarlyCalls" do
    test "records actions, the last one per quest wins" do
      pending =
        []
        |> EarlyCalls.record(9083, true)
        |> EarlyCalls.record(9160, true)
        |> EarlyCalls.record(9083, false)

      assert pending == [{9160, true}, {9083, false}]
    end

    test "is bounded" do
      pending = Enum.reduce(1..100, [], &EarlyCalls.record(&2, &1, true))
      assert length(pending) == 32
      assert List.last(pending) == {100, true}
    end

    test "applies Mentioned and withdrawn offers to the loaded log" do
      log = QuestLog.new([%{id: 3480, state: 5}])

      {log, events} = EarlyCalls.apply_to(log, [{3667, true}, {3480, false}])

      assert QuestLog.quest_state(log, 3667) == 5
      assert QuestLog.quest_state(log, 3480) == nil
      assert [{:send, %{quest_id: 3667, state: 5}}, {:save, %{id: 3667, state: 5}}, {:delete, 3480}] = events
    end

    test "leaves a quest the player already has alone, and skips an unknown quest" do
      log = QuestLog.new([%{id: 3480, state: 1, flags: 2, objectives: [0, 0]}])
      {log, events} = EarlyCalls.apply_to(log, [{3480, true}, {32_000, true}])

      assert QuestLog.quest_state(log, 3480) == 1
      assert events == []
    end

    test "the Mentioned quests are in the ServerQuestInit" do
      {log, _} = EarlyCalls.apply_to(QuestLog.new(), [{3480, true}])
      assert %{inactive: [%{quest_id: 3480, state: 5}], active: [], completed: []} = QuestLog.init_packet(log)
    end
  end

  describe "server-started calls" do
    test "call 2099 (delivering 4985) rings once per stay, not at every zone change" do
      info = tester_info()

      {info, out} = PlayerQuests.zone_entered(info, @world, 1088)
      assert {2099, 1} in calls(out)

      {info, out} = PlayerQuests.zone_entered(info, @world, 1089)
      refute Enum.any?(calls(out), &match?({2099, _}, &1))

      {_info, out} = PlayerQuests.zone_entered(info, @world, 1088)
      assert calls(out) == []

      # A new stay (another zone instance, a new login) rings it again.
      {_info, out} = PlayerQuests.zone_entered(tester_info(), @world, 1088)
      assert {2099, 1} in calls(out)
    end

    test "a call whose quest is Mentioned does not ring" do
      info = tester_info(%{quests: QuestLog.new([%{id: 4985, state: 5}])})
      {_info, out} = PlayerQuests.zone_entered(info, @world, 1088)
      refute Enum.any?(calls(out), &match?({2099, _}, &1))
    end

    test "the packet is ServerCommunicatorMessage with CheckConditions" do
      {_info, out} = PlayerQuests.zone_entered(tester_info(), @world, 1088)
      assert Enum.any?(out, &match?({:player, :server_communicator_message, _}, &1))
    end
  end

  describe "answering a missed call (a Mentioned quest)" do
    test "10457 is delivered by call 7906 and accepted from the call, without a quest giver" do
      assert Communicator.delivered?(10_457)

      ctx = %{
        visible_creatures: MapSet.new(),
        level: 14,
        race: 1,
        class: 1,
        faction: @exile,
        meets_prerequisite: fn _ -> true end,
        item: nil,
        now: ~U[2026-10-14 22:00:00Z]
      }

      log = QuestLog.new([%{id: 10_457, state: 5}])
      assert {:ok, log, _events} = QuestLog.accept(log, 10_457, ctx)
      # It has no objectives (the crafting ones come from the tradeskill), so it
      # is Achieved at once and waits for its receiver.
      assert QuestLog.quest_state(log, 10_457) == 2
    end
  end
end
