defmodule BezgelorWorld.Quest.KillCredit do
  @moduledoc """
  Quest kill credit when a creature dies (NexusForever `UnitEntity.RewardKiller`).

  The one call site is where a creature's death is decided (today
  `CreatureManager.do_apply_spell_damage/4`). The players' zone instance applies
  the credit (`Zone.Instance` `{:quest_creature_killed, ...}`).

  NexusForever rewards every player on the creature's threat list. Creatures
  have no threat from spell damage yet, so the killing player is credited.
  """

  @doc """
  Credit `killers` (a player unit id or a list of them; other unit ids are
  ignored by the zone) with killing a creature of Creature2 id `creature_id`
  in world `world_id`.
  """
  @spec creature_killed(
          non_neg_integer() | [non_neg_integer()],
          non_neg_integer() | nil,
          non_neg_integer() | nil
        ) ::
          :ok
  def creature_killed(_killers, nil, _world_id), do: :ok
  def creature_killed(_killers, _creature_id, nil), do: :ok

  def creature_killed(killers, creature_id, world_id) do
    killers = List.wrap(killers)

    for pid <- zone_instances(world_id) do
      GenServer.cast(pid, {:quest_creature_killed, killers, creature_id})
    end

    :ok
  end

  # Every instance of the world (zone instances are registered as {world_id, instance_id}).
  defp zone_instances(world_id) do
    Registry.select(BezgelorWorld.ZoneRegistry, [
      {{{:"$1", :_}, :"$2", :_}, [{:==, :"$1", world_id}], [:"$2"]}
    ])
  rescue
    ArgumentError -> []
  end
end
