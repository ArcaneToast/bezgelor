defmodule BezgelorWorld.E2E.CleanStopSessionTest do
  @moduledoc """
  A clean stop logs every player out (bez-jio). The world listener is embedded
  in the world's supervision tree (`BezgelorProtocol.TcpListener.child_spec/1`),
  so stopping the tree shuts its connections down, and a connection traps that
  exit: its `terminate/2` takes the player out of the world (the logout event,
  the queued writes flushed, the position saved) while the zones and the
  database are still up. Before, the connections were killed without it.
  """
  use ExUnit.Case, async: false

  alias BezgelorDb.{Accounts, Characters, Inventory, Realms, Repo, WriteBehind}
  alias BezgelorProtocol.{PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient

  @moduletag :database
  @moduletag timeout: 240_000

  @position {4150.8, -724.1, -5382.8}

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})

    email = "stop#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(
          Realms.create_realm(%{name: "E2E", address: "127.0.0.1", port: 24000, type: :pve}),
          1
        )

    {x, y, z} = @position

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Stop#{System.unique_integer([:positive])}",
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

  test "stopping the world's listener logs the player out before the connection ends", ctx do
    test = self()
    handler = "clean-stop-#{ctx.character.id}"
    cid = ctx.character.id

    :telemetry.attach_many(
      handler,
      [[:bezgelor, :session, :logout], [:bezgelor, :session, :disconnected]],
      fn [_, _, event], _, meta, _ -> send(test, {event, meta}) end,
      nil
    )

    on_exit(fn -> :telemetry.detach(handler) end)

    spec =
      TcpListener.child_spec(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_clean_stop_listener
      )

    {:ok, sup} = Supervisor.start_link([spec], strategy: :one_for_one)
    port = TcpListener.get_port(:e2e_clean_stop_listener)

    client =
      port
      |> TestClient.connect()
      |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select = PacketWriter.new() |> PacketWriter.write_uint64(cid) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<647::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 90_000)

    # Loot credits, told at once and written behind.
    {:ok, total} = Inventory.add_currency_behind(cid, :gold, 25)

    :ok = Supervisor.stop(sup)

    # The connection's terminate/2 ran the logout: the session.logout event, then
    # its end. The logout flushed the character's queue.
    assert_receive {:logout, %{character_id: ^cid}}, 10_000
    assert_receive {:disconnected, _}, 10_000
    assert WriteBehind.pending(cid) == 0
    assert Inventory.get_currency(cid, :gold) == total

    TestClient.close(client)
  end
end
