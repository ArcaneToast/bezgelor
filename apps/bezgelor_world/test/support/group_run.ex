defmodule BezgelorWorld.GroupRun do
  @moduledoc """
  The pieces the five-character instance runs share (Ruins of Kel Voreth, War of
  the Wilds, Evil from the Ether): five characters of mixed classes (Warrior,
  Medic, Esper, Stalker, Spellslinger), their logins over the wire, the group,
  the way in by command or by the group finder (party queue, role check, ready
  check, MatchJoined, ChangeWorld, MatchEntered), and the checks at the end
  (event end, experience, medals, MatchFinished, no lockout).

  Every function takes and returns `TestClient`s; the tests keep to the
  pattern of `stormtalons_lair_session_test.exs` and `infestation_session_test.exs`.
  """
  import ExUnit.Assertions

  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorProtocol.PacketWriter
  alias BezgelorWorld.{Instances, TestClient}
  alias BezgelorWorld.Zone.Instance

  @northern_wilds {4150.8, -724.1, -5382.8}
  # Warrior (tank), Medic (healer), Esper, Stalker, Spellslinger (damage).
  @classes [1, 4, 3, 5, 7]

  def classes, do: @classes

  @doc """
  A character on an account, in the open world (Northern Wilds); `faction_id` 167 is Exile, 166 Dominion.
  `at: {world_id, world_zone_id, {x, y, z}}` starts it somewhere else (that exact position).
  """
  def player(prefix, n, class, level, faction_id \\ 167, opts \\ []) do
    {x, y, z} = @northern_wilds
    {world_id, zone_id, {x, y, z}} = Keyword.get(opts, :at, {426, 647, {x + n * 2.0, y, z}})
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
        # (race 1 is Human for the Exile and Cassian for the Dominion)
        race: 1,
        class: class,
        level: level,
        faction_id: faction_id,
        world_id: world_id,
        world_zone_id: zone_id,
        location_x: x,
        location_y: y,
        location_z: z
      })

    %{account: account, email: email, session_key: session_key, character: character}
  end

  @doc "The five of a run."
  def players(prefix, level, faction_id \\ 167),
    do:
      for(
        {class, n} <- Enum.with_index(@classes, 1),
        do: player(prefix, n, class, level, faction_id)
      )

  def enter(port, p) do
    client =
      port
      |> TestClient.connect()
      |> TestClient.oracle_sample(3, 25)
      |> TestClient.skip_oracle([:server_item_add])
      |> TestClient.hello_realm(p.account.id, p.session_key, p.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select =
      PacketWriter.new() |> PacketWriter.write_uint64(p.character.id) |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 60_000)
    loaded(client)
  end

  def loaded(client), do: client |> loaded_keeping() |> TestClient.clear()

  # (the finder's messages that came on the way are looked for later: the inbox is kept)
  def loaded_keeping(client) do
    client = TestClient.send_packet(client, :client_entered_world, <<0::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 120_000)
    {client, _} = TestClient.collect(client, 300)
    client
  end

  def chat(client, text) do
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

  def change_world(client) do
    {client, <<low, high, _::binary>>} = TestClient.expect(client, :server_change_world, 60_000)
    {client, Bitwise.band(low + high * 256, 0x7FFF)}
  end

  def invite(leader, member, member_name) do
    invite =
      PacketWriter.new()
      |> PacketWriter.write_wide_string(member_name)
      |> PacketWriter.write_wide_string("")
      |> PacketWriter.to_binary()

    leader = TestClient.send_packet(leader, :client_group_invite, invite)

    {member, <<group::little-64, _::bits>>} =
      TestClient.expect(member, :server_group_invite_received)

    response =
      PacketWriter.new()
      |> PacketWriter.write_uint64(group)
      |> PacketWriter.write_bits(1, 1)
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.to_binary()

    member = TestClient.send_packet(member, :client_group_invite_response, response)
    {member, _} = TestClient.expect(member, :server_group_join)
    {leader, _} = TestClient.expect(leader, :server_group_member_add)
    BezgelorWorld.Group.Manager.sync()
    {leader, member}
  end

  @doc "Log the five in and group them up: `{leader, members}`."
  def logged_in_group(port, [p1 | others]) do
    leader = enter(port, p1)
    members = for p <- others, do: enter(port, p)

    {leader, members} =
      Enum.zip(members, others)
      |> Enum.reduce({leader, []}, fn {m, p}, {leader, acc} ->
        {leader, m} = invite(leader, m, p.character.name)
        {leader, acc ++ [m]}
      end)

    {leader, members}
  end

  def select(client, guid),
    do: TestClient.send_packet(client, :client_entity_select, <<guid::little-32>>)

  def move(client, {x, y, z}) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint32(1000)
      |> PacketWriter.write_uint32(1)
      |> PacketWriter.write_bits(2, 5)
      |> PacketWriter.write_vector3({x, y, z})
      |> PacketWriter.write_bits(0, 1)
      |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_entity_command, payload)
    Process.sleep(100)
    client
  end

  @doc "Select a unit and take a share of its health with the GM damage command."
  def damage(client, guid, pct), do: client |> select(guid) |> chat("!script damage #{pct}")

  def until(fun, what, tries \\ 100) do
    Enum.find_value(1..tries, fn _ -> fun.() || (Process.sleep(100) && nil) end) ||
      flunk("timed out waiting for #{what}")
  end

  # -- the ways in ------------------------------------------------------------------------------------------------------------------

  @doc "Everyone enters the group's instance of `world` by `!instance enter`: `[client]`."
  def enter_by_command(clients, world) do
    for c <- clients do
      c = chat(c, "!instance enter #{world}")
      {c, ^world} = change_world(c)
      {c, _} = TestClient.expect(c, :server_instance_settings)
      loaded(c)
    end
  end

  @doc """
  The five queue as a party for `map_id` of match type `type` (1 dungeon, 2 adventure, 8 expedition), pass the role check
  and the ready check, and come in: `[client]` with MatchEntered received (and kept in the inbox: MatchFinished is
  looked for later). `roles` is each member's chosen role.
  """
  def enter_by_finder([leader | members], players, type, map_id, world) do
    roles = for p <- players, do: role_of(p.character.class)
    assert Enum.sort(roles) == [1, 2, 4, 4, 4]

    leader =
      TestClient.send_packet(
        leader,
        :client_matching_queue_party,
        queue_payload(type, map_id, 0, 7)
      )

    {leader, <<roles_required>>} = TestClient.expect(leader, :server_matching_role_check_started)
    assert Bitwise.band(roles_required, 1) == 1

    members =
      for m <- members, do: elem(TestClient.expect(m, :server_matching_role_check_started), 0)

    all =
      for {c, r} <- Enum.zip([leader | members], roles),
          do:
            TestClient.send_packet(
              c,
              :client_matching_role_check_response,
              role_response(type, r)
            )

    all = for c <- all, do: elem(TestClient.expect(c, :server_matching_queue_join, 15_000), 0)
    all = for c <- all, do: elem(TestClient.expect(c, :server_matching_match_ready, 15_000), 0)

    all =
      for c <- all, do: TestClient.send_packet(c, :client_matching_match_ready_response, bit(1))

    {first, <<joined::little-16>>} =
      TestClient.expect(hd(all), :server_matching_match_joined, 15_000)

    assert Bitwise.band(joined, 0x3FFF) == map_id
    all = [first | tl(all)]

    all =
      for c <- all do
        {c, ^world} = change_world(c)
        {c, _} = TestClient.expect(c, :server_instance_settings)
        loaded_keeping(c)
      end

    for c <- all do
      {c, _} = TestClient.expect(c, :server_matching_match_entered, 15_000)
      c
    end
  end

  @doc "A single character's queue for `map_id`: the finder's result code (Matching.Result)."
  def queue_result(client, type, map_id) do
    client =
      TestClient.send_packet(client, :client_matching_queue, queue_payload(type, map_id, 0, 4))

    {client, <<result::little-16>>} =
      TestClient.expect(client, :server_matching_queue_result_announce, 15_000)

    {client, Bitwise.band(result, 0x3F)}
  end

  # Tank: the Warrior; healer: the Medic; damage: the rest.
  def role_of(1), do: 1
  def role_of(4), do: 2
  def role_of(_), do: 4

  def queue_payload(type, map_id, flags, roles) do
    PacketWriter.new()
    |> PacketWriter.write_bits(type, 5)
    |> PacketWriter.write_bits(1, 32)
    |> PacketWriter.write_bits(map_id, 32)
    |> PacketWriter.write_bits(0, 14)
    |> PacketWriter.write_bits(flags, 32)
    |> PacketWriter.write_bits(roles, 32)
    |> PacketWriter.write_bits(0, 32)
    |> PacketWriter.to_binary()
  end

  def role_response(type, roles) do
    PacketWriter.new()
    |> PacketWriter.write_bits(type, 5)
    |> PacketWriter.write_bits(roles, 32)
    |> PacketWriter.write_bits(1, 1)
    |> PacketWriter.to_binary()
  end

  def bit(value),
    do: PacketWriter.new() |> PacketWriter.write_bits(value, 1) |> PacketWriter.to_binary()

  # -- the instance and the end -----------------------------------------------------------------------------------------------------

  @doc "The group's instance of `world`: its zone key, health raised so the group survives the swings of fights driven by GM damage."
  def instance_zone(world, players, event_id) do
    _ = Instances.Manager.call(:list)
    ids = Enum.map(players, & &1.character.id)

    keys =
      for id <- ids,
          do: Enum.find_value(Instances.list(), &(Map.has_key?(&1.occupants, id) && &1.key))

    assert [{^world, instance_id}] = Enum.uniq(keys)
    zone = {world, instance_id}

    for id <- ids,
        do:
          :ok =
            Instance.update_entity(
              zone,
              BezgelorCore.EntityId.player(id),
              &%{&1 | health: 50_000_000, max_health: 50_000_000}
            )

    assert until(
             fn ->
               match?(%{^event_id => %{status: :active}}, Instance.scripts(zone, :public_events))
             end,
             "event #{event_id}"
           )

    zone
  end

  def public_event(zone, id), do: Instance.scripts(zone, :public_events)[id]

  def objective_status(zone, event_id, objective) do
    case public_event(zone, event_id) do
      %{objective_states: states} -> Enum.find_value(states, &(&1.id == objective && &1.status))
      _ -> nil
    end
  end

  def alive(zone, ids) do
    ids = List.wrap(ids)

    zone
    |> Instance.creatures_in_range({0.0, 0.0, 0.0}, 100_000.0, false)
    |> Enum.filter(&(&1.entity.creature_id in ids and &1.ai.state != :dead))
  end

  def wait_alive(zone, ids, n \\ 1) do
    Enum.find_value(1..100, fn _ ->
      list = alive(zone, ids)
      if length(list) >= n, do: list, else: Process.sleep(100) && nil
    end) || flunk("no live #{inspect(ids)}")
  end

  @doc """
  The event has ended in success: every member is told (ServerPublicEventEnd) and paid (ServerExperienceGained),
  a medal is on record for each of the five, no lockout is saved. With `finder: true` each is told MatchFinished.
  """
  def assert_paid(zone, event_id, clients, players, opts \\ []) do
    assert until(
             fn -> match?(%{status: :success}, public_event(zone, event_id)) end,
             "event #{event_id} succeeded",
             300
           )

    clients =
      for c <- clients do
        {c, _} = TestClient.expect(c, :server_public_event_end, 30_000)
        {c, _} = TestClient.expect(c, :server_experience_gained, 30_000)
        c
      end

    %{medals: medals} = public_event(zone, event_id)
    assert map_size(medals) == 5, "a medal for each of the five: #{inspect(medals)}"
    assert Enum.all?(Map.values(medals), &(&1 >= 1))

    for p <- players,
        do: assert(BezgelorDb.Instances.lockouts(p.character.id) == [], "no lockout is saved")

    if Keyword.get(opts, :finder, false) do
      for c <- clients, do: elem(TestClient.expect(c, :server_matching_match_finished, 15_000), 0)
    else
      clients
    end
  end

  def leave_by_finder([leader | members]) do
    leader = TestClient.send_packet(leader, :client_matching_match_leave, <<>>)
    {leader, _} = TestClient.expect(leader, :server_matching_match_left, 15_000)
    {leader, 426} = change_world(leader)
    [loaded(leader) | members]
  end

  def leave_by_command(clients) do
    for m <- clients do
      m = chat(m, "!instance leave")
      {m, 426} = change_world(m)
      loaded(m)
    end
  end
end
