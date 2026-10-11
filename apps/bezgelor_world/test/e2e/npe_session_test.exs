defmodule BezgelorWorld.E2E.NpeSessionTest do
  @moduledoc """
  A new character plays the New Player Experience over the wire
  (`BezgelorWorld.TestClient`, every packet checked by the real client's
  parser): created Novice with ClientCharacterCreate, it wakes in the cryo
  bay of its own tutorial instance (world 3460) to the awakening cinematic,
  the server starts and completes the quests nobody gives, the projectors
  move it from sub-zone to sub-zone (ServerChangeWorld, entered again), it
  fights, explores the skyplot, activates circuits, jumps through the
  manifestations, destroys the construct, wakes in the docking bay, answers
  the Departures Terminal's yes/no (ClientSpellClientSideInteraction) and
  lands in Northern Wilds, where Scout Frostfield takes Bon Voyage and offers
  "Welcome to Northern Wilds".

  Kills go through the zone (`Instance.damage_creature`): combat over the
  wire is the combat tests' subject.
  """
  use ExUnit.Case, async: false

  alias BezgelorDb.{Accounts, Characters, Realms, Repo}
  alias BezgelorProtocol.{PacketReader, PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient
  alias BezgelorWorld.Zone.Instance

  @moduletag :database
  @moduletag timeout: 600_000

  # CharacterCreation 467: Exile Human Warrior, Novice (PreTutorial).
  @novice_exile_warrior 467

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_npe_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_npe_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_npe_listener)}
  end

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})

    email = "npe#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "E2E", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    Application.put_env(:bezgelor_realm, :realm_id, realm.id)
    {:ok, account: account, email: email, session_key: session_key}
  end

  # -- packets -------------------------------------------------------------------------

  defp create_character(client, name) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint32_bits(@novice_exile_warrior)
      |> PacketWriter.write_wide_string(name)
      |> PacketWriter.write_bits(0, 3)
      |> PacketWriter.write_uint32_bits(0)
      |> PacketWriter.write_uint32_bits(0)
      |> PacketWriter.flush_bits()
      |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_character_create, payload)
    {client, reply} = TestClient.expect(client, :server_character_create)
    {:ok, id, r} = PacketReader.read_uint64(PacketReader.new(reply))
    {:ok, world, r} = PacketReader.read_uint32(r)
    {:ok, 3, _} = PacketReader.read_bits(r, 6)
    {client, id, world}
  end

  defp move(client, {x, y, z}) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_uint32(1000)
      |> PacketWriter.write_uint32(1)
      |> PacketWriter.write_bits(2, 5)
      |> PacketWriter.write_vector3({x, y, z})
      |> PacketWriter.write_bits(0, 1)
      |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_entity_command, payload)
    Process.sleep(60)
    client
  end

  defp activate(client, unit), do: TestClient.send_packet(client, :client_activate_unit_cast, <<1::little-32, unit::little-32>>)

  defp talk(client, unit) do
    payload = PacketWriter.new() |> PacketWriter.write_uint32(unit) |> PacketWriter.write_bits(37, 7) |> PacketWriter.to_binary()
    TestClient.send_packet(client, :client_entity_interact, payload)
  end

  defp accept(client, quest_id) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_bits(300, 9)
      |> PacketWriter.write_uint32(0)
      |> PacketWriter.write_bits(quest_id, 15)
      |> PacketWriter.to_binary()

    TestClient.send_packet(client, :client_quest_accept, payload)
  end

  defp complete(client, quest_id) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_bits(quest_id, 15)
      |> PacketWriter.write_bits(0, 15)
      |> PacketWriter.write_bits(0, 1)
      |> PacketWriter.to_binary()

    TestClient.send_packet(client, :client_quest_complete, payload)
  end

  defp csi_answer(client, cast_id, response) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_bits(cast_id, 32)
      |> PacketWriter.write_bits(response, 3)
      |> PacketWriter.write_bits(20_651, 32)
      |> PacketWriter.flush_bits()
      |> PacketWriter.to_binary()

    TestClient.send_packet(client, :client_spell_client_side_interaction, payload)
  end

  # ServerQuestStateChange: QuestId 15 bits, State u32.
  defp quest_state(data) do
    {:ok, quest, r} = PacketReader.read_bits(PacketReader.new(data), 15)
    {:ok, state, _} = PacketReader.read_uint32(r)
    {quest, state}
  end

  # Wait for quest `quest_id` to reach `state` (other state changes on the way are skipped).
  defp await_quest(client, quest_id, state, timeout \\ 30_000) do
    deadline = System.monotonic_time(:millisecond) + timeout

    Stream.repeatedly(fn -> nil end)
    |> Enum.reduce_while(client, fn _, client ->
      left = deadline - System.monotonic_time(:millisecond)
      if left <= 0, do: flunk("quest #{quest_id} never reached state #{state}")
      {client, data} = TestClient.expect(client, :server_quest_state_change, left)

      if quest_state(data) == {quest_id, state}, do: {:halt, client}, else: {:cont, client}
    end)
  end

  # A projector or terminal moved the player: the client loads and enters again.
  defp follow_teleport(client, zone_id) do
    {client, _} = TestClient.expect(client, :server_change_world, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<zone_id::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 120_000)
    client
  end

  defp safe_entity(zone, guid) do
    Instance.get_entity(zone, guid)
  catch
    :exit, _ -> :error
  end

  defp eventually(fun, n \\ 100) do
    cond do
      fun.() -> true
      n == 0 -> false
      true -> Process.sleep(50) && eventually(fun, n - 1)
    end
  end

  defp zone_key(character_id) do
    Enum.find_value(BezgelorWorld.Instances.list(), fn
      %{world_id: 3460, owner: {:solo, ^character_id}, key: key} -> key
      _ -> nil
    end)
  end

  defp unit(zone, creature_id, near, range \\ 30.0) do
    case Instance.creatures_in_range(zone, near, range, true) |> Enum.filter(&(&1.entity.creature_id == creature_id)) do
      [c | _] -> c
      [] -> flunk("no creature #{creature_id} near #{inspect(near)}")
    end
  end

  defp kill_near(client, zone, guid, creature_id, near, n) do
    Instance.creatures_in_range(zone, near, 200.0, true)
    |> Enum.filter(&(&1.entity.creature_id == creature_id))
    |> Enum.take(n)
    |> Enum.reduce(client, fn c, client ->
      client = move(client, c.entity.position)
      Instance.damage_creature(zone, c.entity.guid, guid, 10_000_000)
      client
    end)
  end

  # -- the run -------------------------------------------------------------------------

  test "Novice: created, the whole New Player Experience, landed in Northern Wilds", ctx do
    client =
      ctx.port
      |> TestClient.connect()
      |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)
      # Creature creates and their movement are other tests' subject (and many here).
      |> TestClient.skip_oracle([:server_entity_create, :server_entity_command])

    {client, character_id, 3460} = create_character(client, "Novicea")
    character = Characters.get_character(ctx.account.id, character_id)
    assert character.level == 1

    select = PacketWriter.new() |> PacketWriter.write_uint64(character_id) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<6009::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 120_000)

    # Its own tutorial instance; the awakening cinematic; the first quest from the server.
    zone = zone_key(character_id)
    assert zone, "no tutorial instance"
    guid = BezgelorCore.EntityId.player(character_id)
    {client, notify} = TestClient.expect(client, :server_cinematic_notify, 30_000)
    assert <<_::16, _::16, 50_000::little-32, _::binary>> = notify
    client = await_quest(client, 10_513, 1)
    {client, _} = TestClient.expect(client, :server_tutorial)
    client = TestClient.send_packet(client, :client_cinematic_state, <<3, 0>>)

    # Navigating Nexus: the three circles; the server completes it and starts part two.
    client = Enum.reduce([{32.6, -854.6, -544.8}, {54.1, -854.6, -540.2}, {48.8, -851.7, -519.4}], client, &move(&2, &1))
    client = await_quest(client, 10_513, 3)
    client = await_quest(client, 10_527, 1)

    client = move(client, {57.4, -847.1, -504.7})
    client = activate(client, unit(zone, 73_419, {55.9, -848.9, -501.2}).entity.guid)
    client = move(client, {48.0, -830.3, 156.5})
    client = activate(client, unit(zone, 73_735, {48.0, -830.3, 156.5}).entity.guid)
    client = await_quest(client, 10_527, 3)

    # The combat simulation.
    client = follow_teleport(client, 5967)
    client = await_quest(client, 10_529, 1)
    dorian = {-167.5, -847.9, 625.6}
    client = move(client, dorian)
    client = talk(client, unit(zone, 73_491, dorian).entity.guid)
    client = await_quest(client, 10_518, 1)
    client = kill_near(client, zone, guid, 73_464, {-131.1, -875.2, 333.3}, 5)

    client =
      Enum.reduce([{73_463, {-70.4, -868.6, 383.6}}, {73_667, {-87.9, -868.7, 414.0}}, {73_668, {-119.4, -868.8, 425.0}}], client, fn {id, at}, client ->
        client = move(client, at)
        activate(client, unit(zone, id, at, 10.0).entity.guid)
      end)

    client = kill_near(client, zone, guid, 73_494, {-110.0, -864.7, 485.0}, 2)
    client = kill_near(client, zone, guid, 73_492, {-130.0, -860.0, 560.0}, 3)
    client = await_quest(client, 10_518, 3)

    # A Claim to Stake: to the skyplot.
    client = move(client, dorian)
    client = accept(client, 10_525)
    client = await_quest(client, 10_525, 1)
    client = activate(client, unit(zone, 73_741, {-176.4, -848.0, 626.1}).entity.guid)
    client = follow_teleport(client, 5969)

    client =
      Enum.reduce([{73_422, 2}, {73_662, 2}, {73_663, 1}, {73_664, 1}], client, fn {id, n}, client ->
        Instance.creatures_in_range(zone, {1290.0, -494.0, 200.0}, 300.0, true)
        |> Enum.filter(&(&1.entity.creature_id == id))
        |> Enum.take(n)
        |> Enum.reduce(client, fn c, client -> client |> move(c.entity.position) |> talk(c.entity.guid) end)
      end)

    client = move(client, {1357.6, -493.6, 166.5})
    client = await_quest(client, 10_525, 2)
    client = complete(client, 10_525)
    client = await_quest(client, 10_525, 3)

    # Lots in Store!: to the Solitude of Secrets.
    client = accept(client, 10_540)
    client = await_quest(client, 10_540, 1)
    client = move(client, {1373.3, -494.3, 149.9})
    client = activate(client, unit(zone, 73_743, {1373.3, -494.3, 149.9}).entity.guid)
    client = follow_teleport(client, 5968)
    client = await_quest(client, 10_540, 2)
    client = move(client, {611.1, -399.6, 283.2})
    client = complete(client, 10_540)
    client = await_quest(client, 10_540, 3)

    # Servicing Circuitry.
    client = accept(client, 10_519)
    client = await_quest(client, 10_519, 1)

    client =
      Enum.reduce([{73_498, {577.8, -426.0, 234.0}}, {74_745, {539.5, -426.0, 262.7}}, {74_746, {513.2, -426.0, 257.4}}], client, fn {id, at}, client ->
        client = move(client, at)
        activate(client, unit(zone, id, at, 10.0).entity.guid)
      end)

    client = await_quest(client, 10_519, 2)
    client = move(client, {611.1, -399.6, 283.2})
    client = complete(client, 10_519)
    client = await_quest(client, 10_519, 3)

    # Deconstruct the Construct: the manifestations, the platform, the construct, the Cryo Projector.
    client = accept(client, 10_520)
    client = await_quest(client, 10_520, 1)

    client =
      Enum.reduce([{464.8, -410.6, 280.4}, {482.7, -421.0, 296.0}, {508.6, -429.2, 293.9}], client, fn at, client ->
        client = move(client, at)
        Process.sleep(500)
        client
      end)

    client = move(client, {508.6, -424.2, 294.1})
    client = move(client, {473.0, -393.2, 255.8})
    Process.sleep(500)
    client = kill_near(client, zone, guid, 73_499, {429.3, -388.9, 253.8}, 1)
    client = move(client, {389.0, -383.6, 251.6})
    client = activate(client, unit(zone, 73_745, {389.0, -383.7, 251.6}).entity.guid)
    client = follow_teleport(client, 5998)
    client = await_quest(client, 10_520, 2)
    client = move(client, {-4316.0, -446.8, -4100.3})
    client = complete(client, 10_520)
    client = await_quest(client, 10_520, 3)
    # (Experience: 655 + 1055 = level 3. Tests keep quests and experience in the
    # in-memory store while a teleport reloads the character from the database,
    # so the total isn't checked here; the database store keeps it.)

    # Bon Voyage: the briefing, then the Northern Wilds terminal (yes/no) and the drop to Nexus.
    client = accept(client, 10_528)
    client = await_quest(client, 10_528, 1)
    client = move(client, {-4300.0, -446.8, -4106.2})
    client = talk(client, unit(zone, 73_604, {-4300.0, -446.8, -4106.2}).entity.guid)
    client = move(client, {-4152.1, -449.6, -4187.1})
    client = activate(client, unit(zone, 73_606, {-4152.1, -449.6, -4187.1}).entity.guid)
    {client, start} = TestClient.expect(client, :server_spell_start)
    {:ok, cast_id, _} = PacketReader.read_uint32(PacketReader.new(start))
    client = client |> TestClient.clear() |> csi_answer(cast_id, 2)
    client = follow_teleport(client, 0)

    # Northern Wilds: Scout Frostfield takes Bon Voyage.
    assert eventually(fn -> match?({:ok, _}, safe_entity({426, 1}, guid)) end)
    {:ok, entity} = safe_entity({426, 1}, guid)
    assert_in_delta elem(entity.position, 0), 4110.7, 2.0
    client = move(client, {4098.2, -666.0, -5165.1})
    client = complete(client, 10_528)
    client = await_quest(client, 10_528, 3)
    TestClient.close(client)
  end
end
