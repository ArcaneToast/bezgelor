defmodule BezgelorWorld.Travel.TaxiTest do
  @moduledoc """
  Flight-path taxis through the real handlers in a zone instance: the taxi
  interaction with Flight Master Markus in Gallow (Algoroc, world 51, Creature2
  3107, TaxiNode 5), the purchase (route check, price, credits), the flight
  along the route's splines and the landing. The test process is the
  player's connection.
  """
  use ExUnit.Case, async: false

  alias BezgelorCore.EntityId
  alias BezgelorDb.{Accounts, Characters, Realms, Repo}
  alias BezgelorProtocol.{Connection, PacketReader, PacketWriter, TaxiFlight}
  alias BezgelorProtocol.Handler.{CharacterSelectHandler, WorldEntryHandler}
  alias BezgelorProtocol.Packets.World.ServerFlightPathUpdate
  alias BezgelorWorld.Handler.{NpcHandler, TaxiHandler}
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @moduletag :database
  @moduletag timeout: 120_000

  @gallow 51
  @markus 3107
  # Next to Flight Master Markus.
  @position {4203.1, -1044.3, -4006.7}
  @credits 10_000

  # TaxiRoute 114: Gallow (5) -> Tremor Ridge (80), spline 10458. Tremor Ridge
  # has contentTier 2: 2 * 132.75 * 2 = 531 credits.
  @to_tremor_ridge 114
  @tremor_ridge_wl {3801.665283, -998.535278, -4550.239746}
  # TaxiRoute 7: Gallow -> Thayd Prosperity (6, tier 1: 132); 124: Prosperity ->
  # Sylvan Glade (88, tier 2: 531).
  @to_prosperity 7
  @prosperity_to_sylvan_glade 124
  # TaxiRoute 8 starts at Prosperity, not Gallow.
  @from_prosperity 8

  @flight_path 0x30

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})

    {:ok, account} =
      Accounts.create_account("flight#{System.unique_integer([:positive])}@test.com", "password123")

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "FlightRealm", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {x, y, z} = @position

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Flyer#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        level: 3,
        faction_id: 167,
        world_id: @gallow,
        world_zone_id: 21,
        location_x: x,
        location_y: y,
        location_z: z
      })

    {:ok, _} = BezgelorDb.Inventory.modify_currency(character.id, :gold, @credits)
    on_exit(fn -> InstanceSupervisor.stop_instance(@gallow, 1) end)

    state = %Connection{
      connection_type: :world,
      state: :authenticated,
      buffer: <<>>,
      session_data: %{account_id: account.id}
    }

    {:reply_multi_world_encrypted, _, state} =
      CharacterSelectHandler.handle(<<character.id::little-64>>, state)

    {:reply_multi_world_encrypted, _, state} = WorldEntryHandler.handle(<<>>, state)
    flush()

    markus =
      Instance.creatures_in_range({@gallow, 1}, @position, 20.0)
      |> Enum.find(&(&1.entity.creature_id == @markus))

    assert markus, "Flight Master Markus isn't spawned in Gallow"

    {:ok,
     character: character, state: state, guid: EntityId.player(character.id), markus: markus.entity.guid}
  end

  defp flush do
    receive do
      _ -> flush()
    after
      50 -> :ok
    end
  end

  defp interact(unit_id, type) do
    PacketWriter.new()
    |> PacketWriter.write_uint32(unit_id)
    |> PacketWriter.write_bits(type, 7)
    |> PacketWriter.to_binary()
  end

  defp purchase(routes) do
    Enum.reduce(routes, PacketWriter.new() |> PacketWriter.write_bits(length(routes), 32), fn id, w ->
      PacketWriter.write_bits(w, id, 32)
    end)
    |> PacketWriter.to_binary()
  end

  defp open_map(state, markus) do
    {:ok, state} = NpcHandler.handle(interact(markus, @flight_path), state)
    assert_receive {:send_packet, %ServerFlightPathUpdate{nodes: []}}, 1_000
    state
  end

  defp credits(character), do: BezgelorDb.Inventory.money(character.id)[1]

  defp u32s(data, n) do
    {values, _} =
      Enum.map_reduce(1..n, PacketReader.new(data), fn _, r ->
        {:ok, v, r} = PacketReader.read_uint32(r)
        {v, r}
      end)

    values
  end

  test "the taxi interaction remembers the vendor and sends the unlocked nodes", ctx do
    state = open_map(ctx.state, ctx.markus)
    assert state.session_data.taxi_vendor == ctx.markus

    # Closing the map (Event_CancelTaxiVendor: unit 0, event 0x65) forgets it.
    {:ok, state} = NpcHandler.handle(interact(0, 0x65), state)
    refute Map.has_key?(state.session_data, :taxi_vendor)
  end

  test "buy Gallow -> Tremor Ridge: charged, map closed, flying, landed", ctx do
    state = open_map(ctx.state, ctx.markus)

    assert {:reply_multi_world_encrypted, packets, state} =
             TaxiHandler.handle(purchase([@to_tremor_ridge]), state)

    assert [
             :server_combat_reward,
             :server_interaction_change,
             :server_movement_control_remove,
             :server_entity_command
           ] = Enum.map(packets, &elem(&1, 0))

    assert credits(ctx.character) == @credits - 531
    {:server_interaction_change, close} = Enum.at(packets, 1)
    assert u32s(close, 1) == [ctx.markus]

    # The player's own unit follows the route's spline (unit id, then the commands).
    {:server_entity_command, command} = List.last(packets)
    assert [guid] = u32s(command, 1)
    assert guid == ctx.guid

    assert %{ref: ref, splines: [%{spline_id: 10458} = spline]} = state.session_data.taxi_flight
    assert spline.speed == 30.0
    assert spline.cycle_ms > 10_000

    # Client movement is ignored while flying; teleports are refused.
    assert {:ok, ^state} =
             BezgelorProtocol.Handler.EntityCommandHandler.handle(<<0::64>>, state)

    assert {:error, :on_taxi, [{:server_generic_error, <<0x34>>}], _} =
             BezgelorProtocol.Teleport.teleport_to(state, %{world_id: @gallow, position: @position})

    # A second purchase while flying: EmbarkCannotDoWhileOnTaxi.
    assert {:reply_multi_world_encrypted, [{:server_generic_error, <<0x34>>}], _} =
             TaxiHandler.handle(purchase([@to_tremor_ridge]), state)

    # Position ticks follow the spline.
    {[], state} = TaxiFlight.handle({:taxi_flight, ref, :tick}, state)
    {:ok, mid} = Instance.get_entity({@gallow, 1}, ctx.guid)
    assert mid.position != @position

    # The hop ends: put down at Tremor Ridge, control given back.
    {landing, state} = TaxiFlight.handle({:taxi_flight, ref, :hop_end}, state)
    assert [:server_entity_command, :server_movement_control] = Enum.map(landing, &elem(&1, 0))
    refute Map.has_key?(state.session_data, :taxi_flight)

    {:ok, entity} = Instance.get_entity({@gallow, 1}, ctx.guid)
    {x, _, z} = entity.position
    {wx, _, wz} = @tremor_ridge_wl
    assert_in_delta x, wx, 0.01
    assert_in_delta z, wz, 0.01
    assert state.session_data.entity.position == entity.position

    # Stale timers of the finished flight do nothing.
    assert {[], ^state} = TaxiFlight.handle({:taxi_flight, ref, :hop_end}, state)
  end

  test "a two-hop route flies both splines and charges both hops", ctx do
    state = open_map(ctx.state, ctx.markus)

    assert {:reply_multi_world_encrypted, _packets, state} =
             TaxiHandler.handle(purchase([@to_prosperity, @prosperity_to_sylvan_glade]), state)

    assert credits(ctx.character) == @credits - 132 - 531
    assert %{ref: ref, splines: [%{spline_id: 1435}, %{spline_id: 10512}]} = state.session_data.taxi_flight

    # First hop ends: the second spline starts.
    {[{:server_entity_command, _}], state} = TaxiFlight.handle({:taxi_flight, ref, :hop_end}, state)
    assert %{splines: [%{spline_id: 10512}]} = state.session_data.taxi_flight

    {landing, _state} = TaxiFlight.handle({:taxi_flight, ref, :hop_end}, state)
    assert [:server_entity_command, :server_movement_control] = Enum.map(landing, &elem(&1, 0))
  end

  test "not enough credits: VendorNotEnoughCash and nothing charged", ctx do
    {:ok, _} = BezgelorDb.Inventory.modify_currency(ctx.character.id, :gold, -(@credits - 100))
    state = open_map(ctx.state, ctx.markus)

    assert {:reply_multi_world_encrypted, [{:server_generic_error, <<0x14>>}], state} =
             TaxiHandler.handle(purchase([@to_tremor_ridge]), state)

    assert credits(ctx.character) == 100
    refute Map.has_key?(state.session_data, :taxi_flight)
  end

  test "too far from the vendor: VendorTooFar", ctx do
    state = open_map(ctx.state, ctx.markus)
    state = put_in(state.session_data.entity.position, {4300.0, -1044.0, -4006.0})

    assert {:reply_multi_world_encrypted, [{:server_generic_error, <<0x11>>}], _} =
             TaxiHandler.handle(purchase([@to_tremor_ridge]), state)

    assert credits(ctx.character) == @credits
  end

  test "routes a client wouldn't send, or without an open taxi map, are dropped", ctx do
    # No taxi interaction yet.
    assert {:ok, _} = TaxiHandler.handle(purchase([@to_tremor_ridge]), ctx.state)

    state = open_map(ctx.state, ctx.markus)
    # Not starting at the vendor's node, unknown route, empty route.
    assert {:ok, _} = TaxiHandler.handle(purchase([@from_prosperity]), state)
    assert {:ok, _} = TaxiHandler.handle(purchase([999_999]), state)
    assert {:ok, _} = TaxiHandler.handle(purchase([]), state)
    assert credits(ctx.character) == @credits
  end

  test "a node above the player's level is locked", ctx do
    :ok = Characters.set_experience(ctx.character.id, 0, 2)
    state = open_map(ctx.state, ctx.markus)

    # Gallow itself (autoUnlockLevel 3) is locked at level 2.
    assert {:ok, _} = TaxiHandler.handle(purchase([@to_tremor_ridge]), state)
    assert credits(ctx.character) == @credits
  end

  test "logging out mid-flight lands at the destination", ctx do
    state = open_map(ctx.state, ctx.markus)
    {:reply_multi_world_encrypted, _, state} = TaxiHandler.handle(purchase([@to_tremor_ridge]), state)

    state = Connection.leave_world(state)
    refute Map.has_key?(state.session_data, :taxi_flight)

    character = Characters.get_character(ctx.state.session_data.account_id, ctx.character.id)
    {wx, _, wz} = @tremor_ridge_wl
    assert_in_delta character.location_x, wx, 0.01
    assert_in_delta character.location_z, wz, 0.01
  end

  test "with taxi_flight: :teleport the purchase teleports to the destination", ctx do
    Application.put_env(:bezgelor_world, :taxi_flight, :teleport)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :taxi_flight) end)
    state = open_map(ctx.state, ctx.markus)

    assert {:reply_multi_world_encrypted, packets, state} =
             TaxiHandler.handle(purchase([@to_tremor_ridge]), state)

    ops = Enum.map(packets, &elem(&1, 0))
    assert Enum.take(ops, 3) == [:server_combat_reward, :server_interaction_change, :server_movement_control_remove]
    assert :server_world_enter in ops
    assert %{location: %{position: @tremor_ridge_wl}} = state.session_data.pending_teleport
  end
end
