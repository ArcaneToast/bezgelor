defmodule BezgelorWorld.E2E.ClientSessionTest do
  @moduledoc """
  End to end through the real world listener with `BezgelorWorld.TestClient`:
  log in, select a character, enter Northern Wilds, and play. Every packet the
  server sends is checked by the real client's parser.
  """
  use ExUnit.Case, async: false

  alias BezgelorDb.{Accounts, Characters, Realms, Repo}
  alias BezgelorProtocol.{PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient

  @moduletag :database
  @moduletag timeout: 120_000

  # Tester's spot in Northern Wilds (world 426), near the yetis.
  @position {4150.8, -724.1, -5382.8}

  setup_all do
    port = 47_000 + rem(System.unique_integer([:positive]), 1_000)

    {:ok, _} =
      TcpListener.start_link(
        port: port,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_world_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_world_listener) end)
    {:ok, port: port}
  end

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})

    email = "e2e#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "E2E", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {x, y, z} = @position

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Robot#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        level: 3,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 647,
        location_x: x,
        location_y: y,
        location_z: z
      })

    {:ok, account: account, email: email, session_key: session_key, character: character}
  end

  defp log_in(ctx) do
    ctx.port
    |> TestClient.connect()
    |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
    # The client asks for its characters (NexusForever flow).
    |> TestClient.send_packet(:client_character_list, <<>>)
    |> TestClient.expect(:server_character_list)
    |> elem(0)
  end

  defp enter_world(client, character) do
    select = PacketWriter.new() |> PacketWriter.write_uint64(character.id) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)

    # ClientEnteredWorld: the client finished loading.
    client = TestClient.send_packet(client, :client_entered_world, <<647::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 60_000)
    client
  end

  test "log in, enter the world and see the zone", ctx do
    client = ctx |> log_in() |> enter_world(ctx.character)

    {client, packets} = TestClient.collect(client, 2_000)
    ops = Enum.map(packets, &elem(&1, 0))

    # The zone's creatures around us, and the player's own stats from the zone.
    assert :server_entity_create in ops
    assert :server_entity_properties_update in ops
    assert :server_player_health_update in ops
    TestClient.close(client)
  end

  # Yetis near Tester's spot (neutral: they fight back when hit).
  @yetis [11945, 11948, 51126]

  test "fight a yeti, get hit, die, see the ghost and resurrect, all over the wire", ctx do
    client = ctx |> log_in() |> enter_world(ctx.character)
    {client, _} = TestClient.collect(client, 500)
    client = TestClient.clear(client)

    player = BezgelorCore.EntityId.player(ctx.character.id)
    zone = {426, 1}
    {x, y, z} = @position

    # A yeti, moved next to us (we have no movement script).
    yeti =
      BezgelorWorld.CreatureManager.get_creatures_in_range(426, @position, 150.0)
      |> Enum.find(&(&1.entity.creature_id in @yetis))

    assert yeti, "no yeti near the test position"
    guid = yeti.entity.guid

    :ok =
      BezgelorWorld.Zone.Instance.update_creature(zone, guid, fn c ->
        %{c | entity: %{c.entity | position: {x + 2.0, y, z}}, ai: BezgelorCore.AI.new({x + 2.0, y, z}, wander_enabled: false)}
      end)

    # Select it (ClientEntitySelect) and punch it (ClientCastDefaultAttack).
    client = TestClient.send_packet(client, :client_entity_select, <<guid::little-32>>)
    client = TestClient.send_packet(client, :client_cast_default_attack, <<1>>)

    {client, _} = TestClient.expect(client, :server_combat_log)
    # The yeti fights back: it enters combat, targets us and hits us.
    {client, _} = TestClient.expect(client, :server_entity_aggro_switch, 30_000)
    {client, _} = TestClient.expect(client, :server_player_health_update, 30_000)

    # Down to 1 health: the next hit kills.
    :ok = BezgelorWorld.Zone.Instance.update_entity(zone, player, &%{&1 | health: 1})
    {client, death} = TestClient.expect(client, :server_entity_death_state, 30_000)
    assert <<^player::little-32, _::binary>> = death
    {client, _} = TestClient.expect(client, :server_resurrection_show)

    # Wake Here (ClientResurrectAccept, ResurrectionType 1).
    client = TestClient.send_packet(client, :client_resurrect_accept, <<player::little-32, 1::little-32>>)
    {client, alive} = TestClient.expect(client, :server_entity_death_state, 30_000)
    assert <<^player::little-32, _::binary>> = alive
    {:ok, entity} = BezgelorWorld.Zone.Instance.get_entity(zone, player)
    assert entity.health > 0
    TestClient.close(client)
  end

  # ClientChat (channel 14 bits, chat id u64, wide string, 5-bit format count,
  # then a u16 message id when there are no formats).
  defp chat(client, text) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_bits(1, 14)
      |> PacketWriter.write_uint64(0)
      |> PacketWriter.write_wide_string(text)
      |> PacketWriter.write_bits(0, 5)
      |> PacketWriter.write_uint16(0)
      |> PacketWriter.to_binary()

    TestClient.send_packet(client, :client_chat, payload)
  end

  test "teleport with a chat command: the world changes and we enter it again", ctx do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :gm_commands_for_all) end)

    client = ctx |> log_in() |> enter_world(ctx.character)
    {client, _} = TestClient.collect(client, 500)
    client = TestClient.clear(client)

    # Same world, a short hop; then the client loads and says it's in.
    client = chat(client, "!tele coordinates 4160 -724 -5383")
    {client, _} = TestClient.expect(client, :server_change_world)
    client = TestClient.send_packet(client, :client_entered_world, <<647::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world)

    player = BezgelorCore.EntityId.player(ctx.character.id)
    {:ok, entity} = BezgelorWorld.Zone.Instance.get_entity({426, 1}, player)
    {x, _, _} = entity.position
    assert_in_delta x, 4160.0, 1.0
    TestClient.close(client)
  end

  test "accept Reporting for Duty, kill a yeti for it (credit, experience, loot), over the wire", ctx do
    client = ctx |> log_in() |> enter_world(ctx.character)
    {client, _} = TestClient.collect(client, 500)
    client = TestClient.clear(client)

    # ClientQuestAccept: ItemLocation (location 9 bits = 300, none; bag index
    # u32), QuestId 15 bits. Commander Durek is within sight of this spot.
    accept =
      PacketWriter.new()
      |> PacketWriter.write_bits(300, 9)
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.write_bits(3480, 15)
      |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_quest_accept, accept)
    {client, change} = TestClient.expect(client, :server_quest_state_change)
    # QuestId 3480 (15 bits), State Accepted (1).
    assert <<_::bits>> = change

    player = BezgelorCore.EntityId.player(ctx.character.id)

    yeti =
      BezgelorWorld.CreatureManager.get_creatures_in_range(426, @position, 150.0)
      |> Enum.find(&(&1.entity.creature_id in @yetis))

    {:ok, :killed, _} = BezgelorWorld.CreatureManager.damage_creature(426, yeti.entity.guid, player, 1_000_000)
    {client, _} = TestClient.expect(client, :server_quest_objective_update)
    {client, _} = TestClient.expect(client, :server_experience_gained)

    # And its loot: credits (loot channel, then the new total).
    {client, _} = TestClient.expect(client, :server_channel_update_loot)
    {client, _} = TestClient.expect(client, :server_combat_reward)
    TestClient.close(client)
  end

  test "unequip the sword into the bag, over the wire", ctx do
    {:ok, _} =
      %BezgelorDb.Schema.InventoryItem{}
      |> BezgelorDb.Schema.InventoryItem.changeset(%{
        character_id: ctx.character.id,
        item_id: 81346,
        container_type: :equipped,
        bag_index: 0,
        slot: 16,
        quantity: 1,
        max_stack: 1
      })
      |> Repo.insert()

    client = ctx |> log_in() |> enter_world(ctx.character)
    {client, _} = TestClient.collect(client, 500)
    client = TestClient.clear(client)

    # ClientItemMove: from Equipped (0) slot 16 to Inventory (1) slot 0.
    move =
      PacketWriter.new()
      |> PacketWriter.write_bits(0, 9)
      |> PacketWriter.write_uint32(16)
      |> PacketWriter.write_bits(1, 9)
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_item_move, move)
    {client, _} = TestClient.expect(client, :server_item_move)
    {client, _} = TestClient.expect(client, :server_entity_visual_update)

    assert [%{container_type: :bag, slot: 0}] = BezgelorDb.Inventory.get_items(ctx.character.id)
    TestClient.close(client)
  end

  test "GM commands: level, item, credits", ctx do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :gm_commands_for_all) end)

    client = ctx |> log_in() |> enter_world(ctx.character)
    {client, _} = TestClient.collect(client, 500)
    client = TestClient.clear(client)

    # Level 3 -> 4: experience, the Level stat and the new ability.
    client = chat(client, "!character level 4")
    {client, _} = TestClient.expect(client, :server_experience_gained)
    {client, _} = TestClient.expect(client, :server_entity_stat_update_integer)
    {client, _} = TestClient.expect(client, :server_spell_update)

    # (The level up sent ability items too: start from a clean inbox.)
    {client, _} = TestClient.collect(client, 500)
    client = chat(TestClient.clear(client), "!item add 987 2")
    {client, _} = TestClient.expect(client, :server_item_add)
    assert [%{item_id: 987, quantity: 2}] = BezgelorDb.Inventory.get_items(ctx.character.id)

    client = chat(client, "!currency character add credits 500")
    {client, _} = TestClient.expect(client, :server_combat_reward)
    TestClient.close(client)
  end

  # Flight Master Markus in Gallow (Algoroc, world 51): Creature2 3107, TaxiNode 5.
  @gallow {4203.1, -1044.3, -4006.7}

  # Gallow is busy: every creature's ServerEntityCreate goes through the oracle.
  @tag timeout: 300_000
  test "fly a taxi from Gallow to Tremor Ridge, over the wire", ctx do
    # Fly fast so the flight lands within the test.
    Application.put_env(:bezgelor_world, :taxi_flight_speed, 3_000.0)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :taxi_flight_speed) end)

    {x, y, z} = @gallow

    {:ok, character} =
      Characters.update_position(ctx.character, %{
        world_id: 51,
        world_zone_id: 21,
        location_x: x,
        location_y: y,
        location_z: z
      })

    {:ok, _} = BezgelorDb.Inventory.modify_currency(character.id, :gold, 1_000)

    select = PacketWriter.new() |> PacketWriter.write_uint64(character.id) |> PacketWriter.to_binary()
    client = ctx |> log_in() |> TestClient.send_packet(:client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<21::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 200_000)
    {client, _} = TestClient.collect(client, 500)
    client = TestClient.clear(client)

    markus =
      BezgelorWorld.Zone.Instance.creatures_in_range({51, 1}, @gallow, 20.0)
      |> Enum.find(&(&1.entity.creature_id == 3107))

    # ClientEntityInteract: unit u32, InteractionType 7 bits (0x30 FlightPath).
    interact =
      PacketWriter.new()
      |> PacketWriter.write_uint32(markus.entity.guid)
      |> PacketWriter.write_bits(0x30, 7)
      |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_entity_interact, interact)
    {client, _} = TestClient.expect(client, :server_flight_path_update)

    # ClientPurchaseFlightPath: count u32, TaxiRoute ids (114: Gallow -> Tremor Ridge).
    purchase = PacketWriter.new() |> PacketWriter.write_uint32(1) |> PacketWriter.write_uint32(114) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_purchase_flight_path, purchase)

    {client, _} = TestClient.expect(client, :server_combat_reward)
    {client, _} = TestClient.expect(client, :server_interaction_change)
    {client, _} = TestClient.expect(client, :server_movement_control_remove)
    {client, _} = TestClient.expect(client, :server_entity_command)
    # Landed: control comes back.
    {client, _} = TestClient.expect(client, :server_movement_control, 15_000)

    assert BezgelorDb.Inventory.money(character.id)[1] == 1_000 - 531
    player = BezgelorCore.EntityId.player(character.id)
    {:ok, entity} = BezgelorWorld.Zone.Instance.get_entity({51, 1}, player)
    {px, _, pz} = entity.position
    assert_in_delta px, 3801.7, 1.0
    assert_in_delta pz, -4550.2, 1.0
    TestClient.close(client)
  end

  # Many creature packets to oracle-check on the way: give it time.
  @tag timeout: 300_000
  test "path log and Northern Wilds episode at entry, path requests and GM path commands", ctx do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :gm_commands_for_all) end)
    BezgelorWorld.Path.MemoryStore.reset(ctx.character.id)

    # Everything but the creature stream (checked by the other tests) goes
    # through the client's parser.
    client = log_in(ctx)

    client =
      if client.oracle?,
        do: %{client | oracle?: &(&1 not in [:server_entity_create, :server_entity_command])},
        else: client

    client = enter_world(client, ctx.character)

    # Soldier, nothing earned yet; then Northern Wilds' Soldier episode (8, three
    # holdouts) from the zone, made current.
    {client, init} = TestClient.expect(client, :server_path_initialise)
    assert {:ok, 0, _} = BezgelorProtocol.PacketReader.read_bits(BezgelorProtocol.PacketReader.new(init), 3)
    {client, episode} = TestClient.expect(client, :server_path_episode_progress)
    assert {:ok, 8, _} = BezgelorProtocol.PacketReader.read_bits(BezgelorProtocol.PacketReader.new(episode), 14)
    {client, _} = TestClient.expect(client, :server_path_set_current_episode)

    # Activating a locked path: PathChangeNotUnlocked.
    client = TestClient.send_packet(client, :client_path_change_request, <<3>>)
    {client, <<0xA5>>} = TestClient.expect(client, :server_path_change_result)

    # Path XP to level 4: the new total, and the level's ability (Back into the Fray).
    {client, _} = TestClient.collect(client, 300)
    client = chat(TestClient.clear(client), "!path xp 300")
    {client, <<300::little-32>>} = TestClient.expect(client, :server_path_update_xp)
    {client, _} = TestClient.expect(client, :server_spell_update)

    # A holdout completed by GM command: its update, and the mission's path XP.
    client = chat(client, "!path mission complete 33")
    {client, _} = TestClient.expect(client, :server_path_mission_update)
    {client, _} = TestClient.expect(client, :server_path_update_xp)

    stored = BezgelorWorld.Path.MemoryStore.dump(ctx.character.id)
    assert stored.missions[33].completed
    assert stored.entries[0].total_xp > 300
    TestClient.close(client)
  end
end
