defmodule BezgelorWorld.Quest.ItemStartTest do
  @moduledoc """
  A quest started from an item in the bag, through the real ClientQuestAccept handler
  (Item2 `quest2IdActivation`, NexusForever `QuestManager.QuestAdd(questId, item)`), with real data:

    * 3895 "Frozen Trophy" (Exile, level 3) is started by item 7099 "Frostbite's Frozen Skull"
      (Quest2 `preq_item` 7099, Item2 7099 `quest2IdActivation` 3895); no creature gives it.
    * 6954 "Off with Her Head!" 's item is another one: the wrong item at the location is refused.

  The item stays in the bag on accept and is taken with the quest's items on completion.
  """
  use BezgelorDb.DataCase

  import BezgelorWorld.TestHelpers, only: [wait_until: 1]

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorDb.{Accounts, Characters, Realms, Repo}
  alias BezgelorDb.Schema.InventoryItem
  alias BezgelorProtocol.PacketWriter
  alias BezgelorWorld.Handler.QuestHandler
  alias BezgelorWorld.Quest.{Info, MemoryStore, QuestLog}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @quest 3895
  @skull 7099
  @other_item 6954

  defp enter(level) do
    {:ok, account} = Accounts.create_account("itemstart#{System.unique_integer([:positive])}@test.com", "password123")

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "R", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Starter#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        faction_id: 167,
        world_id: 51,
        world_zone_id: 1
      })

    world_id = 970_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})

    on_exit(fn ->
      InstanceSupervisor.stop_instance(world_id, 1)
      MemoryStore.reset(character.id)
    end)

    guid = EntityId.player(character.id)

    entity = %Entity{
      guid: guid,
      type: :player,
      name: character.name,
      level: level,
      position: {1000.0, -800.0, 1000.0},
      rotation: {0.0, 0.0, 0.0},
      health: 600,
      max_health: 600
    }

    char = %{id: character.id, class: 1, race: 1, level: level, total_xp: 0, faction_id: 167}
    :ok = Instance.enter({world_id, 1}, entity, char, fake_connection())

    state = %{session_data: %{character_id: character.id, world_id: world_id, instance_id: 1, entity_guid: guid}}
    {character, state, {world_id, 1}}
  end

  defp fake_connection do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, data}} -> send(test, {:sent, opcode, data})
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  defp put_item(character, item_id, bag_index) do
    {:ok, item} =
      %InventoryItem{}
      |> InventoryItem.changeset(%{
        character_id: character.id,
        item_id: item_id,
        container_type: :bag,
        bag_index: 0,
        slot: bag_index,
        quantity: 1,
        max_stack: 1
      })
      |> Repo.insert()

    item
  end

  # ClientQuestAccept: ItemLocation (location 9 bits, bag index u32), QuestId 15 bits.
  defp accept(state, quest_id, location, bag_index) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_bits(location, 9)
      |> PacketWriter.write_uint32(bag_index)
      |> PacketWriter.write_bits(quest_id, 15)
      |> PacketWriter.to_binary()

    {:ok, _state} = QuestHandler.Accept.handle(payload, state)
  end

  defp quest_state(character, quest_id), do: get_in(MemoryStore.dump(character.id), [:quests, quest_id, :state])

  test "the quest is data-linked both ways: no creature gives it, the item names it" do
    {:ok, info} = Info.get(@quest)
    assert Info.field(info, :preq_item) == @skull
    assert BezgelorData.Store.item_quest_activation(@skull) == @quest
    assert BezgelorWorld.Quest.Relations.givers(@quest) == []
    assert Info.starter_items(info) == [{@skull, 1}]
  end

  test "the quest starts from the item in the bag, with no giver near; the item stays" do
    {character, state, _zone} = enter(3)
    put_item(character, @skull, 4)

    accept(state, @quest, 1, 4)

    wait_until(fn -> quest_state(character, @quest) in [1, 2] end)
    assert_receive {:sent, :server_quest_state_change, _}, 1_000
    assert Enum.any?(BezgelorDb.Inventory.get_items(character.id), &(&1.item_id == @skull))
  end

  test "an empty slot, a bank location, the wrong item or a missing level refuse and start nothing" do
    {character, state, _zone} = enter(3)
    put_item(character, @other_item, 2)

    # nothing at index 9
    accept(state, @quest, 1, 9)
    # another item names another quest
    accept(state, @quest, 1, 2)
    # a location that is not the bags
    accept(state, @quest, 2, 2)
    # the same quest without an item is a quest giver quest, and no giver is near
    accept(state, @quest, 300, 0)

    refute_receive {:sent, :server_quest_state_change, _}, 500
    assert quest_state(character, @quest) == nil
  end

  test "the quest's other prerequisites still apply: a level 1 character cannot start the level 3 quest" do
    {character, state, _zone} = enter(1)
    put_item(character, @skull, 0)

    accept(state, @quest, 1, 0)

    refute_receive {:sent, :server_quest_state_change, _}, 500
    assert quest_state(character, @quest) == nil
  end

  describe "QuestLog" do
    test "accept checks the item against Item2 quest2IdActivation" do
      ctx = %{level: 3, faction: 167, now: DateTime.utc_now(), visible_creatures: MapSet.new(), meets_prerequisite: fn _ -> true end}

      assert {:ok, log, _events} = QuestLog.accept(QuestLog.new(), @quest, Map.put(ctx, :item, %{item_id: @skull, quest2_id_activation: @quest}))
      assert QuestLog.quest_state(log, @quest) in [1, 2]

      assert {:error, :invalid_item} =
               QuestLog.accept(QuestLog.new(), @quest, Map.put(ctx, :item, %{item_id: @other_item, quest2_id_activation: 3783}))

      assert {:error, :no_quest_giver} = QuestLog.accept(QuestLog.new(), @quest, Map.put(ctx, :item, nil))
    end

    test "completing the quest takes the item that started it, with the other quest items" do
      {:ok, info} = Info.get(@quest)
      assert {@skull, 1} in Info.starter_items(info)

      log = %{QuestLog.new() | quests: %{@quest => %{id: @quest, state: 2, flags: 0, objectives: Enum.map(info.objectives, &Info.max_progress/1), reset: nil}}}
      [receiver | _] = BezgelorWorld.Quest.Relations.receivers(@quest)

      ctx = %{
        level: 3,
        faction: 167,
        now: DateTime.utc_now(),
        visible_creatures: MapSet.new([receiver]),
        meets_prerequisite: fn _ -> true end
      }

      assert {:ok, _log, events} = QuestLog.complete(log, @quest, 0, false, ctx)
      assert {:take_item, @skull, 1} in events
    end
  end

  test "a pushed item of count 0 is one (Quest2 3668 pushes 6912 with count 0)" do
    {:ok, info} = Info.get(3668)
    assert Info.field(info, :pushed_itemCount0) == 0
    assert {6912, 1} in Info.pushed_items(info)
  end
end
