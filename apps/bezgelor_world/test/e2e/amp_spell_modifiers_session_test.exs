defmodule BezgelorWorld.E2E.AmpSpellModifiersSessionTest do
  @moduledoc """
  An AMP that changes another spell's numbers, over the real wire: a level 15 Warrior takes the
  three "Cooldown Reduction" AMPs (95, 96, 97; each adds -0.05 to UnitProperty2 136
  CooldownReductionModifier through its augment spell), and casts Atomic Surge. The cooldown the
  server starts and tells the client of (`ServerSpellCooldownStart`) is the table's 20 s times the
  0.85 the three ranks leave the property at, 17 s; a Warrior with no such AMP gets the 20 s.
  The unit-level cases (Focus cost, healing, the zero edge) are in
  `test/spell/amp_property_effects_test.exs`.
  """
  use ExUnit.Case, async: false

  alias BezgelorData.Store
  alias BezgelorDb.{Accounts, Characters, Realms, Repo}
  alias BezgelorProtocol.{AbilityPackets, PacketReader, PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient

  import BezgelorWorld.AmpWire, only: [cast_packet: 4, chat: 2]

  @moduletag :database
  @moduletag timeout: 240_000

  @position {4150.8, -724.1, -5382.8}

  # Warrior - Atomic Surge, level 6: base 18578, Spell4 32351 (cooldown 20 s, no cast time).
  @atomic_surge_base 18_578
  @atomic_surge 32_351
  # Cooldown Reduction I, II, III (Utility ring 1; II needs I and III needs II): 1 power each.
  @cooldown_amps [95, 96, 97]

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_amp_modifiers_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_amp_modifiers_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_amp_modifiers_listener)}
  end

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})
    Application.put_env(:bezgelor_world, :ability_store, :db)
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)

    on_exit(fn ->
      Application.put_env(:bezgelor_world, :ability_store, :memory)
      Application.delete_env(:bezgelor_world, :gm_commands_for_all)
    end)

    email = "ampmod#{System.unique_integer([:positive])}@test.com"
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
        name: "AmpMod#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        level: 15,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 647,
        location_x: x,
        location_y: y,
        location_z: z
      })

    {:ok, account: account, email: email, session_key: session_key, character: character}
  end

  defp enter_world(ctx) do
    client =
      ctx.port
      |> TestClient.connect()
      |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select = PacketWriter.new() |> PacketWriter.write_uint64(ctx.character.id) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 30_000)
    client = TestClient.send_packet(client, :client_entered_world, <<647::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 90_000)
    client
  end

  # ClientRequestActionSetChanges: the abilities, the set, no tiers, the AMPs.
  defp changes_payload(actions, amps) do
    writer = PacketWriter.write_bits(PacketWriter.new(), length(actions), 4)
    writer = Enum.reduce(actions, writer, &PacketWriter.write_uint32(&2, &1))
    writer = PacketWriter.write_bits(writer, 0, 3)
    writer = PacketWriter.write_bits(writer, 0, 5)
    writer = PacketWriter.write_bits(writer, length(amps), 7)
    writer |> then(&Enum.reduce(amps, &1, fn amp, w -> PacketWriter.write_uint16(w, amp) end)) |> PacketWriter.to_binary()
  end

  # ServerSpellCooldownStart: Type(3), SpellId(18), TypeId uint32, TimeRemaining uint32.
  defp cooldown_start(payload) do
    r = PacketReader.new(payload)
    {:ok, _type, r} = PacketReader.read_bits(r, 3)
    {:ok, spell4, r} = PacketReader.read_bits(r, 18)
    {:ok, _type_id, r} = PacketReader.read_uint32(r)
    {:ok, remaining, _} = PacketReader.read_uint32(r)
    {spell4, remaining}
  end

  # Cast Atomic Surge from the action set and return the cooldown the server started for it.
  defp cast_atomic_surge(client, character, n) do
    index = Enum.find_index(AbilityPackets.abilities(character), &(&1 == @atomic_surge_base))
    assert is_integer(index), "Atomic Surge is in the level 15 Warrior's ability list"

    client = chat(client, "!character resource 6 1000")
    client = TestClient.send_packet(client, :client_cast_spell, cast_packet(n, index, 0, true))
    {client, packets} = TestClient.collect(client, 3_000)

    cooldowns = for {:server_spell_cooldown_start, payload} <- packets, do: cooldown_start(payload)
    {TestClient.clear(client), for({@atomic_surge, ms} <- cooldowns, do: ms)}
  end

  # Log in, save the action set (Atomic Surge and `amps`), wait for the AMPs' augment spells to go
  # on the player, cast Atomic Surge and return the cooldown the server started for it.
  defp cooldown_after_cast(ctx, amps) do
    client = enter_world(ctx)
    {client, _login} = TestClient.collect(client, 1_500)
    client = TestClient.clear(client)

    client =
      TestClient.send_packet(client, :client_request_action_set_changes, changes_payload([@atomic_surge_base], amps))

    {client, _} = TestClient.expect(client, :server_action_set)
    {client, _} = TestClient.collect(client, 2_000)
    client = TestClient.clear(client)

    {client, cooldowns} = cast_atomic_surge(client, ctx.character, 1)
    TestClient.close(client)
    cooldowns
  end

  test "without a Cooldown Reduction AMP the cast starts the table's cooldown", ctx do
    {:ok, surge} = Store.get(:spells, @atomic_surge)
    assert surge.cooldown == 20_000
    assert cooldown_after_cast(ctx, []) == [20_000]
  end

  test "three Cooldown Reduction AMPs shorten the cooldown a cast starts, and the client is told", ctx do
    # 20 s times the 0.85 the three ranks leave UnitProperty2 136 at.
    assert cooldown_after_cast(ctx, @cooldown_amps) == [17_000]
  end
end
