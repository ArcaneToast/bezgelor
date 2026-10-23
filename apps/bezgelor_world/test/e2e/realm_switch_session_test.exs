defmodule BezgelorWorld.E2E.RealmSwitchSessionTest do
  @moduledoc """
  The realm switch (bez-bt72): a client on one realm picks another from the realm
  list (ClientRealmSelect), gets ServerNewRealm with a fresh session key, and
  presents that key to the world (ClientHelloRealm). The key the realm select
  stores and the form the world auth checks must be the same, so the second
  hello is accepted. And a character that belongs to another realm is refused
  on character select (ServerCharacterSelectFail, result Failed = 2: the value
  NexusForever sends for a character the session does not own; the client's own
  enum is FailedRename, Failed, FailedDisabled, FailedCharacterInWorld).
  """
  use ExUnit.Case, async: false

  alias BezgelorDb.{Accounts, Characters, Realms, Repo}
  alias BezgelorProtocol.{PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient

  @moduletag :database
  @moduletag timeout: 240_000

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})

    n = System.unique_integer([:positive])
    {:ok, here} = Realms.create_realm(%{name: "SwitchA#{n}", address: "127.0.0.1", port: 24000, type: :pve})
    {:ok, there} = Realms.create_realm(%{name: "SwitchB#{n}", address: "127.0.0.1", port: 24001, type: :pve})
    {:ok, there} = Realms.set_online(there, true)

    previous = Application.get_env(:bezgelor_realm, :realm_id)
    Application.put_env(:bezgelor_realm, :realm_id, here.id)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_realm, :realm_id, previous),
        else: Application.delete_env(:bezgelor_realm, :realm_id)
    end)

    email = "switch#{n}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    # What the realm server stores at login (RealmAuthHandler): the key as hex.
    {:ok, account} = Accounts.update_session_key(account, Accounts.encode_session_key(session_key))

    mine = character(account, here, "Here" <> letters(n))
    theirs = character(account, there, "There" <> letters(n))

    listener = :"e2e_realm_switch_listener_#{n}"

    {:ok, _} =
      Supervisor.start_link(
        [
          TcpListener.child_spec(
            port: 0,
            handler: BezgelorProtocol.Connection,
            handler_opts: [connection_type: :world],
            name: listener
          )
        ],
        strategy: :one_for_one
      )

    {:ok,
     account: account,
     email: email,
     session_key: session_key,
     there: there,
     mine: mine,
     theirs: theirs,
     port: TcpListener.get_port(listener)}
  end

  # Character names are letters only.
  defp letters(n), do: n |> Integer.to_string() |> String.replace(~r/\d/, &<<?a + String.to_integer(&1)>>)

  defp character(account, realm, name) do
    {:ok, c} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: name,
        sex: 0,
        race: 1,
        class: 1,
        level: 3,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 647,
        location_x: 4150.8,
        location_y: -724.1,
        location_z: -5382.8
      })

    c
  end

  test "auth -> realm list -> select another realm -> world auth with the new key succeeds", ctx do
    client =
      ctx.port
      |> TestClient.connect()
      |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
      |> TestClient.send_packet(:client_realm_list, <<>>)
      |> TestClient.expect(:server_realm_list)
      |> elem(0)

    select = PacketWriter.new() |> PacketWriter.write_uint32(ctx.there.id) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_realm_select, select)
    {client, payload} = TestClient.expect(client, :server_new_realm)

    # ServerNewRealm: uint32 unused, then the 16-byte key.
    <<_unused::32, new_key::binary-size(16), _::binary>> = payload
    refute new_key == ctx.session_key
    TestClient.close(client)

    # The client reconnects to the chosen realm's world and presents the new key.
    switched =
      ctx.port
      |> TestClient.connect()
      |> TestClient.hello_realm(ctx.account.id, new_key, ctx.email)
      |> TestClient.send_packet(:client_character_list, <<>>)

    {switched, _list} = TestClient.expect(switched, :server_character_list)
    TestClient.close(switched)
  end

  test "selecting a character of another realm is refused with ServerCharacterSelectFail", ctx do
    client =
      ctx.port
      |> TestClient.connect()
      |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)

    select = PacketWriter.new() |> PacketWriter.write_uint64(ctx.theirs.id) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, payload} = TestClient.expect(client, :server_character_select_fail)

    # Result is 3 bits, 2 = Failed.
    assert <<0::5, 2::3>> = payload
    refute Enum.any?(client.inbox, fn {op, _} -> op == :server_player_create end)
    TestClient.close(client)
  end
end
