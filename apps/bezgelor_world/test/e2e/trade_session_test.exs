defmodule BezgelorWorld.E2E.TradeSessionTest do
  @moduledoc """
  Player-to-player trade end to end with two headless clients (two accounts)
  in Northern Wilds: invite, accept, items and credits both ways, lock and
  accept, the exchange in the database and the packets each client gets; a
  declined invite; walking out of range; a player who leaves mid-trade. Every
  packet either client receives is checked by the real client's parser.
  """
  use ExUnit.Case, async: false

  alias BezgelorCore.EntityId
  alias BezgelorDb.{Accounts, Characters, Inventory, Realms, Repo}
  alias BezgelorDb.Schema.InventoryItem
  alias BezgelorProtocol.{PacketReader, PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient

  @moduletag :database
  @moduletag timeout: 400_000

  @position {4150.8, -724.1, -5382.8}
  @unchecked [:server_entity_create, :server_entity_command, :server_item_add]

  # ServerP2PTradeResult: result in 5 bits, cancelled in bit 5.
  @accepted 3
  @declined 4 + 32
  @missing_player 5 + 32
  @logout 1 + 32
  @finished 11 + 32
  @canceled 2 + 32
  @initiator_committed 6
  @target_committed 8

  setup_all do
    port = 49_000 + :rand.uniform(999)

    {:ok, _} =
      TcpListener.start_link(
        port: port,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_trade_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_trade_listener) end)
    {:ok, port: port}
  end

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})
    {x, y, z} = @position
    {:ok, alpha: player("Alpha"), beta: player("Beta", {x + 2.0, y, z})}
  end

  defp player(prefix, {x, y, z} \\ @position) do
    uniq = :rand.uniform(1_000_000_000_000)
    email = "e2e-trade-#{uniq}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Trade#{uniq}", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    suffix = uniq |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: prefix <> suffix,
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

    %{account: account, email: email, session_key: session_key, character: character}
  end

  # Real item ids the trade rules allow.
  defp tradable_ids do
    BezgelorData.Store.list(:items)
    |> Enum.filter(fn i ->
      Bitwise.band(i.bind_flags, 0x08) == 0 and not BezgelorWorld.Trade.Rules.quest_item?(i.id) and
        i.id < 200_000 and i.max_stack_count == 1
    end)
    |> Enum.map(& &1.id)
    |> Enum.take(10)
  end

  defp give(p, slot, item_id) do
    {:ok, item} =
      %InventoryItem{}
      |> InventoryItem.changeset(%{
        character_id: p.character.id,
        item_id: item_id,
        container_type: :bag,
        slot: slot,
        quantity: 1
      })
      |> Repo.insert()

    item
  end

  defp credits(p, amount), do: {:ok, _} = Inventory.modify_currency(p.character.id, :gold, amount)
  defp gold(p), do: Inventory.get_currency(p.character.id, :gold)
  defp owner(item), do: Repo.get!(InventoryItem, item.id).character_id

  defp enter(port, p) do
    client =
      port
      |> TestClient.connect()
      |> TestClient.skip_oracle(@unchecked)
      |> TestClient.hello_realm(p.account.id, p.session_key, p.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select = PacketWriter.new() |> PacketWriter.write_uint64(p.character.id) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<647::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 60_000)
    {client, _} = TestClient.collect(client, 500)
    TestClient.clear(client)
  end

  defp guid(p), do: EntityId.player(p.character.id)

  # ClientEntityCommand: SetPosition (command 2) to `position`.
  defp move(client, position) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint32(1000)
      |> PacketWriter.write_uint32(1)
      |> PacketWriter.write_bits(2, 5)
      |> PacketWriter.write_vector3(position)
      |> PacketWriter.write_bits(0, 1)
      |> PacketWriter.to_binary()

    TestClient.send_packet(client, :client_entity_command, payload)
  end

  # ServerP2PTradeUpdateItem: {owner unit id, item id, item guid, quantity}.
  defp update_item(payload) do
    reader = PacketReader.new(payload)
    {:ok, _index, reader} = PacketReader.read_uint32(reader)
    {:ok, owner, reader} = PacketReader.read_uint32(reader)
    {:ok, item_id, reader} = PacketReader.read_bits(reader, 18)
    {:ok, item_guid, reader} = PacketReader.read_uint64(reader)
    {:ok, quantity, _reader} = PacketReader.read_uint32(reader)
    {owner, item_id, item_guid, quantity}
  end

  defp send_trade(client, opcode, payload \\ <<>>), do: TestClient.send_packet(client, opcode, payload)

  # Both clients are told the same thing: expect `opcode` on each and return both payloads.
  defp both(a, b, opcode, timeout \\ 30_000) do
    {a, pa} = TestClient.expect(a, opcode, timeout)
    {b, pb} = TestClient.expect(b, opcode, timeout)
    {a, b, pa, pb}
  end

  test "invite, offers both ways, lock and accept: the exchange is atomic and both clients are told", ctx do
    [sword_id, shield_id, potion_id | _] = tradable_ids()
    sword = give(ctx.alpha, 12, sword_id)
    shield = give(ctx.alpha, 13, shield_id)
    potion = give(ctx.beta, 12, potion_id)
    credits(ctx.alpha, 5_000)
    credits(ctx.beta, 100)

    a = enter(ctx.port, ctx.alpha)
    b = enter(ctx.port, ctx.beta)
    alpha = guid(ctx.alpha)
    beta = guid(ctx.beta)

    # Alpha picks Trade on Beta (ClientP2PTradingInitiateTrade): Beta gets the prompt.
    a = send_trade(a, :client_p2p_trading_initiate_trade, <<beta::little-32>>)
    {b, <<^alpha::little-32>>} = TestClient.expect(b, :server_p2p_trade_invite)

    # Beta accepts: both windows open.
    b = send_trade(b, :client_p2p_trading_accept_invite)
    {a, b, <<@accepted>>, <<@accepted>>} = both(a, b, :server_p2p_trade_result)

    # Alpha offers the sword and the shield and 300 credits; Beta the potion and 20.
    a = send_trade(a, :client_p2p_trading_add_item, <<sword.id::little-64>>)
    a = send_trade(a, :client_p2p_trading_add_item, <<shield.id::little-64>>)
    {a, b, pa, pb} = both(a, b, :server_p2p_trade_update_item)
    sword_guid = sword.id
    assert {^alpha, ^sword_id, ^sword_guid, 1} = update_item(pa)
    assert update_item(pa) == update_item(pb)
    {a, b, _, _} = both(a, b, :server_p2p_trade_update_item)

    b = send_trade(b, :client_p2p_trading_add_item, <<potion.id::little-64>>)
    {a, b, pa, _pb} = both(a, b, :server_p2p_trade_update_item)
    potion_guid = potion.id
    assert {^beta, ^potion_id, ^potion_guid, 1} = update_item(pa)

    a = send_trade(a, :client_p2p_trading_set_money, <<300::little-64>>)
    {a, b, pa, pb} = both(a, b, :server_p2p_trade_update_money)
    assert pa == <<alpha::little-32, 300::little-64>> and pb == pa
    b = send_trade(b, :client_p2p_trading_set_money, <<20::little-64>>)
    {a, b, pa, _} = both(a, b, :server_p2p_trade_update_money)
    assert pa == <<beta::little-32, 20::little-64>>

    # Alpha locks, Beta accepts: the exchange.
    a = send_trade(a, :client_p2p_trading_commit)
    {a, b, <<@initiator_committed>>, <<@initiator_committed>>} = both(a, b, :server_p2p_trade_result)
    b = send_trade(b, :client_p2p_trading_commit)
    {a, b, <<@target_committed>>, <<@target_committed>>} = both(a, b, :server_p2p_trade_result)

    {a, <<@finished>>} = TestClient.expect(a, :server_p2p_trade_result, 30_000)
    {b, <<@finished>>} = TestClient.expect(b, :server_p2p_trade_result, 30_000)

    # Each client's inventory: what left, what arrived.
    {a, <<sword_gone::little-64, _::binary>>} = TestClient.expect(a, :server_item_delete)
    assert sword_gone in [sword.id, shield.id]
    {a, _} = TestClient.expect(a, :server_item_add)
    {b, _} = TestClient.expect(b, :server_item_delete)
    {b, _} = TestClient.expect(b, :server_item_add)

    assert owner(sword) == ctx.beta.character.id
    assert owner(shield) == ctx.beta.character.id
    assert owner(potion) == ctx.alpha.character.id
    assert gold(ctx.alpha) == 5_000 - 300 + 20
    assert gold(ctx.beta) == 100 - 20 + 300
    refute BezgelorWorld.Trade.active?(ctx.alpha.character.id)

    TestClient.close(a)
    TestClient.close(b)
  end

  test "a declined invite, and a trade cancelled by walking away", ctx do
    [sword_id | _] = tradable_ids()
    sword = give(ctx.alpha, 12, sword_id)

    a = enter(ctx.port, ctx.alpha)
    b = enter(ctx.port, ctx.beta)
    alpha = guid(ctx.alpha)
    beta = guid(ctx.beta)

    # Declined: Alpha is told, Beta's side stays quiet.
    a = send_trade(a, :client_p2p_trading_initiate_trade, <<beta::little-32>>)
    {b, <<^alpha::little-32>>} = TestClient.expect(b, :server_p2p_trade_invite)
    b = send_trade(b, :client_p2p_trading_decline_invite)
    {a, <<@declined>>} = TestClient.expect(a, :server_p2p_trade_result)
    refute BezgelorWorld.Trade.active?(ctx.alpha.character.id)
    refute BezgelorWorld.Trade.active?(ctx.beta.character.id)

    # A second invite is accepted, the sword offered, then Beta walks out of range.
    a = TestClient.clear(a)
    b = TestClient.clear(b)
    a = send_trade(a, :client_p2p_trading_initiate_trade, <<beta::little-32>>)
    {b, _} = TestClient.expect(b, :server_p2p_trade_invite)
    b = send_trade(b, :client_p2p_trading_accept_invite)
    {a, b, <<@accepted>>, _} = both(a, b, :server_p2p_trade_result)
    a = send_trade(a, :client_p2p_trading_add_item, <<sword.id::little-64>>)
    {a, b, _, _} = both(a, b, :server_p2p_trade_update_item)

    {x, y, z} = @position
    b = move(b, {x + 90.0, y, z})
    {a, <<@missing_player>>} = TestClient.expect(a, :server_p2p_trade_result, 20_000)
    {b, <<@missing_player>>} = TestClient.expect(b, :server_p2p_trade_result, 20_000)
    assert owner(sword) == ctx.alpha.character.id
    refute BezgelorWorld.Trade.active?(ctx.alpha.character.id)

    TestClient.close(a)
    TestClient.close(b)
  end

  test "cancelling, and a player who leaves mid-trade", ctx do
    [sword_id | _] = tradable_ids()
    sword = give(ctx.alpha, 12, sword_id)
    credits(ctx.alpha, 50)

    a = enter(ctx.port, ctx.alpha)
    b = enter(ctx.port, ctx.beta)
    beta = guid(ctx.beta)

    a = send_trade(a, :client_p2p_trading_initiate_trade, <<beta::little-32>>)
    {b, _} = TestClient.expect(b, :server_p2p_trade_invite)
    b = send_trade(b, :client_p2p_trading_accept_invite)
    {a, b, _, _} = both(a, b, :server_p2p_trade_result)
    a = send_trade(a, :client_p2p_trading_add_item, <<sword.id::little-64>>)
    {a, b, _, _} = both(a, b, :server_p2p_trade_update_item)

    # Beta cancels: both windows close.
    b = send_trade(b, :client_p2p_trading_cancel_trade)
    {a, <<@canceled>>} = TestClient.expect(a, :server_p2p_trade_result)
    {b, <<@canceled>>} = TestClient.expect(b, :server_p2p_trade_result)
    assert owner(sword) == ctx.alpha.character.id

    # Again, and this time Alpha's connection drops with the offer on the table.
    a = TestClient.clear(a)
    b = TestClient.clear(b)
    a = send_trade(a, :client_p2p_trading_initiate_trade, <<beta::little-32>>)
    {b, _} = TestClient.expect(b, :server_p2p_trade_invite)
    b = send_trade(b, :client_p2p_trading_accept_invite)
    {a, b, _, _} = both(a, b, :server_p2p_trade_result)
    a = send_trade(a, :client_p2p_trading_add_item, <<sword.id::little-64>>)
    {a, b, _, _} = both(a, b, :server_p2p_trade_update_item)
    a = send_trade(a, :client_p2p_trading_commit)
    {a, b, _, _} = both(a, b, :server_p2p_trade_result)

    TestClient.close(a)
    {b, <<@logout>>} = TestClient.expect(b, :server_p2p_trade_result, 20_000)
    assert owner(sword) == ctx.alpha.character.id
    assert gold(ctx.alpha) == 50
    refute BezgelorWorld.Trade.active?(ctx.beta.character.id)

    TestClient.close(b)
  end
end
