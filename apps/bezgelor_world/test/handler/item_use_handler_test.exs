defmodule BezgelorWorld.Handler.ItemUseHandlerTest do
  @moduledoc """
  ClientItemUse end to end: packet bytes in, the item's ItemSpecial spell cast in the
  player's zone instance, the stack or charge used up and saved, and a refusal
  (cooldown, prerequisite, no such item) answered and consuming nothing.

  Items (Item2 ids, level 1-15 content):

    * 18059 - quest food (Collected Food, stack 25), special 39101 "Small Heal", cooldown 1 s
    * 5735  - a quest clicky (no charges, stack 1), special 5642, cooldown 6 s: costs nothing
    * 6081  - Q3222's explosive (3 charges), special 7782, a 2 s cast without cooldown
    * 6991  - Q3842's item, its special has prerequisite 3716 (an InSubZone condition)
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorDb.{Accounts, Characters, Inventory, Realms, Repo}
  alias BezgelorDb.Schema.InventoryItem
  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ClientItemUse
  alias BezgelorWorld.Handler.ItemUseHandler
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @food 18059
  @clicky 5735
  @explosive 6081
  @subzone_item 6991

  @cast_result_cooldown 0x0F

  setup do
    {:ok, account} = Accounts.create_account("itemuse#{System.unique_integer([:positive])}@test.com", "password123")

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "ItemRealm", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Itemuser#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 1
      })

    item = fn item_id, slot, quantity, max_stack ->
      {:ok, item} =
        %InventoryItem{}
        |> InventoryItem.changeset(%{
          character_id: character.id,
          item_id: item_id,
          container_type: :bag,
          bag_index: 0,
          slot: slot,
          quantity: quantity,
          max_stack: max_stack
        })
        |> Repo.insert()

      item
    end

    items = %{
      food: item.(@food, 0, 5, 25),
      clicky: item.(@clicky, 1, 1, 1),
      explosive: item.(@explosive, 2, 1, 1),
      subzone: item.(@subzone_item, 3, 1, 1)
    }

    world_id = 940_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    on_exit(fn -> InstanceSupervisor.stop_instance(world_id, 1) end)

    guid = EntityId.player(character.id)

    entity = %Entity{
      guid: guid,
      type: :player,
      name: character.name,
      level: 1,
      position: {0.0, 0.0, 0.0}
    }

    :ok = Instance.enter({world_id, 1}, entity, Map.put(character, :appearance, nil), fake_connection())

    state = %{
      session_data: %{character_id: character.id, world_id: world_id, instance_id: 1, entity_guid: guid}
    }

    {:ok, character: character, items: items, state: state, guid: guid}
  end

  # Forwards every packet the zone sends the player to the test.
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

  # ClientItemUse: CastingId, Location, TargetUnitId, TargetLocation, Position.
  defp use_packet(casting_id, slot, target \\ 0) do
    PacketWriter.new()
    |> PacketWriter.write_uint32(casting_id)
    |> PacketWriter.write_bits(1, 9)
    |> PacketWriter.write_uint32(slot)
    |> PacketWriter.write_uint32(target)
    |> PacketWriter.write_bits(0, 9)
    |> PacketWriter.write_uint32(0)
    |> PacketWriter.write_float32(1.0)
    |> PacketWriter.write_float32(2.0)
    |> PacketWriter.write_float32(3.0)
    |> PacketWriter.flush_bits()
    |> PacketWriter.to_binary()
  end

  defp use_item(state, casting_id, slot) do
    case ItemUseHandler.handle(use_packet(casting_id, slot), state) do
      {:reply_multi_world_encrypted, packets, _state} -> Enum.map(packets, &elem(&1, 0))
      {:ok, _state} -> []
    end
  end

  # ServerSpellCastResult: client cast id u32, Spell4 id 18 bits, CastResult 9 bits.
  defp assert_cast_refused(casting_id, result) do
    assert_receive {:sent, :server_spell_cast_result, data}
    reader = BezgelorProtocol.PacketReader.new(data)
    {:ok, id, reader} = BezgelorProtocol.PacketReader.read_uint32(reader)
    {:ok, _spell, reader} = BezgelorProtocol.PacketReader.read_bits(reader, 18)
    {:ok, got, _reader} = BezgelorProtocol.PacketReader.read_bits(reader, 9)
    assert {id, got} == {casting_id, result}
  end

  test "the packet reads as the client's 242 bits" do
    payload = use_packet(7, 3, 99)
    assert byte_size(payload) == 31

    assert {:ok, %ClientItemUse{casting_id: 7, location: %{location: 1, bag_index: 3}, target_unit_id: 99, position: {1.0, 2.0, 3.0}}, _} =
             ClientItemUse.read(BezgelorProtocol.PacketReader.new(payload))
  end

  test "a consumable casts its special's spell, loses one of the stack, and a second use on cooldown consumes nothing",
       ctx do
    %{items: items, state: state, character: character} = ctx

    assert [:server_item_stack_count_update] = use_item(state, 101, 0)
    assert %{quantity: 4} = Inventory.get_item(character.id, items.food.id)
    assert_receive {:sent, :server_spell_start, _}, 1_000

    # Spell4 39101 has a cooldown: the immediate second use is refused, nothing consumed
    assert [] = use_item(state, 102, 0)
    assert %{quantity: 4} = Inventory.get_item(character.id, items.food.id)
    assert_cast_refused(102, @cast_result_cooldown)
  end

  test "a quest clicky (no charges, no stack) casts and costs nothing; on cooldown it is refused", ctx do
    %{items: items, state: state, character: character} = ctx

    assert [] = use_item(state, 201, 1)
    assert %{quantity: 1} = Inventory.get_item(character.id, items.clicky.id)
    assert_receive {:sent, :server_spell_start, _}, 1_000

    assert [] = use_item(state, 202, 1)
    assert_cast_refused(202, @cast_result_cooldown)
    assert %{quantity: 1} = Inventory.get_item(character.id, items.clicky.id)
  end

  test "an item with charges uses one per cast and is deleted with the last", ctx do
    %{items: items, state: state, character: character} = ctx

    assert [:server_item_add] = use_item(state, 301, 2)
    assert %{charges: 2} = Inventory.get_item(character.id, items.explosive.id)
  end

  test "the last charge deletes the item", ctx do
    %{state: state, character: character} = ctx

    {:ok, last} =
      %InventoryItem{}
      |> InventoryItem.changeset(%{
        character_id: character.id,
        item_id: @explosive,
        container_type: :bag,
        bag_index: 0,
        slot: 4,
        quantity: 1,
        max_stack: 1,
        charges: 1
      })
      |> Repo.insert()

    assert [:server_item_delete] = use_item(state, 601, 4)
    assert Inventory.get_item(character.id, last.id) == nil
  end

  test "an item whose prerequisite is not met answers GenericError and casts and consumes nothing", ctx do
    %{items: items, state: state, character: character} = ctx

    assert [:server_generic_error] = use_item(state, 401, 3)
    assert %{quantity: 1} = Inventory.get_item(character.id, items.subzone.id)
    refute_receive {:sent, :server_spell_start, _}, 200
  end

  test "an empty slot is answered with a refused cast", ctx do
    assert [:server_spell_cast_result] = use_item(ctx.state, 501, 20)
  end
end
