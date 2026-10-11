defmodule BezgelorWorld.E2E.GroupSessionTest do
  @moduledoc """
  Groups end to end with two headless clients (two accounts) in Northern
  Wilds: invite, accept, member stats and positions, shared kill credit,
  leave. Every packet either client receives is checked by the real client's
  parser.
  """
  use ExUnit.Case, async: false

  alias BezgelorDb.{Accounts, Characters, Realms, Repo}
  alias BezgelorProtocol.{PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient

  @moduletag :database
  @moduletag timeout: 400_000

  @position {4150.8, -724.1, -5382.8}
  @yetis [11945, 11948, 51126]
  @unchecked [:server_entity_create, :server_entity_command, :server_item_add]

  setup_all do
    port = 48_000 + rem(System.unique_integer([:positive]), 1_000)

    {:ok, _} =
      TcpListener.start_link(
        port: port,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_group_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_group_listener) end)
    {:ok, port: port}
  end

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})
    {:ok, alpha: player("Alpha"), beta: player("Beta", {4155.0, -724.1, -5382.8})}
  end

  defp player(prefix, {x, y, z} \\ @position) do
    email = "e2e#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(
          Realms.create_realm(%{name: "E2E", address: "127.0.0.1", port: 24000, type: :pve}),
          1
        )

    # Letters only (character names), unique per run.
    suffix =
      System.unique_integer([:positive])
      |> Integer.to_string()
      |> String.to_charlist()
      |> Enum.map(&(&1 + 49))
      |> to_string()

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

  defp enter(port, p) do
    client =
      port
      |> TestClient.connect()
      # Creatures (hundreds, and their movement) are checked by ClientSessionTest;
      # two clients can't oracle-check them all in time.
      |> TestClient.skip_oracle(@unchecked)
      |> TestClient.hello_realm(p.account.id, p.session_key, p.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select =
      PacketWriter.new() |> PacketWriter.write_uint64(p.character.id) |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<647::little-16>>)
    # Every packet goes through the client's parser: entering a zone takes a while.
    {client, _} = TestClient.expect(client, :server_player_entered_world, 60_000)
    {client, _} = TestClient.collect(client, 500)
    TestClient.clear(client)
  end

  defp invite(client, name) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_wide_string(name)
      |> PacketWriter.write_wide_string("")
      |> PacketWriter.to_binary()

    TestClient.send_packet(client, :client_group_invite, payload)
  end

  defp group_id(<<id::little-64, _::bits>>), do: id

  test "two players group up, see each other's stats, share a kill and leave", ctx do
    a = enter(ctx.port, ctx.alpha)
    b = enter(ctx.port, ctx.beta)
    alpha_id = ctx.alpha.character.id
    beta_id = ctx.beta.character.id

    # Alpha invites Beta: Alpha's group exists at once (just Alpha), Beta is asked.
    a = invite(a, ctx.beta.character.name)
    {a, _join} = TestClient.expect(a, :server_group_join)
    {a, _result} = TestClient.expect(a, :server_group_invite_result)
    {b, received} = TestClient.expect(b, :server_group_invite_received)
    group = group_id(received)
    assert BezgelorWorld.Group.Manager.group_id(alpha_id) == group

    # Beta accepts (ClientGroupInviteResponse: group id, accept bit, u32).
    response =
      PacketWriter.new()
      |> PacketWriter.write_uint64(group)
      |> PacketWriter.write_bits(1, 1)
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.to_binary()

    b = TestClient.send_packet(b, :client_group_invite_response, response)
    {b, _} = TestClient.expect(b, :server_group_join)
    {b, _} = TestClient.expect(b, :server_group_member_stat_update)
    {a, _} = TestClient.expect(a, :server_group_member_add)
    {a, _} = TestClient.expect(a, :server_group_member_stat_update)
    {a, _} = TestClient.expect(a, :server_group_invite_result)
    {a, _} = TestClient.expect(a, :server_entity_group_association)
    assert BezgelorWorld.Group.Manager.members(beta_id) == [alpha_id, beta_id]

    # Party chat (ClientChat channel 7): Beta hears Alpha.
    party =
      PacketWriter.new()
      |> PacketWriter.write_bits(7, 14)
      |> PacketWriter.write_uint64(0)
      |> PacketWriter.write_wide_string("hello group")
      |> PacketWriter.write_bits(0, 5)
      |> PacketWriter.write_uint16(0)
      |> PacketWriter.to_binary()

    a = TestClient.send_packet(a, :client_chat, party)
    {a, _} = TestClient.expect(a, :server_chat_accept)
    {b, _} = TestClient.expect(b, :server_chat)

    # Positions go out each second; Beta's health change reaches Alpha.
    {a, _} = TestClient.expect(a, :server_group_position_update, 5_000)
    beta_guid = BezgelorCore.EntityId.player(beta_id)
    :ok = BezgelorWorld.Zone.Instance.update_entity({426, 1}, beta_guid, &%{&1 | health: 123})
    a = TestClient.clear(a)
    {a, stats} = TestClient.expect(a, :server_group_member_stat_update, 5_000)
    assert <<^group::little-64, _::bits>> = stats

    # Alpha kills a yeti: Beta, grouped and close by, gets experience too.
    alpha_guid = BezgelorCore.EntityId.player(alpha_id)

    yeti =
      BezgelorWorld.CreatureManager.get_creatures_in_range(426, @position, 90.0)
      |> Enum.find(&(&1.entity.creature_id in @yetis and &1.entity.health > 0))

    assert yeti, "no yeti near the test position"
    b = TestClient.clear(b)

    {:ok, :killed, _} =
      BezgelorWorld.CreatureManager.damage_creature(426, yeti.entity.guid, alpha_guid, 1_000_000)

    {b, _} = TestClient.expect(b, :server_experience_gained)

    # Alpha takes Reporting for Duty from Commander Durek (in sight) and shares
    # it: Beta is offered it and accepts.
    accept =
      PacketWriter.new()
      |> PacketWriter.write_bits(300, 9)
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.write_bits(3480, 15)
      |> PacketWriter.to_binary()

    a = TestClient.send_packet(a, :client_quest_accept, accept)
    {a, _} = TestClient.expect(a, :server_quest_state_change)

    a =
      TestClient.send_packet(
        a,
        :client_quest_share,
        PacketWriter.new() |> PacketWriter.write_bits(3480, 15) |> PacketWriter.to_binary()
      )

    {b, shared} = TestClient.expect(b, :server_quest_shared)
    assert <<^alpha_guid::little-32, _::bits>> = shared

    share_result =
      PacketWriter.new()
      |> PacketWriter.write_bits(3480, 15)
      |> PacketWriter.write_bits(1, 1)
      |> PacketWriter.to_binary()

    b = TestClient.send_packet(b, :client_quest_share_result, share_result)
    {b, _} = TestClient.expect(b, :server_quest_state_change)

    # Beta leaves: a group of two disbands; both are told.
    leave =
      PacketWriter.new()
      |> PacketWriter.write_uint64(group)
      |> PacketWriter.write_bits(0, 1)
      |> PacketWriter.to_binary()

    b = TestClient.send_packet(b, :client_group_leave, leave)
    {b, _} = TestClient.expect(b, :server_group_leave)
    {b, _} = TestClient.expect(b, :server_group_action_result)
    {a, _} = TestClient.expect(a, :server_group_leave)
    BezgelorWorld.Group.Manager.sync()
    assert BezgelorWorld.Group.Manager.group_id(alpha_id) == nil

    TestClient.close(a)
    TestClient.close(b)
  end
end
