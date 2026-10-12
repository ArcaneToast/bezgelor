defmodule BezgelorWorld.E2E.RuneSessionTest do
  @moduledoc """
  End to end through the real world listener with `BezgelorWorld.TestClient`
  (every packet the server sends is checked by the real client's parser): a
  character at the Gallow Crafting Station engraves runes into an excellent
  breastplate (ClientCraftingRuneInstall), gets the item again with the runes
  in its Glyphs and ServerTradeskillSigilResult Success; an install with a rune
  of the wrong element is refused with the InvalidSlot result and consumes
  nothing.
  """
  use BezgelorDb.DataCase

  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorProtocol.{PacketReader, PacketWriter, TcpListener}
  alias BezgelorWorld.Inventory
  alias BezgelorWorld.TestClient
  alias BezgelorWorld.Zone.Instance

  @moduletag timeout: 400_000

  @station {4205.015, -1041.89, -3980.783}
  @gear 1219
  @fire_rune 78_240
  @water_rune 78_242

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_rune_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_rune_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_rune_listener)}
  end

  defp new_character do
    email = "rune#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "E2E", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {x, y, z} = @station

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Engraver#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        level: 10,
        faction_id: 167,
        world_id: 51,
        world_zone_id: 21,
        location_x: x,
        location_y: y,
        location_z: z
      })

    %{account: account, email: email, session_key: session_key, character: character}
  end

  defp give(cid, item_id, count, attrs \\ %{}) do
    {:ok, model} = cid |> Inventory.load() |> Inventory.create(item_id, count, :admin, attrs: attrs)
    {:ok, _} = Inventory.commit(model)
  end

  # ClientCraftingRuneInstall: item guid u64, count u32, the rune for every slot (u32)
  defp install(guid, runes) do
    writer = PacketWriter.new() |> PacketWriter.write_uint64(guid) |> PacketWriter.write_uint32(length(runes))
    runes |> Enum.reduce(writer, &PacketWriter.write_uint32(&2, &1)) |> PacketWriter.to_binary()
  end

  # ServerTradeskillSigilResult: 4 bits
  defp sigil_result(payload) do
    {:ok, result, _} = PacketReader.read_bits(PacketReader.new(payload), 4)
    result
  end

  test "engrave runes; a rune of the wrong element is refused", %{port: port} do
    who = new_character()
    cid = who.character.id
    player = BezgelorCore.EntityId.player(cid)

    # an excellent breastplate with a Fire, a Water and a Fusion slot, and two runes
    give(cid, @gear, 1, %{runes: %{"slots" => [4, 2, 7], "installed" => [0, 0, 0]}})
    give(cid, @fire_rune, 1)
    give(cid, @water_rune, 1)
    item = cid |> BezgelorDb.Inventory.get_items() |> Enum.find(&(&1.item_id == @gear))

    client =
      port
      |> TestClient.connect()
      |> TestClient.hello_realm(who.account.id, who.session_key, who.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select = PacketWriter.new() |> PacketWriter.write_uint64(cid) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    {client, _} = TestClient.expect(client, :server_professions_load, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<21::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 300_000)
    {client, _} = TestClient.collect(client, 500)
    client = TestClient.clear(client)

    :ok = Instance.player_moved({51, 1}, player, @station, {0.0, 0.0, 0.0})

    # the water rune in the fire slot: refused (InvalidSlot, 3)
    client = TestClient.send_packet(client, :client_crafting_rune_install, install(item.id, [@water_rune, 0, 0]))
    {client, result} = TestClient.expect(client, :server_tradeskill_sigil_result, 30_000)
    assert sigil_result(result) == 3
    assert cid |> Inventory.load() |> Inventory.item_count(@water_rune) == 1

    # the fire rune in the fire slot, the water rune in the water slot
    client = TestClient.clear(client)
    client = TestClient.send_packet(client, :client_crafting_rune_install, install(item.id, [@fire_rune, @water_rune, 0]))
    {client, _item} = TestClient.expect(client, :server_item_add, 30_000)
    {client, result} = TestClient.expect(client, :server_tradeskill_sigil_result, 30_000)
    assert sigil_result(result) == 0

    stored = cid |> BezgelorDb.Inventory.get_items() |> Enum.find(&(&1.item_id == @gear))
    assert %{"installed" => [@fire_rune, @water_rune, 0]} = stored.runes
    assert cid |> Inventory.load() |> Inventory.item_count(@fire_rune) == 0
    TestClient.close(client)
  end
end
