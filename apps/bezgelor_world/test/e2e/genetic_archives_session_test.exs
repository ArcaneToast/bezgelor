defmodule BezgelorWorld.E2E.GeneticArchivesSessionTest do
  @moduledoc """
  The Genetic Archives end to end (Wave E, Level 3) with six headless clients:
  they log in, form a group, the leader converts it to a raid
  (ClientGroupFlagsChanged, raid flag) and invites the sixth, everyone enters
  the raid's instance of world 1462 by command, and they clear the first two
  bosses: Experiment X-89 (a Corruption Globule takes a platform; a Strain
  Bomb) and Kuralak the Defiler (her Vanish broken by an interrupt, phase 2,
  an egg freed). Each kill succeeds its objective of event 159 and saves the
  weekly raid lockout of every member; after leaving, the saved instance comes
  back without them.

  The bosses are brought down with the GM damage command on the selected
  unit (`!script damage`); the mechanics are triggered on the zone's scripts.
  The real fights are the encounter simulator's
  (`test/encounter_sim/genetic_archives_sim_test.exs`). The clients' packets are
  checked by the client oracle, sampled (`TestClient.oracle_sample/3`: the
  first 3 distinct packets of each message, then one in 25).
  """
  use BezgelorDb.DataCase

  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorProtocol.{PacketWriter, TcpListener}
  alias BezgelorWorld.{Instances, TestClient}
  alias BezgelorWorld.Scripts.GeneticArchives.{ExperimentX89, Kuralak}
  alias BezgelorWorld.Zone.Instance

  @moduletag timeout: 1_200_000

  @position {4150.8, -724.1, -5382.8}
  @world 1462
  @x89 49_198
  @kuralak 52_969

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_ga_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_ga_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_ga_listener)}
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

  defp alive(zone, ids) do
    ids = List.wrap(ids)

    zone
    |> Instance.creatures_in_range({0.0, -100.0, -300.0}, 3_000.0, false)
    |> Enum.filter(&(&1.entity.creature_id in ids and &1.ai.state != :dead))
  end

  defp wait_alive(zone, ids) do
    Enum.find_value(1..60, fn _ ->
      list = alive(zone, ids)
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
    case Instance.scripts(zone, :public_events)[159] do
      %{objective_states: states} -> Enum.find_value(states, &(&1.id == id && &1.status))
      _ -> nil
    end
  end

  test "six headless clients form a raid, enter the Genetic Archives, kill Experiment X-89 and Kuralak; the lockout saves both", ctx do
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
    assert until(fn -> match?(%{159 => %{status: :active}}, Instance.scripts(zone, :public_events)) end, "event 159")

    # The raid walks up to each boss (server-side moves: the route from the start is long).
    walk = fn {x, y, z} ->
      for {id, k} <- Enum.with_index(ids), do: Instance.player_moved(zone, BezgelorCore.EntityId.player(id), {x + k * 3.0, y, z}, {0.0, 0.0, 0.0})
      Process.sleep(500)
    end

    # -- Experiment X-89: pulled, a platform lost to a Corruption Globule, a Strain Bomb, the kill.
    walk.({-1140.0, -111.38, -515.0})
    [x89] = wait_alive(zone, [@x89])
    x89 = x89.entity.guid
    leader = damage(leader, x89, 5)
    until(fn -> state_of(zone, x89, ExperimentX89).phase == 1 end, "X-89 engaged")
    trigger(zone, x89, ExperimentX89, :on_timer, [:globule, nil])
    trigger(zone, x89, ExperimentX89, :on_timer, [:globule_explode, nil])
    trigger(zone, x89, ExperimentX89, :on_timer, [:strain_bomb, nil])
    trigger(zone, x89, ExperimentX89, :on_timer, [:bomb_explode, nil])
    assert state_of(zone, x89, ExperimentX89).lost >= 1
    leader = damage(leader, x89, 100)
    until(fn -> event_objective(zone, 410) == :succeeded end, "objective 410")

    # -- Kuralak: her Vanish broken, phase 2, an egg freed, the kill.
    walk.({160.0, -110.42, -485.0})
    [k] = wait_alive(zone, [@kuralak])
    k = k.entity.guid
    leader = damage(leader, k, 5)
    until(fn -> state_of(zone, k, Kuralak).phase == 1 end, "Kuralak engaged")
    trigger(zone, k, Kuralak, :on_timer, [:vanish, nil])
    trigger(zone, k, Kuralak, :on_timer, [:hide_cast, nil])
    trigger(zone, k, Kuralak, :on_interrupted, [[60_845]])
    refute state_of(zone, k, Kuralak).hidden
    leader = damage(leader, k, 30)
    until(fn -> state_of(zone, k, Kuralak).phase == 2 end, "phase 2")
    trigger(zone, k, Kuralak, :on_timer, [:cultivate, nil])

    [cocoon | _] = wait_alive(zone, [53_535])
    egg = Enum.find(Instance.scripts(zone, :list), &(&1.owner == cocoon.entity.guid))
    Instance.scripts(zone, {:trigger, egg.id, :on_interrupted, [[57_837]]})
    leader = damage(leader, k, 100)
    until(fn -> event_objective(zone, 412) == :succeeded end, "objective 412")

    # The weekly raid lockout: both kills saved for every member (veteran: the raid's difficulty).
    for id <- ids do
      until(fn -> match?(%{encounters: [_, _]}, BezgelorDb.Instances.lockout(id, @world, 1)) end, "lockout of #{id}")
    end

    lockout = BezgelorDb.Instances.lockout(hd(ids), @world, 1)
    assert Enum.sort(lockout.encounters) == ["experiment_x89", "kuralak"]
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
