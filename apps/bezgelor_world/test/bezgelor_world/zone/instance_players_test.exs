defmodule BezgelorWorld.Zone.InstancePlayersTest do
  @moduledoc "Zone.Instance as owner of player world state (enter/leave/move/monitoring)."
  # Shared DB sandbox: building a player's ServerEntityCreate reads equipped gear.
  use ExUnit.Case, async: false

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorDb.Repo
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @moduletag :database

  setup do
    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})

    world_id = 920_000 + System.unique_integer([:positive])
    {:ok, _} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "Test"})
    on_exit(fn -> InstanceSupervisor.stop_instance(world_id, 1) end)

    {:ok, zone: {world_id, 1}}
  end

  defp player(id, position \\ {1.0, 2.0, 3.0}) do
    %Entity{
      guid: EntityId.player(id),
      type: :player,
      name: "P#{id}",
      level: 1,
      position: position,
      rotation: {0.5, 0.0, 0.0}
    }
  end

  defp character(id),
    do: %{
      id: id,
      name: "P#{id}",
      race: 1,
      class: 1,
      sex: 0,
      level: 1,
      faction_id: 167,
      title: 0,
      appearance: nil
    }

  # A fake connection process that forwards what the zone sends it.
  defp fake_connection do
    test = self()

    spawn_link(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, _data}} -> send(test, {:sent, self(), opcode})
          :stop -> exit(:normal)
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  test "enter, move and leave: leave returns the zone's authoritative entity", %{zone: zone} do
    :ok = Instance.enter(zone, player(1), character(1), fake_connection())
    assert Instance.player_count(zone) == 1

    Instance.player_moved(zone, EntityId.player(1), {10.0, 20.0, 30.0}, {1.25, 0.0, 0.0})

    assert {:ok, %Entity{position: {10.0, 20.0, 30.0}, rotation: {1.25, 0.0, 0.0}}} =
             Instance.leave(zone, EntityId.player(1))

    assert Instance.player_count(zone) == 0
    assert Instance.leave(zone, EntityId.player(1)) == :error
  end

  test "players already in the zone and the newcomer are introduced to each other", %{zone: zone} do
    a = fake_connection()
    b = fake_connection()

    :ok = Instance.enter(zone, player(1), character(1), a)
    :ok = Instance.enter(zone, player(2), character(2), b)

    assert_receive {:sent, ^a, :server_entity_create}
    assert_receive {:sent, ^b, :server_entity_create}
  end

  test "leaving tells the remaining players to destroy the entity", %{zone: zone} do
    a = fake_connection()
    :ok = Instance.enter(zone, player(1), character(1), a)
    :ok = Instance.enter(zone, player(2), character(2), fake_connection())

    {:ok, _} = Instance.leave(zone, EntityId.player(2))
    assert_receive {:sent, ^a, :server_entity_destroy}
  end

  test "a connection that dies is removed without calling leave", %{zone: zone} do
    conn = fake_connection()
    Process.unlink(conn)
    :ok = Instance.enter(zone, player(1), character(1), conn)

    send(conn, :stop)
    Process.sleep(50)

    assert Instance.player_count(zone) == 0
  end

  test "broadcast with exclusion skips the sender", %{zone: zone} do
    a = fake_connection()
    b = fake_connection()
    :ok = Instance.enter(zone, player(1), character(1), a)
    :ok = Instance.enter(zone, player(2), character(2), b)
    flush()

    Instance.broadcast(zone, {:server_entity_command, <<0>>, EntityId.player(1)})

    assert_receive {:sent, ^b, :server_entity_command}
    refute_receive {:sent, ^a, :server_entity_command}
  end

  test "a cast runs in the zone: start and go to everyone, cooldown to the caster", %{zone: zone} do
    caster_conn = fake_connection()
    other_conn = fake_connection()
    :ok = Instance.enter(zone, player(1), character(1), caster_conn)
    :ok = Instance.enter(zone, player(2), character(2), other_conn)
    flush()

    # Kick (Spell4Base 38017): instant, 20 s cooldown
    Instance.cast_spell(zone, EntityId.player(1), %{
      spell4_base_id: 38017,
      tier: 1,
      client_cast_id: 1
    })

    for conn <- [caster_conn, other_conn] do
      assert_receive {:sent, ^conn, :server_spell_start}
      assert_receive {:sent, ^conn, :server_spell_go}
    end

    assert_receive {:sent, ^caster_conn, :server_spell_cooldown_start}
    refute_receive {:sent, ^other_conn, :server_spell_cooldown_start}

    # On cooldown now: only the caster hears about it.
    Instance.cast_spell(zone, EntityId.player(1), %{
      spell4_base_id: 38017,
      tier: 1,
      client_cast_id: 2
    })

    assert_receive {:sent, ^caster_conn, :server_spell_cast_result}
    refute_receive {:sent, ^other_conn, :server_spell_start}
  end

  defp flush do
    receive do
      {:sent, _, _} -> flush()
    after
      50 -> :ok
    end
  end
end
