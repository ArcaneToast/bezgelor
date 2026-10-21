defmodule BezgelorWorld.Housing.ExitTeleporterTest do
  @moduledoc """
  Leaving housing (bug report 1: "teleporter in housing doesn't work"): the
  residence's zone has the exit teleporter (Creature2 6153); using it takes
  the player back to where it entered housing from, stays put in combat, and
  without a stored place goes to the bind point or the faction's capital.
  The test process is the player's connection.
  """
  use BezgelorDb.DataCase

  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorProtocol.Connection
  alias BezgelorProtocol.Handler.{CharacterSelectHandler, WorldEntryHandler}
  alias BezgelorWorld.{BindPoint, Housing, Instances}
  alias BezgelorWorld.Housing.{Commands, Exit}
  alias BezgelorWorld.Instances.Manager
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @open 625
  @house 1229
  @from {10.0, 20.0, 30.0}

  setup do
    {:ok, account} =
      Accounts.create_account("exit#{System.unique_integer([:positive])}@test.com", "password123")

    realm =
      List.first(Realms.list_realms()) ||
        elem(
          Realms.create_realm(%{name: "ExitRealm", address: "127.0.0.1", port: 24000, type: :pve}),
          1
        )

    {x, y, z} = @from

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Exiter#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        faction_id: 166,
        level: 14,
        world_id: @open,
        world_zone_id: 0,
        location_x: x,
        location_y: y,
        location_z: z
      })

    on_exit(fn ->
      for {world, id} <- [{@open, 1}] ++ Enum.map(Instances.list(), & &1.key) do
        Instances.force_reset({world, id})
        InstanceSupervisor.stop_instance(world, id)
      end
    end)

    state = %Connection{
      connection_type: :world,
      state: :authenticated,
      buffer: <<>>,
      session_data: %{account_id: account.id}
    }

    {:ok, character: character, state: state}
  end

  defp log_in(state, character) do
    {:reply_multi_world_encrypted, [{:server_world_enter, _} | _], state} =
      CharacterSelectHandler.handle(<<character.id::little-64>>, state)

    enter_world(state)
  end

  defp enter_world(state) do
    {:reply_multi_world_encrypted, packets, state} = WorldEntryHandler.handle(<<>>, state)
    assert {:server_player_entered_world, _} = List.last(packets)
    _ = Manager.call(:list)
    state
  end

  defp world_of(packets) do
    {:server_world_enter, <<low, high, _::binary>>} = List.keyfind(packets, :server_world_enter, 0)
    Bitwise.band(low + high * 256, 0x7FFF)
  end

  defp zone_state(key), do: :sys.get_state(Instance.via_tuple(elem(key, 0), elem(key, 1)))

  defp pad_guid(key), do: zone_state(key).housing.exit_teleporter

  # The player activates the pad: ClientActivateUnitCast. The zone answers with a
  # {:run, ...} for the connection (here the test process), which we run.
  defp use_pad(state) do
    key = state.session_data.zone_key
    :ok = Instance.activate_unit(key, state.session_data.entity_guid, pad_guid(key), :cast)
    assert_receive {:run, _from, _ref, fun}, 5_000
    fun.(state)
  end

  test "the residence has the exit teleporter, an Exit Teleporter unit with the Activate spell",
       %{character: character, state: state} do
    state = log_in(state, character)
    {_, state} = Commands.run(["home"], state)
    state = enter_world(state)
    key = state.session_data.zone_key

    guid = pad_guid(key)
    pad = zone_state(key).zone_creatures.creatures[guid]
    assert pad.entity.creature_id == Exit.creature_id()
    assert {:ok, wl} = BezgelorProtocol.Teleport.world_location(Exit.location_id())
    assert pad.entity.position == wl.position
    assert {:ok, %{spell4IdActivate00: 1817}} = BezgelorData.Store.get_creature_full(6153)
  end

  test "using the pad takes the player back to where it entered housing from",
       %{character: character, state: state} do
    state = log_in(state, character)
    {packets, state} = Commands.run(["home"], state)
    assert world_of(packets) == @house
    state = enter_world(state)
    assert state.session_data.instance_return.position == @from

    {:ok, packets, state} = use_pad(state)
    assert world_of(packets) == @open
    state = enter_world(state)
    assert state.session_data.zone_key == {@open, 1}
    assert state.session_data.character.id == character.id
    assert BezgelorDb.Instances.get_return(character.id) == nil

    # Again, from another place: the return follows the entry, not the first one.
    {_, state} = Housing.take_me_home(state)
    state = enter_world(state)
    {:ok, packets, _state} = use_pad(state)
    assert world_of(packets) == @open
  end

  test "the pad refuses a player in combat", %{character: character, state: state} do
    state = log_in(state, character)
    {_, state} = Commands.run(["home"], state)
    state = enter_world(state)
    key = state.session_data.zone_key
    guid = state.session_data.entity_guid
    name = Instance.via_tuple(elem(key, 0), elem(key, 1))

    # In combat the way the zone counts it: on a creature's threat list. The zone recomputes the
    # set every tick, and the cast now takes the pad's 2 s, so a set written directly would not last.
    test = self()

    :sys.replace_state(name, fn s ->
      spawn_def = Exit.spawn_def() |> Map.delete(:housing) |> Map.put(:creature_id, 2)
      {{:ok, enemy}, cs} = BezgelorWorld.Zone.Creatures.spawn_dynamic(s.zone_creatures, spawn_def)
      send(test, {:enemy, enemy})
      %{s | zone_creatures: cs}
    end)

    assert_receive {:enemy, enemy}
    Instance.creature_enter_combat(key, enemy, guid)
    BezgelorWorld.TestHelpers.wait_until(fn -> MapSet.member?(:sys.get_state(name).players_in_combat, guid) end)

    # (The refusal comes when the cast completes: the pad's activateSpellCastTime, 2 s.)
    :ok = Instance.activate_unit(key, guid, pad_guid(key), :cast)

    assert_receive {:"$gen_cast", {:send_packet, :server_chat, _}}, 4_000
    refute_receive {:run, _, _, _}, 300
  end

  describe "the return location" do
    test "a housing world without a stored place falls back to the bind point" do
      bind = BindPoint.get(21)
      assert bind
      location = Instances.default_return(@house, %{bind_point_id: 21, faction_id: 167})
      assert location == BindPoint.arrival(bind)
    end

    test "without a bind point it is the faction's capital" do
      assert Exit.capital(167) == 21
      assert Exit.capital(166) == 56

      assert Exit.fallback(%{bind_point_id: 0, faction_id: 167}) == BindPoint.arrival(BindPoint.get(21))
      assert Exit.fallback(%{bind_point_id: nil, faction_id: 166}) == BindPoint.arrival(BindPoint.get(56))
    end

    test "a bind point with no known place is skipped" do
      assert Exit.fallback(%{bind_point_id: 100_000, faction_id: 166}) ==
               BindPoint.arrival(BindPoint.get(56))
    end

    test "after a restart (no stored return) the exit leaves for the fallback",
         %{character: character, state: state} do
      state = log_in(state, character)
      {_, state} = Commands.run(["home"], state)
      state = enter_world(state)
      BezgelorDb.Instances.clear_return(character.id)
      state = %{state | session_data: Map.delete(state.session_data, :instance_return)}

      {:ok, packets, _state} = use_pad(state)
      bind = BindPoint.get(56)
      assert world_of(packets) == bind.world_id
    end
  end
end
