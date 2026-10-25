defmodule BezgelorWorld.E2E.OwnerRetestSessionTest do
  @moduledoc """
  The Setup sections of docs/testing/owner-retest.md, typed as the client types them (`/c ...` is a
  ClientCheat) by a headless client through the real world listener. Each test runs the commands of
  one script in order and checks the reply lines the script promises; the steps that need the real
  client's window (clicking, dragging) are the packets the client sends for them.

    * the bag swap (script c): a small and a large bag, `item fill` and the three outcomes;
    * the full-bags refusal of an accept (script a): "A Freebot Puzzle" (3915);
    * the prerequisite refusal of an accept (script b): "Mining Opportunity" (5284);
    * the item supplied on accept (script f): "Up, Up, and Away" (3769), railgun 6938;
    * the setups of the Support Training: Tanking teleporters (script d), both factions.
  """
  use BezgelorDb.DataCase

  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorDb.Inventory, as: Stored
  alias BezgelorDb.Quests
  alias BezgelorProtocol.{PacketReader, PacketWriter, TcpListener}
  alias BezgelorWorld.DayOne.Wire
  alias BezgelorWorld.TestClient
  alias BezgelorWorld.Zone.Instance

  @moduletag timeout: 400_000

  @unchecked [:server_entity_create, :server_entity_command, :server_item_add]

  # Gallow, Algoroc (world 51): a quiet start for characters that teleport to a giver.
  @gallow {4203.1, -1044.3, -4006.7}

  @small_bag 12_046
  @large_bag 29_207
  @filler 81_889

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_owner_retest_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_owner_retest_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_owner_retest_listener)}
  end

  setup do
    previous = Application.get_env(:bezgelor_world, :gm_commands_for_all)
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)

    previous_store = Application.fetch_env(:bezgelor_world, :quest_store)
    Application.put_env(:bezgelor_world, :quest_store, BezgelorWorld.Quest.DbStore)

    on_exit(fn ->
      if previous == nil,
        do: Application.delete_env(:bezgelor_world, :gm_commands_for_all),
        else: Application.put_env(:bezgelor_world, :gm_commands_for_all, previous)

      case previous_store do
        {:ok, v} -> Application.put_env(:bezgelor_world, :quest_store, v)
        :error -> Application.delete_env(:bezgelor_world, :quest_store)
      end
    end)

    :ok
  end

  # -- a headless client -------------------------------------------------------------------

  defp player(opts) do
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

    {x, y, z} = Keyword.get(opts, :position, @gallow)

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Retest" <> suffix,
        sex: 0,
        race: Keyword.get(opts, :race, 1),
        class: Keyword.get(opts, :class, 1),
        level: Keyword.get(opts, :level, 3),
        faction_id: Keyword.get(opts, :faction_id, 167),
        world_id: Keyword.get(opts, :world_id, 51),
        world_zone_id: Keyword.get(opts, :world_zone_id, 23),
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
      |> TestClient.skip_oracle(@unchecked)
      |> TestClient.hello_realm(p.account.id, p.session_key, p.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select =
      PacketWriter.new() |> PacketWriter.write_uint64(p.character.id) |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    loaded(client)
  end

  defp loaded(client) do
    client = TestClient.send_packet(client, :client_entered_world, <<0::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 60_000)
    {client, _} = TestClient.collect(client, 500)
    TestClient.clear(client)
  end

  # The system lines in `packets`, as text (ServerChat layout).
  defp chat_lines(packets) do
    for {:server_chat, payload} <- packets do
      {:ok, _channel, r} = PacketReader.read_bits(PacketReader.new(payload), 14)
      {:ok, _id, r} = PacketReader.read_bits(r, 64)
      {:ok, _flags, r} = PacketReader.read_bits(r, 3)
      {:ok, _realm, r} = PacketReader.read_bits(r, 14)
      {:ok, _from, r} = PacketReader.read_bits(r, 64)
      {:ok, _name, r} = PacketReader.read_wide_string(r)
      {:ok, _from_realm, r} = PacketReader.read_wide_string(r)
      {:ok, _presence, r} = PacketReader.read_bits(r, 3)
      {:ok, text, _r} = PacketReader.read_wide_string(r)
      text
    end
  end

  # `/c <text>` as the stock client sends it: ClientCheat, one wide string. A teleport that changes
  # the world is followed by the client's own answer (it loads and enters the new world).
  # Returns {client, lines, packets}.
  defp slash(client, text, wait_ms \\ 1_500) do
    payload =
      PacketWriter.new() |> PacketWriter.write_wide_string(text) |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_cheat, payload)
    {client, packets} = TestClient.collect(client, wait_ms)

    {client, packets} =
      if Enum.any?(packets, &match?({:server_change_world, _}, &1)) do
        client = loaded(client)
        {client, packets}
      else
        {client, packets}
      end

    {TestClient.clear(client), chat_lines(packets), packets}
  end

  defp ops(packets), do: Enum.map(packets, &elem(&1, 0))

  defp show(label, lines), do: IO.puts("RETEST #{label}: " <> inspect(lines, limit: :infinity))

  defp bag(character), do: Stored.get_items(character.id, :bag)
  defp count(character, id), do: Enum.count(bag(character), &(&1.item_id == id))
  defp capacity(character), do: Stored.capacity(character.id, :bag)
  defp free(character), do: capacity(character) - length(bag(character))
  defp slot_of(character, id), do: Enum.find(bag(character), &(&1.item_id == id)).slot

  defp move(client, from, to, wait_ms \\ 800) do
    client = TestClient.send_packet(client, :client_item_move, Wire.item_move(from, to))
    {client, packets} = TestClient.collect(client, wait_ms)
    {TestClient.clear(client), packets}
  end

  defp accept(client, quest_id, wait_ms \\ 1_500) do
    client = TestClient.send_packet(client, :client_quest_accept, Wire.quest_accept(quest_id))
    {client, packets} = TestClient.collect(client, wait_ms)
    {TestClient.clear(client), chat_lines(packets), packets}
  end

  # -- (c) the bag swap ----------------------------------------------------------------------

  test "bag swap: a smaller bag onto a bigger equipped one fits, does not fit, and swaps back", %{
    port: port
  } do
    p = player(position: {4150.8, -724.1, -5382.8}, world_id: 426, world_zone_id: 647)
    c = p.character
    client = enter(port, p)

    # Setup 1: both bags in the bags, then the large one into the first bag slot.
    {client, lines, _} = slash(client, "item add #{@large_bag}")
    show("c add large", lines)
    assert ["Added item #{@large_bag} x1."] == lines
    {client, lines, _} = slash(client, "item add #{@small_bag}")
    assert ["Added item #{@small_bag} x1."] == lines
    assert capacity(c) == 16

    {client, packets} = move(client, {1, slot_of(c, @large_bag)}, {0, 17})
    refute :server_item_error in ops(packets)
    assert capacity(c) == 16 + 7

    # Setup 2: 3 bag slots left free (the small bag is one of the full ones).
    {client, lines, _} = slash(client, "item fill 3")
    show("c fill 3", lines)
    assert free(c) == 3

    # Outcome 2, does not fit: 7 - 3 = 4 slots would have to be free.
    {client, packets} = move(client, {1, slot_of(c, @small_bag)}, {0, 17})
    assert :server_item_error in ops(packets)
    assert capacity(c) == 16 + 7
    assert count(c, @small_bag) == 1

    # Outcome 1, fits: clear the filler, fill again leaving 4 free, put one item in the last
    # slot of the large bag (it has to move when the bag shrinks), swap.
    {client, lines, _} = slash(client, "item clear-filler")
    show("c clear", lines)
    {client, lines, _} = slash(client, "item fill 4")
    show("c fill 4", lines)
    assert free(c) == 4
    last = capacity(c) - 1
    low = bag(c) |> Enum.find(&(&1.item_id == @filler)) |> Map.fetch!(:slot)
    {client, _packets} = move(client, {1, low}, {1, last})
    assert Enum.any?(bag(c), &(&1.slot == last))

    items_before = length(bag(c))
    {client, packets} = move(client, {1, slot_of(c, @small_bag)}, {0, 17}, 1_200)
    refute :server_item_error in ops(packets)
    assert capacity(c) == 16 + 3
    assert length(bag(c)) == items_before
    assert Enum.all?(bag(c), &(&1.slot < capacity(c)))
    assert count(c, @large_bag) == 1

    # Outcome 3, swap back.
    {client, packets} = move(client, {1, slot_of(c, @large_bag)}, {0, 17}, 1_200)
    refute :server_item_error in ops(packets)
    assert capacity(c) == 16 + 7
    assert count(c, @small_bag) == 1
    TestClient.close(client)
  end

  # -- (a) a full-bags refusal ---------------------------------------------------------------

  test "refusal with full bags: 3915 'A Freebot Puzzle'", %{port: port} do
    p = player([])
    c = p.character
    client = enter(port, p)

    {client, lines, _} = slash(client, "quest setup 3915 reset level 10 go", 2_500)
    show("a setup", lines)
    {client, lines, _} = slash(client, "item fill")
    show("a fill", lines)
    assert free(c) == 0

    {client, lines, packets} = accept(client, 3915)
    show("a accept", lines)
    show("a accept ops", ops(packets))

    assert "Your bags are full. Free a slot for each item the quest gives, then try again." in lines

    assert :server_generic_error in ops(packets)
    refute Quests.has_completed?(c.id, 3915)
    assert Quests.get_quest(c.id, 3915) == nil
    TestClient.close(client)
  end

  # -- (b) a prerequisite refusal ------------------------------------------------------------

  test "refusal for a prerequisite: 5284 'Mining Opportunity'", %{port: port} do
    p = player([])
    c = p.character
    client = enter(port, p)

    {client, lines, _} = slash(client, "quest setup 5284 reset level 8 go", 2_500)
    show("b setup", lines)

    {client, lines, packets} = accept(client, 5284)
    show("b accept", lines)
    show("b accept ops", ops(packets))

    {client, lines2, _} = slash(client, "why quest 5284")
    show("b why", lines2)
    assert Quests.get_quest(c.id, 5284) == nil
    TestClient.close(client)
  end

  # -- (f) the item supplied on accept, given once the bags have room --------------------------

  test "supplied item: 3769 with full bags, then room made, brings the railgun", %{port: port} do
    p = player([])
    c = p.character
    client = enter(port, p)

    {client, lines, _} = slash(client, "item fill")
    assert free(c) == 0
    show("f fill", lines)

    {client, lines, _} = slash(client, "quest setup 3769 reset level 8 add go", 2_500)
    show("f setup", lines)
    assert Quests.get_quest(c.id, 3769)
    assert count(c, 6938) == 0

    {client, lines, _} = slash(client, "item clear-filler", 2_500)
    show("f clear", lines)

    deadline = System.monotonic_time(:millisecond) + 5_000

    wait = fn wait ->
      cond do
        count(c, 6938) == 1 -> :ok
        System.monotonic_time(:millisecond) > deadline -> :timeout
        true -> Process.sleep(100) && wait.(wait)
      end
    end

    assert wait.(wait) == :ok
    TestClient.close(client)
  end

  # -- (d) Support Training: Tanking, both factions --------------------------------------------

  test "setup of the Tanking teleporter quests, Exile 10070 and Dominion 10037", %{port: port} do
    p = player(class: 1)
    client = enter(port, p)
    {client, lines, _} = slash(client, "quest setup 10070 reset level 10 go", 2_500)
    show("d exile setup", lines)
    guid = BezgelorCore.EntityId.player(p.character.id)
    {:ok, entity} = Instance.get_entity({51, 1}, guid)
    IO.puts("RETEST d exile position: #{inspect(entity.position)}")
    TestClient.close(client)

    d =
      player(
        class: 1,
        faction_id: 166,
        world_id: 22,
        world_zone_id: 484,
        position: {-5634.71, -982.09, -867.04}
      )

    client = enter(port, d)
    {client, lines, _} = slash(client, "quest setup 10037 reset level 10 go", 2_500)
    show("d dominion setup", lines)
    {:ok, entity} = Instance.get_entity({22, 1}, BezgelorCore.EntityId.player(d.character.id))
    IO.puts("RETEST d dominion position: #{inspect(entity.position)}")
    TestClient.close(client)
  end

  # -- (e) the confrontation of 6591 ----------------------------------------------------------

  test "setup of 'The Face of Justice' (6591), a Dominion character", %{port: port} do
    p =
      player(
        faction_id: 166,
        world_id: 22,
        world_zone_id: 484,
        position: {-5634.71, -982.09, -867.04},
        level: 3
      )

    client = enter(port, p)
    {client, lines, _} = slash(client, "quest setup 6591 reset level 10 add go", 3_000)
    show("e setup", lines)
    {client, lines, _} = slash(client, "tp next", 3_000)
    show("e tp next", lines)
    {client, lines, _} = slash(client, "tp npc 30256", 3_000)
    show("e tp npc", lines)
    TestClient.close(client)
  end
end
