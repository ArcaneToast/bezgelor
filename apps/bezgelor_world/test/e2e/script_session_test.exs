defmodule BezgelorWorld.E2E.ScriptSessionTest do
  @moduledoc """
  Zone scripts over the wire with `BezgelorWorld.TestClient` (every packet
  checked by the real client's parser):

    * a new Exile entering Northern Wilds without "Reporting for Duty" gets the
      arrival cinematic after the loading screen; ClientCinematicState Ended
      frees the queue for the next one (`!script cinematic tutorial`);
    * Kraggar in Algoroc (world 51): `!script signal spawn_now` spawns him
      at his anchor, the player selects and damages him (`!script damage`),
      he fights back with his abilities (ServerSpellStart with telegraphs) and
      enters his second phase.
  """
  use ExUnit.Case, async: false

  alias BezgelorDb.{Accounts, Characters, Realms, Repo}
  alias BezgelorProtocol.{PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient

  @moduletag :database
  @moduletag timeout: 300_000

  @northern_wilds {4150.8, -724.1, -5382.8}
  # Kraggar's anchor (WorldLocation2 20146), Rockridge Hollow, Algoroc.
  @rockridge {3545.0, -928.08, -3314.47}
  @kraggar 26_732

  setup_all do
    port = 48_000 + rem(System.unique_integer([:positive]), 1_000)

    {:ok, _} =
      TcpListener.start_link(
        port: port,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_script_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_script_listener) end)
    {:ok, port: port}
  end

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :gm_commands_for_all) end)

    email = "e2escript#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(
          Realms.create_realm(%{name: "E2E", address: "127.0.0.1", port: 24000, type: :pve}),
          1
        )

    {:ok, account: account, email: email, session_key: session_key, realm: realm}
  end

  defp character(ctx, world_id, world_zone_id, {x, y, z}, level) do
    {:ok, character} =
      Characters.create_character(ctx.account.id, %{
        realm_id: ctx.realm.id,
        name: "Scripted#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        level: level,
        faction_id: 167,
        world_id: world_id,
        world_zone_id: world_zone_id,
        location_x: x,
        location_y: y,
        location_z: z
      })

    character
  end

  defp log_in(ctx) do
    ctx.port
    |> TestClient.connect()
    |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
    |> TestClient.send_packet(:client_character_list, <<>>)
    |> TestClient.expect(:server_character_list)
    |> elem(0)
  end

  defp enter_world(client, character, zone_id) do
    select =
      PacketWriter.new() |> PacketWriter.write_uint64(character.id) |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<zone_id::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 120_000)
    client
  end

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

  test "Northern Wilds: the arrival cinematic after loading, then the queue on ClientCinematicState",
       ctx do
    character = character(ctx, 426, 647, @northern_wilds, 3)
    client = ctx |> log_in() |> enter_world(character, 647)

    # The intro, whole, each packet accepted by the client.
    {client, notify} = TestClient.expect(client, :server_cinematic_notify, 30_000)
    assert <<7::little-16, 2::little-16, 11_000::little-32, _::binary>> = notify
    {client, _} = TestClient.expect(client, :server_cinematic_text)
    {client, _} = TestClient.expect(client, :server_cinematic_camera_spline)
    {client, _} = TestClient.expect(client, :server_cinematic_complete)
    # (The closing ServerCinematicNotify is still in the inbox.)
    client = TestClient.clear(client)

    # Ended (ClientCinematicState 3): the next cinematic may play.
    client = TestClient.send_packet(client, :client_cinematic_state, <<3, 0>>)
    client = chat(client, "!script cinematic tutorial")
    {client, notify} = TestClient.expect(client, :server_cinematic_notify, 30_000)
    assert <<7::little-16, 2::little-16, 50_000::little-32, _::binary>> = notify
    {client, _} = TestClient.expect(client, :server_cinematic_complete, 60_000)
    TestClient.close(client)
  end

  test "Kraggar: spawn, select, damage, his abilities with telegraphs, his second phase", ctx do
    character = character(ctx, 51, 27, @rockridge, 50)

    client =
      ctx
      |> log_in()
      # Algoroc is busy: creature creates and movement are checked by other tests.
      |> TestClient.skip_oracle([:server_entity_create, :server_entity_command])
      |> enter_world(character, 27)

    {client, _} = TestClient.collect(client, 1_000)
    client = TestClient.clear(client)

    # A raid boss against one player: enough health to survive the test.
    player = BezgelorCore.EntityId.player(character.id)

    :ok =
      BezgelorWorld.Zone.Instance.update_entity(
        {51, 1},
        player,
        &%{&1 | health: 50_000_000, max_health: 50_000_000}
      )

    client = chat(client, "!script signal spawn_now")

    boss =
      Enum.find_value(1..50, fn _ ->
        Process.sleep(100)

        BezgelorWorld.CreatureManager.get_creatures_in_range(51, @rockridge, 60.0)
        |> Enum.find(&(&1.entity.creature_id == @kraggar))
      end)

    assert boss, "Kraggar did not spawn"
    guid = boss.entity.guid

    client = TestClient.send_packet(client, :client_entity_select, <<guid::little-32>>)
    client = chat(client, "!script damage 10")

    # He fights: abilities through the spell pipeline (ServerSpellStart).
    {client, start} = TestClient.expect(client, :server_spell_start, 60_000)
    assert byte_size(start) > 20

    # 30% more: below 75%, phase 2.
    client = chat(client, "!script damage 20")

    assert Enum.find_value(1..50, fn _ ->
             Process.sleep(100)
             list = BezgelorWorld.Zone.Instance.scripts({51, 1}, :list)
             Enum.find(list, &(&1.owner == guid and &1.state =~ "phase: 2"))
           end)

    TestClient.close(client)
  end
end
