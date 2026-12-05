defmodule BezgelorWorld.Tradeskills.ToolDamageTest do
  @moduledoc """
  A gathering tool's damage to its nodes is the client's own (its spell's share of the node's
  health), scaled by `:gathering_tool_damage_multiplier` (1.0 unless configured). The yield does
  not depend on it.
  """
  use ExUnit.Case, async: false

  import BezgelorWorld.MailFixtures, only: [player: 2]

  alias BezgelorCore.{Entity, EntityId}
  alias BezgelorWorld.Tradeskills
  alias BezgelorWorld.Harvest.Tools
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  @moduletag :database

  @position {3606.116, -844.536, -2145.469}
  @iron_node 18_563
  @relic_node 26_369
  @pickaxe 12_631
  @pickaxe_spell 42_389

  setup do
    BezgelorDb.DataCase.checkout_sandbox(%{async: false})
    world_id = 990_000 + System.unique_integer([:positive])
    {:ok, pid} = InstanceSupervisor.start_instance(world_id, 1, %{id: world_id, name: "ToolDamageTest"})

    on_exit(fn ->
      InstanceSupervisor.stop_instance(world_id, 1)
      Application.delete_env(:bezgelor_world, :gathering_tool_damage_multiplier)
    end)

    c = player("ToolHand", level: 10).character
    {:ok, zone: {world_id, 1}, world_id: world_id, pid: pid, character: c}
  end

  defp equip_pickaxe(c) do
    {:ok, _} = Tradeskills.learn(%{id: c.id, name: c.name}, 13, 0)
    item = c.id |> BezgelorDb.Inventory.get_items(:bag) |> Enum.find(&(&1.item_id == @pickaxe))
    {:ok, _} = BezgelorDb.Inventory.move_item(item, :equipped, 0, 6)
  end

  defp node_view(creature_id), do: %{entity_type: 5, creature_id: creature_id}
  defp attacker(c), do: %{type: :player, character_id: c.id}

  test "the multiplier is 1.0 unless configured", %{character: c} do
    equip_pickaxe(c)
    assert Tools.damage_multiplier(node_view(@iron_node), attacker(c), @pickaxe_spell) == 1.0
  end

  test "it applies to the equipped tool's own spell on a node of its tradeskill only", %{character: c} do
    Application.put_env(:bezgelor_world, :gathering_tool_damage_multiplier, 1.5)
    # No tool equipped yet.
    assert Tools.damage_multiplier(node_view(@iron_node), attacker(c), @pickaxe_spell) == 1.0
    equip_pickaxe(c)

    assert Tools.damage_multiplier(node_view(@iron_node), attacker(c), @pickaxe_spell) == 1.5
    # An ordinary attack with the pickaxe equipped, the wrong node, a creature.
    assert Tools.damage_multiplier(node_view(@iron_node), attacker(c), 18_309) == 1.0
    assert Tools.damage_multiplier(node_view(@relic_node), attacker(c), @pickaxe_spell) == 1.0
    assert Tools.damage_multiplier(%{entity_type: 0, creature_id: @iron_node}, attacker(c), @pickaxe_spell) == 1.0
  end

  test "a configured multiplier scales the pickaxe's pulse on an iron node", ctx do
    %{character: c} = ctx
    Application.put_env(:bezgelor_world, :gathering_tool_damage_multiplier, 4.0)
    equip_pickaxe(c)

    guid = EntityId.player(c.id)

    entity = %Entity{
      guid: guid,
      type: :player,
      name: c.name,
      level: 10,
      position: @position,
      rotation: {0.0, 0.0, 0.0},
      health: 600,
      max_health: 600
    }

    character = %{
      c
      | race: 1, level: 10, total_xp: 0, faction_id: 167, active_path: 0, world_id: ctx.world_id, world_zone_id: 0, title: 0
    }

    conn = spawn_link(fn -> Process.sleep(:infinity) end)
    :ok = Instance.enter(ctx.zone, entity, character, conn)

    {x, y, z} = @position
    send(ctx.pid, {:harvest_respawn, %{entity_type: 5, creature_id: @iron_node, position: [x, y, z], display_info: 27_356}})
    [%{entity: %{guid: node}}] = Enum.filter(Instance.creatures_in_range(ctx.zone, @position, 5.0), &(&1.entity.creature_id == @iron_node))
    :ok = Instance.update_creature(ctx.zone, node, fn c -> %{c | entity: %{c.entity | health: 10_000, max_health: 10_000}} end)

    Instance.cast_spell(ctx.zone, guid, %{spell4_id: @pickaxe_spell, target_id: node, client_cast_id: 1, user_initiated: false})

    health = fn -> Instance.get_creature(ctx.zone, node).entity.health end
    BezgelorWorld.TestHelpers.wait_until(fn -> health.() < 10_000 end, 3_000)

    # One pulse is 15% of the node's health before its armor (about 1,100 here); four times that
    # is far above what one unscaled pulse can do, a critical hit included.
    assert 10_000 - health.() > 2_500
  end
end
