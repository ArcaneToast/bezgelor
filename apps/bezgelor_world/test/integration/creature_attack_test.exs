defmodule BezgelorWorld.Integration.CreatureAttackTest do
  @moduledoc """
  Integration tests for creature AI attacks on players.
  """
  use BezgelorDb.DataCase
  @moduletag no_client_data: :database

  alias BezgelorWorld.WorldManager
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}
  alias BezgelorCore.Entity

  @moduletag :integration

  setup do
    # Create unique zone instance for this test
    zone_id = System.unique_integer([:positive])
    instance_id = 1

    zone_data = %{
      id: zone_id,
      name: "Test Combat Zone",
      min_level: 1,
      max_level: 50
    }

    {:ok, _pid} = InstanceSupervisor.start_instance(zone_id, instance_id, zone_data)

    # Register a test player session with self() as connection PID
    account_id = 88888
    player_guid = BezgelorCore.EntityId.player(System.unique_integer([:positive]))
    WorldManager.register_session(account_id, zone_id, "TestVictim", self())
    WorldManager.set_entity_guid(account_id, player_guid)

    # Add player entity to zone instance
    player_entity = %Entity{
      guid: player_guid,
      type: :player,
      name: "TestVictim",
      level: 10,
      position: {8500.0, 8500.0, 0.0},
      health: 500,
      max_health: 500
    }

    Instance.add_entity({zone_id, instance_id}, player_entity)

    on_exit(fn ->
      Instance.remove_entity({zone_id, instance_id}, player_guid)
      InstanceSupervisor.stop_instance(zone_id, instance_id)
    end)

    {:ok,
     player_guid: player_guid,
     player_entity: player_entity,
     account_id: account_id,
     zone_id: zone_id,
     instance_id: instance_id}
  end

  describe "creature attacks on players" do
    test "player health can be reduced via ZoneInstance", %{
      player_guid: player_guid,
      zone_id: zone_id,
      instance_id: instance_id
    } do
      # Apply damage to player
      :ok =
        Instance.update_entity({zone_id, instance_id}, player_guid, fn entity ->
          Entity.apply_damage(entity, 100)
        end)

      # Verify health reduced
      {:ok, player} = Instance.get_entity({zone_id, instance_id}, player_guid)
      assert player.health == 400
    end

    test "player death is detected when health reaches 0", %{
      player_guid: player_guid,
      zone_id: zone_id,
      instance_id: instance_id
    } do
      # Apply lethal damage
      :ok =
        Instance.update_entity({zone_id, instance_id}, player_guid, fn entity ->
          Entity.apply_damage(entity, 1000)
        end)

      # Verify death
      {:ok, player} = Instance.get_entity({zone_id, instance_id}, player_guid)
      assert player.health == 0
      assert Entity.dead?(player)
    end

    test "respawn restores player health", %{
      player_guid: player_guid,
      zone_id: zone_id,
      instance_id: instance_id
    } do
      # First kill the player
      :ok =
        Instance.update_entity({zone_id, instance_id}, player_guid, fn entity ->
          Entity.apply_damage(entity, 1000)
        end)

      {:ok, dead_player} = Instance.get_entity({zone_id, instance_id}, player_guid)
      assert dead_player.health == 0

      # Now respawn
      :ok =
        Instance.update_entity({zone_id, instance_id}, player_guid, fn entity ->
          Entity.respawn(entity)
        end)

      {:ok, respawned_player} = Instance.get_entity({zone_id, instance_id}, player_guid)
      assert respawned_player.health == 500
      assert respawned_player.is_dead == false
    end
  end
end
