defmodule BezgelorWorld.E2E.ProgressionSessionTest do
  @moduledoc """
  Achievements, titles and reputation end to end through the real world
  listener with `BezgelorWorld.TestClient`: log in, reach a level (the real
  event path: zone -> tracker -> client), see the achievement and title
  packets, pick the title with ClientTitleSet, gain reputation, and log in
  again to find it all in the login packets. Every packet the server sends is
  checked by the real client's parser.
  """
  use ExUnit.Case, async: false

  alias BezgelorDb.{Accounts, Achievements, Characters, Realms, Repo, Reputations, Titles}
  alias BezgelorProtocol.{PacketReader, PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient

  @moduletag :database
  @moduletag timeout: 180_000

  @position {4150.8, -724.1, -5382.8}

  setup_all do
    port = 48_000 + rem(System.unique_integer([:positive]), 1_000)

    {:ok, _} =
      TcpListener.start_link(
        port: port,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_progress_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_progress_listener) end)
    {:ok, port: port}
  end

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)
    Application.put_env(:bezgelor_world, :progress_store, BezgelorWorld.Progress.DbStore)

    on_exit(fn ->
      Application.delete_env(:bezgelor_world, :gm_commands_for_all)
      Application.put_env(:bezgelor_world, :progress_store, BezgelorWorld.Progress.MemoryStore)
    end)

    email = "prog#{System.unique_integer([:positive])}@test.com"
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
        name: "Prog#{System.unique_integer([:positive])}",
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

  defp log_in(ctx) do
    ctx.port
    |> TestClient.connect()
    |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
    |> TestClient.send_packet(:client_character_list, <<>>)
    |> TestClient.expect(:server_character_list)
    |> elem(0)
  end

  defp enter_world(client, character) do
    select = PacketWriter.new() |> PacketWriter.write_uint64(character.id) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<647::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 90_000)
    client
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

    TestClient.send_packet(client, :client_chat, payload)
  end

  # The entries of a ServerAchievementUpdate / Init: %{id, data0, data1, completed}.
  defp achievements(data, :update) do
    {:ok, deleted, r} = PacketReader.read_bits(PacketReader.new(data), 1)
    {:ok, count, r} = PacketReader.read_bits(r, 32)
    %{deleted: deleted == 1, entries: entries(r, count)}
  end

  defp achievements(data, :init) do
    {:ok, count, r} = PacketReader.read_bits(PacketReader.new(data), 32)
    entries(r, count)
  end

  defp entries(_r, 0), do: []

  defp entries(r, count) do
    Enum.map_reduce(1..count, r, fn _, r ->
      {:ok, id, r} = PacketReader.read_bits(r, 15)
      {:ok, d0, r} = PacketReader.read_bits(r, 32)
      {:ok, d1, r} = PacketReader.read_bits(r, 32)
      {:ok, done, r} = PacketReader.read_bits(r, 64)
      {%{id: id, data0: d0, data1: d1, completed: done != 0}, r}
    end)
    |> elem(0)
  end

  defp titles(data) do
    {:ok, count, r} = PacketReader.read_bits(PacketReader.new(data), 32)

    if count == 0 do
      []
    else
      Enum.map_reduce(1..count, r, fn _, r ->
        {:ok, id, r} = PacketReader.read_bits(r, 14)
        {:ok, revoked, r} = PacketReader.read_bits(r, 1)
        {:ok, _schedule, r} = PacketReader.read_bits(r, 1)
        {:ok, remaining, r} = PacketReader.read_bits(r, 32)
        {%{title_id: id, revoked: revoked == 1, time_remaining: remaining}, r}
      end)
      |> elem(0)
    end
  end

  # ServerTitleSet: unit id, title.
  defp title_set(data) do
    {:ok, guid, r} = PacketReader.read_bits(PacketReader.new(data), 32)
    {:ok, title, _} = PacketReader.read_bits(r, 14)
    %{guid: guid, title: title}
  end

  defp reputation(data) do
    {:ok, faction, r} = PacketReader.read_bits(PacketReader.new(data), 14)
    {:ok, bits, _} = PacketReader.read_bits(r, 32)
    <<value::float-32>> = <<bits::32>>
    %{faction_id: faction, value: value}
  end

  test "reach level 10: achievement, title, choose it, reputation, and it all comes back at login", ctx do
    client = ctx |> log_in() |> enter_world(ctx.character)
    {client, login} = TestClient.collect(client, 1_500)
    ops = Enum.map(login, &elem(&1, 0))

    # Login: the title list and the achievement list.
    assert :server_titles in ops
    assert :server_achievement_init in ops
    {_, init} = Enum.find(login, &(elem(&1, 0) == :server_achievement_init))
    # (Level achievements show the level reached so far, none complete.)
    assert Enum.all?(achievements(init, :init), &(not &1.completed))
    client = TestClient.clear(client)

    # Level 3 -> 10: "Level Up" (4238, Exile, 10 points) completes, with its title (165).
    client = chat(client, "!character level 10")
    {client, update} = TestClient.expect(client, :server_achievement_update, 30_000)
    assert %{deleted: false, entries: entries} = achievements(update, :update)
    assert %{completed: true} = Enum.find(entries, &(&1.id == 4238))

    {client, granted} = TestClient.expect(client, :server_title_update, 30_000)
    assert <<165::little-14, 0::1, 0::1, _::bits>> = granted

    # Everything is stored.
    assert %{date_completed: %DateTime{}} = Achievements.get(ctx.character.id, 4238)
    assert [%{title_id: 165, revoked: false}] = Titles.list(ctx.character.id)

    # Pick the title in the Character window (ClientTitleSet, 14 bits).
    client = TestClient.send_packet(client, :client_title_set, <<165::little-16>>)
    {client, set} = TestClient.expect(client, :server_title_set, 30_000)
    player = BezgelorCore.EntityId.player(ctx.character.id)
    assert %{guid: ^player, title: 165} = title_set(set)
    assert Titles.active(ctx.character.id) == 165

    # A title it does not own is refused: no ServerTitleSet.
    client = TestClient.send_packet(client, :client_title_set, <<166::little-16>>)
    {client, rest} = TestClient.collect(client, 800)
    refute Enum.any?(rest, &(elem(&1, 0) == :server_title_set))
    assert Titles.active(ctx.character.id) == 165

    # Reputation with The Algoroc Accord (260).
    client = chat(client, "!reputation add 260 750")
    {client, rep} = TestClient.expect(client, :server_reputation_update, 30_000)
    assert %{faction_id: 260, value: 750.0} = reputation(rep)
    assert Reputations.amounts(ctx.character.id) == %{260 => 750.0}
    TestClient.close(client)

    # Log in again: the achievement, the title (and that it is worn) and the
    # reputation are in the login packets.
    Process.sleep(500)
    client = ctx |> log_in() |> enter_world(ctx.character)
    {client, again} = TestClient.collect(client, 1_500)

    {_, init} = Enum.find(again, &(elem(&1, 0) == :server_achievement_init))
    assert %{completed: true} = Enum.find(achievements(init, :init), &(&1.id == 4238))

    {_, list} = Enum.find(again, &(elem(&1, 0) == :server_titles))
    assert [%{title_id: 165, revoked: false}] = titles(list)

    # (The reputation list is part of ServerPlayerCreate, checked by the oracle.)
    TestClient.close(client)
  end
end
