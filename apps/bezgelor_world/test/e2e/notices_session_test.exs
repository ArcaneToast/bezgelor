defmodule BezgelorWorld.E2E.NoticesSessionTest do
  @moduledoc """
  A headless client logs in over the real protocol and, a moment after entering the world, gets
  the login notices (docs/design/login-notices.md): the release notes as the realm broadcast
  window, the `!bug` reminder as a chat line, never the draft. Every server packet is checked by
  the client oracle. (The character select titles come from the realm server:
  `BezgelorRealm.Integration.RealmFlowTest`.)
  """
  use BezgelorDb.DataCase
  @moduletag no_client_data: :database

  alias BezgelorDb.{Accounts, Characters, Notices, Realms, Repo}
  alias BezgelorDb.Schema.Notice
  alias BezgelorProtocol.{PacketReader, PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient

  @moduletag timeout: 180_000

  @position {4150.8, -724.1, -5382.8}

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_notices_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_notices_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_notices_listener)}
  end

  setup do
    previous = Application.get_env(:bezgelor_world, :notices)
    Application.put_env(:bezgelor_world, :notices, enabled: true, delay_ms: 500)
    on_exit(fn -> Application.put_env(:bezgelor_world, :notices, previous || []) end)

    Repo.delete_all(Notice)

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
        name: "Noticed#{System.unique_integer([:positive])}",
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

  defp log_in_and_enter(ctx) do
    client =
      ctx.port
      |> TestClient.connect()
      |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select = PacketWriter.new() |> PacketWriter.write_uint64(ctx.character.id) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<647::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 90_000)
    client
  end

  defp broadcast(client) do
    {client, payload} = TestClient.expect(client, :server_realm_broadcast, 30_000)
    r = PacketReader.new(payload)
    {:ok, tier, r} = PacketReader.read_bits(r, 2)
    {:ok, text, _} = PacketReader.read_wide_string(r)
    {client, {tier, text}}
  end

  test "the published notices arrive after entering the world: the window first, then the chat line", ctx do
    {:ok, notes} =
      Notices.create(%{
        title: "Release 0.2",
        body: "Adventures and world bosses.",
        kind: "release_notes",
        delivery: "window",
        status: "published",
        position: 0
      })

    {:ok, _} =
      Notices.create(%{
        title: "Found a bug? Type !bug in chat",
        kind: "reminder",
        delivery: "chat",
        status: "published",
        position: 10
      })

    {:ok, _} = Notices.create(%{title: "Not ready", status: "draft", position: 5})

    client = log_in_and_enter(ctx)

    {client, first} = broadcast(client)
    {client, second} = broadcast(client)
    assert first == {0, "Release 0.2\n\nAdventures and world bosses."}
    assert second == {2, "Found a bug? Type !bug in chat"}

    # No third notice (the draft).
    {client, packets} = TestClient.collect(client, 1_500)
    refute Enum.any?(packets, &match?({:server_realm_broadcast, _}, &1))

    # The account saw the release notes window.
    assert Notices.seen_versions(ctx.account.id, [notes.id]) == %{notes.id => 1}
    TestClient.close(client)
  end
end
