defmodule BezgelorWorld.E2E.CreatureHitTimingSessionTest do
  @moduledoc """
  When a creature hits a player, the player's client hears its new health with the hit
  (owner report 57: "taking damage but it's reflected on my health after a second or two").

  A headless client over the real protocol stands next to a yeti that attacks it. For
  every hit, the time from the hit's ServerCombatLog to the ServerPlayerHealthUpdate with
  the lower health is measured where the client reads them off the socket; both have to
  come together. (Measured 2026-10-21: 0-3 ms. Per swing the client gets ServerSpellStart,
  the combat log, the health update, ServerSpellGo and ServerSpellFinish in one burst; it
  shows the hit's number only when the creature's swing reaches its Hit animation event,
  see docs/research/2026-10-21-missile-timing.md.)
  """
  use BezgelorDb.DataCase

  alias BezgelorCore.EntityId
  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorProtocol.{PacketWriter, TcpListener}
  alias BezgelorWorld.{CreatureManager, TestClient}
  alias BezgelorWorld.Zone.Instance

  @moduletag timeout: 300_000

  # Northern Wilds (world 426), near the yetis.
  @position {4150.8, -724.1, -5382.8}
  @yetis [11945, 11948, 51126]
  @zone {426, 1}
  # The health update may trail its combat log by no more than this (ms).
  @together_ms 50

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_hit_timing_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_hit_timing_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_hit_timing_listener)}
  end

  setup do
    email = "hit#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(
          Realms.create_realm(%{name: "E2E", address: "127.0.0.1", port: 24000, type: :pve}),
          1
        )

    {x, y, z} = @position

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Struck#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 4,
        level: 6,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 647,
        location_x: x,
        location_y: y,
        location_z: z
      })

    {:ok, account: account, email: email, session_key: session_key, character: character}
  end

  test "the health update arrives with the hit's combat log", ctx do
    client = enter_world(ctx)
    guid = EntityId.player(ctx.character.id)
    yeti = yeti_in_front(guid, 3.0)
    :ok = Instance.creature_enter_combat(@zone, yeti, guid)

    # The oracle is not run on these packets: its checks would hold up the socket reads
    # the times are taken from (every opcode here is oracle-checked by other tests).
    client = %{TestClient.timestamps(client) | oracle?: false}
    {client, _} = TestClient.collect(client, 9_000)
    {_client, arrivals} = TestClient.take_arrivals(client)
    TestClient.close(client)

    gaps = hit_gaps(arrivals)

    assert length(gaps) >= 2,
           "too few hits to measure: #{inspect(Enum.map(arrivals, &elem(&1, 0)) |> Enum.frequencies())}"

    assert Enum.all?(gaps, &(&1 <= @together_ms)),
           "health updates trailed their hits: #{inspect(gaps)} ms"
  end

  # For each ServerPlayerHealthUpdate, the time since the last ServerCombatLog before it.
  defp hit_gaps(arrivals) do
    {gaps, _} =
      Enum.reduce(arrivals, {[], nil}, fn
        {:server_combat_log, at}, {gaps, _} ->
          {gaps, at}

        {:server_player_health_update, at}, {gaps, log_at} when is_integer(log_at) ->
          {[at - log_at | gaps], log_at}

        _, acc ->
          acc
      end)

    Enum.reverse(gaps)
  end

  defp enter_world(ctx) do
    client =
      ctx.port
      |> TestClient.connect()
      |> TestClient.skip_oracle([:server_entity_command])
      |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select =
      PacketWriter.new()
      |> PacketWriter.write_uint64(ctx.character.id)
      |> PacketWriter.to_binary()

    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 120_000)
    client = TestClient.send_packet(client, :client_entered_world, <<647::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 180_000)
    {client, _} = TestClient.collect(client, 500)
    TestClient.clear(client)
  end

  # A live yeti moved `distance` in front of the player, standing still, with health to spare.
  defp yeti_in_front(player, distance) do
    {:ok, entity} = Instance.get_entity(@zone, player)
    {x, y, z} = entity.position

    yaw =
      case entity.rotation do
        {yaw, _, _} when is_number(yaw) -> yaw
        _ -> 0.0
      end

    front = {x - :math.sin(yaw) * distance, y, z - :math.cos(yaw) * distance}

    yeti =
      CreatureManager.get_creatures_in_range(426, @position, 200.0)
      |> Enum.find(&(&1.entity.creature_id in @yetis and &1.entity.health > 0))

    assert yeti, "no live yeti near the test position"

    :ok =
      Instance.update_creature(@zone, yeti.entity.guid, fn c ->
        %{
          c
          | entity: %{c.entity | position: front, health: 1_000_000, max_health: 1_000_000},
            ai: BezgelorCore.AI.new(front, wander_enabled: false)
        }
      end)

    yeti.entity.guid
  end
end
