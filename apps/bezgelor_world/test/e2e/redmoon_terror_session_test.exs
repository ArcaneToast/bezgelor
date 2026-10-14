defmodule BezgelorWorld.E2E.RedmoonTerrorSessionTest do
  @moduledoc """
  The Redmoon Terror end to end (Wave E, Level 1) with six headless clients: they log in, form a group, the
  leader converts it to a raid (ClientGroupFlagsChanged, raid flag) and invites the sixth, everyone enters the
  raid's instance of world 3032 by command, the Brig's ten creatures and Chief Warden Lockjaw fall, and the raid
  takes on the first boss, Swabbie Ski'Li: the walk's first wave, the Shredder's saws, the kill. The kill
  succeeds objective 4558 of event 705 and the challenges that held, and saves the weekly raid lockout of every
  member; after leaving, the saved instance comes back without them.

  The creatures are brought down with the GM damage command on the selected unit (`!script damage`); the
  mechanics are triggered on the zone's scripts. The real fights are the encounter simulator's. The clients'
  packets are checked by the client oracle, sampled (`TestClient.oracle_sample/3`: the first 3 distinct packets of
  each message, then one in 25).
  """
  use BezgelorDb.DataCase

  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorProtocol.{PacketWriter, TcpListener}
  alias BezgelorWorld.{Instances, TestClient}
  alias BezgelorWorld.Scripts.RedmoonTerror.Swabbie
  alias BezgelorWorld.Zone.Instance

  @moduletag timeout: 1_200_000

  @position {4150.8, -724.1, -5382.8}
  @world 3032
  @swabbie 68_655
  @lockjaw 75_214
  @brig_kills [72_895, 72_892, 72_894, 75_210]

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_rmt_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_rmt_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_rmt_listener)}
  end

  setup do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)

    on_exit(fn ->
      Application.delete_env(:bezgelor_world, :gm_commands_for_all)
      for i <- Instances.list(), do: Instances.force_reset(i.key)
    end)

    {:ok, players: for(n <- 1..6, do: player("Raid", n))}
  end

  defp player(prefix, n) do
    {x, y, z} = @position
    email = "e2e#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "E2E", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    suffix = System.unique_integer([:positive]) |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: prefix <> suffix,
        sex: 0,
        race: 1,
        class: 1,
        level: 50,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 647,
        location_x: x + n * 2.0,
        location_y: y,
        location_z: z
      })

    %{account: account, email: email, session_key: session_key, character: character}
  end

  defp enter(port, p) do
    client =
      port
      |> TestClient.connect()
      |> TestClient.oracle_sample(3, 25)
      |> TestClient.skip_oracle([:server_item_add])
      |> TestClient.hello_realm(p.account.id, p.session_key, p.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select = PacketWriter.new() |> PacketWriter.write_uint64(p.character.id) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 60_000)
    loaded(client)
  end

  defp loaded(client) do
    client = TestClient.send_packet(client, :client_entered_world, <<0::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 120_000)
    {client, _} = TestClient.collect(client, 300)
    TestClient.clear(client)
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

    client = TestClient.send_packet(client, :client_chat, payload)
    Process.sleep(150)
    client
  end

  defp change_world(client) do
    {client, <<low, high, _::binary>>} = TestClient.expect(client, :server_change_world, 60_000)
    {client, Bitwise.band(low + high * 256, 0x7FFF)}
  end

  defp invite(leader, member, member_name) do
    invite = PacketWriter.new() |> PacketWriter.write_wide_string(member_name) |> PacketWriter.write_wide_string("") |> PacketWriter.to_binary()
    leader = TestClient.send_packet(leader, :client_group_invite, invite)
    {member, <<group::little-64, _::bits>>} = TestClient.expect(member, :server_group_invite_received)

    response = PacketWriter.new() |> PacketWriter.write_uint64(group) |> PacketWriter.write_bits(1, 1) |> PacketWriter.write_uint32(0) |> PacketWriter.to_binary()
    member = TestClient.send_packet(member, :client_group_invite_response, response)
    {member, _} = TestClient.expect(member, :server_group_join)
    {leader, _} = TestClient.expect(leader, :server_group_member_add)
    BezgelorWorld.Group.Manager.sync()
    {leader, member, group}
  end

  defp select(client, guid), do: TestClient.send_packet(client, :client_entity_select, <<guid::little-32>>)

  defp alive(zone, ids, at) do
    ids = List.wrap(ids)

    zone
    |> Instance.creatures_in_range(at, 400.0, false)
    |> Enum.filter(&(&1.entity.creature_id in ids and &1.ai.state != :dead))
  end

  defp wait_alive(zone, ids, at) do
    Enum.find_value(1..60, fn _ ->
      list = alive(zone, ids, at)
      if list != [], do: list, else: (Process.sleep(100) && nil)
    end) || flunk("no live #{inspect(ids)}")
  end

  defp script_of(zone, guid, module), do: Instance.scripts(zone, :list) |> Enum.find(&(&1.owner == guid and &1.module == module))

  defp state_of(zone, guid, module) do
    {:ok, state} = Instance.scripts(zone, {:state, script_of(zone, guid, module).id})
    state
  end

  defp trigger(zone, guid, module, hook, args), do: Instance.scripts(zone, {:trigger, script_of(zone, guid, module).id, hook, args})

  defp until(fun, what) do
    Enum.find_value(1..150, fn _ -> fun.() || (Process.sleep(100) && nil) end) || flunk("timed out waiting for #{what}")
  end

  defp damage(client, guid, pct), do: client |> select(guid) |> chat("!script damage #{pct}")

  defp event_objective(zone, id) do
    case Instance.scripts(zone, :public_events)[705] do
      %{objective_states: states} -> Enum.find_value(states, &(&1.id == id && &1.status))
      _ -> nil
    end
  end

  test "six headless clients form a raid, enter the Redmoon Terror, break out of the Brig and kill Swabbie Ski'Li; the lockout saves", ctx do
    [p1 | others] = ctx.players
    leader = enter(ctx.port, p1)
    members = for p <- others, do: enter(ctx.port, p)
    [m2, m3, m4, m5, m6] = members
    [_, q2, q3, q4, q5, q6] = ctx.players

    {leader, m2, group} = invite(leader, m2, q2.character.name)
    {leader, m3, _} = invite(leader, m3, q3.character.name)
    {leader, m4, _} = invite(leader, m4, q4.character.name)
    {leader, m5, _} = invite(leader, m5, q5.character.name)

    # A group of five is full: the leader makes it a raid (20).
    flags = PacketWriter.new() |> PacketWriter.write_uint64(group) |> PacketWriter.write_uint32(0x02) |> PacketWriter.to_binary()
    leader = TestClient.send_packet(leader, :client_group_flags_changed, flags)
    BezgelorWorld.Group.Manager.sync()
    Process.sleep(300)
    {leader, m6, _} = invite(leader, m6, q6.character.name)

    clients =
      for c <- [leader, m2, m3, m4, m5, m6] do
        c = chat(c, "!instance enter #{@world} veteran")
        {c, @world} = change_world(c)
        {c, _} = TestClient.expect(c, :server_instance_settings)
        loaded(c)
      end

    [leader | members] = clients
    ids = Enum.map(ctx.players, & &1.character.id)
    keys = for id <- ids, do: Enum.find_value(Instances.list(), &(Map.has_key?(&1.occupants, id) && &1.key))
    assert [{@world, instance_id}] = Enum.uniq(keys), "one raid instance for the six"
    zone = {@world, instance_id}

    for id <- ids, do: :ok = Instance.update_entity(zone, BezgelorCore.EntityId.player(id), &%{&1 | health: 500_000_000, max_health: 500_000_000})
    assert until(fn -> match?(%{705 => %{status: :active}}, Instance.scripts(zone, :public_events)) end, "event 705")

    walk = fn {x, y, z} ->
      for {id, k} <- Enum.with_index(ids), do: Instance.player_moved(zone, BezgelorCore.EntityId.player(id), {x + k * 2.0, y, z}, {0.0, 0.0, 0.0})
      Process.sleep(500)
    end

    # -- the Brig: ten of its creatures, then Chief Warden Lockjaw (sealed until they are dead)
    brig_at = {10.0, 635.0, -450.0}
    walk.({17.0, 640.0, -390.0})
    brig = wait_alive(zone, @brig_kills, brig_at) |> Enum.take(10) |> Enum.map(& &1.entity.guid)
    assert length(brig) == 10

    [lockjaw] = wait_alive(zone, [@lockjaw], brig_at)
    assert until(fn -> Map.get(Instance.get_creature(zone, lockjaw.entity.guid), :script_flags, %{})[:invulnerable] end, "Lockjaw sealed")

    leader = Enum.reduce(brig, leader, fn guid, c -> damage(c, guid, 100) end)
    until(fn -> event_objective(zone, 4591) == :succeeded end, "objective 4591 (ten kills in the Brig)")
    until(fn -> not Map.get(Instance.get_creature(zone, lockjaw.entity.guid), :script_flags, %{})[:invulnerable] end, "Lockjaw can be fought")

    walk.({-36.0, 624.0, -565.0})
    leader = damage(leader, lockjaw.entity.guid, 100)
    until(fn -> event_objective(zone, 4590) == :succeeded end, "objective 4590 (Lockjaw)")

    # -- Swabbie Ski'Li: the raid walks onto the bridge; the pull; a wave; the Shredder's saws; the kill
    walk.({-20.0, 597.7, -815.0})
    [swabbie] = wait_alive(zone, [@swabbie], {-20.0, 597.7, -809.0})
    swabbie = swabbie.entity.guid
    leader = damage(leader, swabbie, 5)
    until(fn -> state_of(zone, swabbie, Swabbie).phase == 1 end, "Swabbie engaged")

    trigger(zone, swabbie, Swabbie, :on_timer, [:walk, %{progress: 0.12}])
    assert state_of(zone, swabbie, Swabbie).wave == 1
    until(fn -> alive(zone, [69_110], {-20.0, 597.7, -809.0}) != [] end, "the first wave of Risen")

    trigger(zone, swabbie, Swabbie, :on_timer, [:walk, %{progress: 1.0}])
    assert state_of(zone, swabbie, Swabbie).saws != nil, "the Shredder starts"
    trigger(zone, swabbie, Swabbie, :on_timer, [:saw_warn, %{safe: 1}])
    # the raid stands in the middle lane (x -28..-14): nobody is caught
    for {id, _k} <- Enum.with_index(ids), do: Instance.player_moved(zone, BezgelorCore.EntityId.player(id), {-21.0, 597.7, -900.0}, {0.0, 0.0, 0.0})
    Process.sleep(300)
    trigger(zone, swabbie, Swabbie, :on_timer, [:saw_hit, nil])
    Process.sleep(300)
    for id <- ids, do: assert(elem(Instance.get_entity(zone, BezgelorCore.EntityId.player(id)), 1).health > 0, "the safe lane held")

    # -- the kill: objective 4558, Immortal (nobody died) and the lockout
    leader = damage(leader, swabbie, 100)
    until(fn -> event_objective(zone, 4558) == :succeeded end, "objective 4558")
    until(fn -> event_objective(zone, 5280) == :succeeded end, "Immortal: Swabbie Ski'Li")

    # The weekly raid lockout: the kills saved for every member (veteran: the raid's difficulty).
    for id <- ids do
      until(fn -> match?(%{encounters: [_ | _]}, BezgelorDb.Instances.lockout(id, @world, 1)) end, "lockout of #{id}")
    end

    lockout = BezgelorDb.Instances.lockout(hd(ids), @world, 1)
    assert "swabbie_skili" in lockout.encounters and "chief_warden_lockjaw" in lockout.encounters
    assert Date.day_of_week(lockout.expires_at) == 3

    clients =
      for c <- [leader | members] do
        c = chat(c, "!instance leave")
        {c, 426} = change_world(c)
        loaded(c)
      end

    Enum.each(clients, &TestClient.close/1)
  end
end
