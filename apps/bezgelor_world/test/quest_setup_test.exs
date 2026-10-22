defmodule BezgelorWorld.QuestSetupTest do
  @moduledoc """
  `/c quest setup` and the Field Kit's quest setup (BezgelorWorld.QuestSetup): reading the typed form,
  the order of the steps, the permission each step needs, a run against a stand-in zone, and a failed
  step stopping the rest. `/c quest info` and `/c quest setup` through the chat handler too. The real
  zone and teleport are in test/e2e/field_kit_session_test.exs.
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.Handler.ClientChatHandler
  alias BezgelorWorld.QuestSetup

  defmodule Zone do
    def quest_command(_zone, _guid, request) do
      send(Process.get(:test), {:asked, request})

      case Process.get(:fail) do
        ^request -> {:ok, {:error, :not_finished}}
        _ -> {:ok, reply(request)}
      end
    end

    defp reply({:reset, id}), do: {:no_trace, id}
    defp reply({:prep, id}), do: {:prepped, id, [], false, [], nil, []}
    defp reply({:add, id}), do: {:added, id, []}
  end

  @quest 5960

  defp state,
    do: %{session_data: %{world_id: 51, instance_id: 1, entity_guid: 77, character_id: 1}}

  describe "parse/1" do
    test "the quest comes first, the options after it in any order" do
      assert {:ok, "5960", %QuestSetup{reset: true, level: :min, prep: true, travel: :giver}} =
               QuestSetup.parse(~w(5960 reset level prep go))

      assert {:ok, "5960", %QuestSetup{level: 12, add: true, travel: :next}} =
               QuestSetup.parse(~w(5960 next level 12 add))

      assert {:ok, "skeech incursion", %QuestSetup{add: true, level: :min}} =
               QuestSetup.parse(~w(skeech incursion add level))

      assert :error = QuestSetup.parse([])
      assert :error = QuestSetup.parse(~w(reset add))
    end
  end

  test "the steps run in the order a tester needs them, each behind its own command's permission" do
    plan = %QuestSetup{
      quest_id: @quest,
      travel: :next,
      add: true,
      level: 3,
      reset: true,
      prep: true
    }

    assert QuestSetup.steps(plan) == [:reset, :level, :prep, :add, :travel]

    assert QuestSetup.permissions(plan) == [
             reset: ["quest", "reset"],
             level: ["character", "level"],
             prep: ["quest", "prep"],
             add: ["quest", "add"],
             travel: ["teleport", "next"]
           ]

    assert [travel: ["teleport", "quest"]] =
             QuestSetup.permissions(%QuestSetup{quest_id: 1, travel: :giver})
  end

  test "a run asks the zone for each quest step in order and says what each did" do
    Process.put(:test, self())
    plan = %QuestSetup{quest_id: @quest, reset: true, prep: true, add: true}

    {results, [], _state} = QuestSetup.run(plan, state(), zone: Zone)

    assert_received {:asked, {:reset, @quest}}
    assert_received {:asked, {:prep, @quest}}
    assert_received {:asked, {:add, @quest}}
    assert Enum.map(results, &{&1.step, &1.status}) == [reset: :done, prep: :done, add: :done]
    assert [_ | _] = QuestSetup.lines(results)
  end

  test "a failed step stops the setup; the steps after it are skipped" do
    Process.put(:test, self())
    Process.put(:fail, {:reset, @quest})
    plan = %QuestSetup{quest_id: @quest, reset: true, level: 4, add: true}

    {results, [], _} = QuestSetup.run(plan, state(), zone: Zone)

    assert Enum.map(results, &{&1.step, &1.status}) == [
             reset: :failed,
             level: :skipped,
             add: :skipped
           ]

    refute_received {:asked, {:add, _}}
    assert ["Reset failed: " <> _, "Level: skipped.", "Add: skipped."] = QuestSetup.lines(results)
  end

  test "outside the world every step fails at the first" do
    plan = %QuestSetup{quest_id: @quest, level: :min, travel: :giver}
    {results, [], _} = QuestSetup.run(plan, %{session_data: %{}})
    assert [%{step: :level, status: :failed}, %{step: :travel, status: :skipped}] = results
  end

  describe "through the chat handler" do
    setup do
      previous = Application.get_env(:bezgelor_world, :gm_commands_for_all)
      Application.put_env(:bezgelor_world, :gm_commands_for_all, true)

      on_exit(fn ->
        Application.put_env(:bezgelor_world, :gm_commands_for_all, previous || false)
      end)
    end

    defp text({packets, _state}) do
      for {:server_chat, payload} <- packets do
        {:ok, _channel, r} =
          BezgelorProtocol.PacketReader.read_bits(BezgelorProtocol.PacketReader.new(payload), 14)

        {:ok, _, r} = BezgelorProtocol.PacketReader.read_bits(r, 64)
        {:ok, _, r} = BezgelorProtocol.PacketReader.read_bits(r, 3)
        {:ok, _, r} = BezgelorProtocol.PacketReader.read_bits(r, 14)
        {:ok, _, r} = BezgelorProtocol.PacketReader.read_bits(r, 64)
        {:ok, _, r} = BezgelorProtocol.PacketReader.read_wide_string(r)
        {:ok, _, r} = BezgelorProtocol.PacketReader.read_wide_string(r)
        {:ok, _, r} = BezgelorProtocol.PacketReader.read_bits(r, 3)
        {:ok, line, _} = BezgelorProtocol.PacketReader.read_wide_string(r)
        line
      end
    end

    test "/c quest info names the quest, its level and its giver" do
      [card, mine] = text(ClientChatHandler.command("quest info #{@quest}", %{session_data: %{}}))
      assert card =~ "'Skeech Incursion' (quest #{@quest}): level "
      assert card =~ "needs level"
      assert mine == "You: not in the quest log."
    end

    test "/c quest setup without steps, or without a quest, says how to use it" do
      assert [line] =
               text(ClientChatHandler.command("quest setup #{@quest}", %{session_data: %{}}))

      assert line =~ "Nothing to do"
      assert [usage] = text(ClientChatHandler.command("quest setup", %{session_data: %{}}))
      assert usage =~ "Usage: /c quest setup"
    end

    test "/c quest setup outside the world says the first step failed and skips the rest" do
      lines =
        text(ClientChatHandler.command("quest setup #{@quest} add go", %{session_data: %{}}))

      assert lines == ["Add failed: You can only do this in the world.", "Travel: skipped."]
    end
  end
end
