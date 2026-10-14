defmodule BezgelorWorld.E2E.InitializationCoreY83SessionTest do
  @moduledoc """
  The Initialization Core Y-83 end to end (Wave E, Level 1-2) with six headless clients: they log in, form a group,
  the leader converts it to a raid (ClientGroupFlagsChanged, raid flag) and invites the sixth, everyone enters the
  raid's instance of world 3040 by command, the Freebots fall (objective 4633), the six Control Panels and the
  Quarantine Door open the way (2681, 2682), the raid takes on the Prime Evolutionary Operants (the raid's one
  encounter and so its first boss): the pull, the compromised Operant at 60 % starts a Transmission (the raid
  is pulled in, the maze runs its twelve seconds live, Expulsion, the compromise moves on) and the three fall. The kill
  succeeds objective 2683 of event 595 and Immortal, ends the event and saves the weekly raid lockout of every
  member; after leaving, the saved instance comes back without them.

  The creatures are brought down with the GM damage command on the selected unit (`!script damage`); the panels
  and the door are activated on the map script. The real fight is the encounter simulator's. The clients' packets
  are checked by the client oracle, sampled (`TestClient.oracle_sample/3`: the first 3 distinct packets of each
  message, then one in 25).
  """
  use BezgelorDb.DataCase

  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorProtocol.{PacketWriter, TcpListener}
  alias BezgelorWorld.{Instances, TestClient}
  alias BezgelorWorld.Scripts.InitializationCoreY83, as: Raid
  alias BezgelorWorld.Scripts.InitializationCoreY83.{Controller, Operants}
  alias BezgelorWorld.Zone.Instance

  @moduletag timeout: 1_200_000

  @position {4150.8, -724.1, -5382.8}
  @world 3040
  @operant 50_472
  @freebot 68_859
  @panel 68_824
  @door 66_047

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_y83_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_y83_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_y83_listener)}
  end

  setup do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)

    on_exit(fn ->
      Application.delete_env(:bezgelor_world, :gm_commands_for_all)
      for i <- Instances.list(), do: Instances.force_reset(i.key)
    end)

    {:ok, players: for(n <- 1..6, do: player("Core", n))}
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

  defp alive(zone, ids, at, range \\ 400.0) do
    ids = List.wrap(ids)

    zone
    |> Instance.creatures_in_range(at, range, false)
    |> Enum.filter(&(&1.entity.creature_id in ids and &1.ai.state != :dead))
  end

  defp wait_alive(zone, ids, at, range \\ 400.0) do
    Enum.find_value(1..60, fn _ ->
      list = alive(zone, ids, at, range)
      if list != [], do: list, else: (Process.sleep(100) && nil)
    end) || flunk("no live #{inspect(ids)}")
  end

  defp script_of(zone, owner, module), do: Instance.scripts(zone, :list) |> Enum.find(&(&1.owner == owner and &1.module == module))

  defp state_of(zone, owner, module) do
    {:ok, state} = Instance.scripts(zone, {:state, script_of(zone, owner, module).id})
    state
  end

  defp trigger(zone, owner, module, hook, args), do: Instance.scripts(zone, {:trigger, script_of(zone, owner, module).id, hook, args})

  defp until(fun, what, tries \\ 150) do
    Enum.find_value(1..tries, fn _ -> fun.() || (Process.sleep(100) && nil) end) || flunk("timed out waiting for #{what}")
  end

  defp damage(client, guid, pct), do: client |> select(guid) |> chat("!script damage #{pct}")

  defp event_objective(zone, id) do
    case Instance.scripts(zone, :public_events)[595] do
      %{objective_states: states} -> Enum.find_value(states, &(&1.id == id && &1.status))
      _ -> nil
    end
  end

  test "six headless clients form a raid, enter the Initialization Core Y-83, open the way and kill the Prime Evolutionary Operants; the lockout saves", ctx do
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
    assert until(fn -> match?(%{595 => %{status: :active}}, Instance.scripts(zone, :public_events)) end, "event 595")

    walk = fn {x, y, z} ->
      for {id, k} <- Enum.with_index(ids), do: Instance.player_moved(zone, BezgelorCore.EntityId.player(id), {x + k * 2.0, y, z}, {0.0, 0.0, 0.0})
      Process.sleep(500)
    end

    # -- the way in: four Freebots, six Control Panels, the Quarantine Door
    walk.({1262.0, -763.0, 1292.0})
    freebots = wait_alive(zone, [@freebot], {1268.5, -763.0, 1290.0}, 30.0) |> Enum.take(2) |> Enum.map(& &1.entity.guid)
    walk.({1262.0, -752.0, 1226.0})
    freebots = freebots ++ (wait_alive(zone, [@freebot], {1268.5, -752.0, 1225.0}, 30.0) |> Enum.take(2) |> Enum.map(& &1.entity.guid))
    assert length(Enum.uniq(freebots)) == 4

    leader = Enum.reduce(freebots, leader, fn guid, c -> damage(c, guid, 100) end)
    until(fn -> event_objective(zone, 4633) == :succeeded end, "objective 4633 (four Freebots)")

    panels = wait_alive(zone, [@panel], {1268.5, -756.0, 1190.0}, 120.0)
    assert length(panels) == 6
    player = %{guid: BezgelorCore.EntityId.player(hd(ids)), name: "Raid"}

    for c <- panels, do: trigger(zone, nil, Raid, :on_activate, [player, %{creature_id: @panel, guid: c.entity.guid}, :interact])
    until(fn -> event_objective(zone, 2681) == :succeeded end, "objective 2681 (six panels)")
    trigger(zone, nil, Raid, :on_activate, [player, %{creature_id: @door}, :interact])
    until(fn -> event_objective(zone, 2682) == :succeeded end, "objective 2682 (the door)")

    # -- the Operants: the raid walks in; the pull; the north one (compromised) at 60 % transmits
    walk.({1268.2, -800.5, 880.0})
    ops = wait_alive(zone, [@operant], {1268.0, -800.5, 876.0}, 100.0)
    assert length(ops) == 3
    [north] = Enum.filter(ops, &(Controller.side_of(&1.entity.position) == :north))
    north = north.entity.guid
    controller = hd(wait_alive(zone, [50_979], {1268.0, -800.5, 876.0}, 10.0)).entity.guid

    leader = Enum.reduce(ops, leader, fn o, c -> damage(c, o.entity.guid, 5) end)
    until(fn -> state_of(zone, north, Operants).phase != nil end, "the Operants engaged")
    until(fn -> state_of(zone, controller, Controller).fight != nil end, "the controller's fight")
    assert state_of(zone, controller, Controller).fight.compromised == north

    # (the pull took 5 % of the north one's health: 54 % more brings it to 41 ... the compromised one takes a quarter more, so 30 % of it is enough)
    leader = damage(leader, north, 30)
    until(fn -> state_of(zone, controller, Controller).fight.maze != nil end, "Transmission 1")
    assert state_of(zone, north, Operants).maze != nil

    # the raid was pulled in (2.5 m from the Operant); the clients run out of the maze (here at once: the simulator's bots run for it)
    {nx, ny, nz} = state_of(zone, controller, Controller).fight.maze.centre
    walk.({nx + 46.0, ny, nz})

    # the maze runs its twelve seconds live; the raid is pulled in, Expulsion, the compromise moves on
    until(fn -> (f = state_of(zone, controller, Controller).fight) == nil or f.maze == nil end, "the maze to end", 250)
    f = state_of(zone, controller, Controller).fight
    assert f != nil, "the fight was reset"
    assert f.transmissions == 1 and f.compromised != north

    # -- the kill: objective 2683, Immortal (nobody died) and the lockout
    leader = Enum.reduce(ops, leader, fn o, c -> damage(c, o.entity.guid, 100) end)
    until(fn -> event_objective(zone, 2683) == :succeeded end, "objective 2683")
    until(fn -> event_objective(zone, 2684) == :succeeded end, "Immortal: the Operants")
    until(fn -> match?(%{595 => %{status: :success}}, Instance.scripts(zone, :public_events)) end, "the event to complete")

    # The weekly raid lockout: the kill saved for every member (veteran: the raid's difficulty).
    for id <- ids do
      until(fn -> match?(%{encounters: [_ | _]}, BezgelorDb.Instances.lockout(id, @world, 1)) end, "lockout of #{id}")
    end

    lockout = BezgelorDb.Instances.lockout(hd(ids), @world, 1)
    assert "prime_evolutionary_operants" in lockout.encounters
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
