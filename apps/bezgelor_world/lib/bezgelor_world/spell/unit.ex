defmodule BezgelorWorld.Spell.Unit do
  @moduledoc """
  Snapshot of a unit as the spell pipeline sees it: identity, placement, faction,
  vitals and properties. Built from a player entity or a CreatureManager creature.

      %{guid, type: :player | :creature, entity_type, position, rotation, hit_radius,
        faction, level, health, max_health, shield, max_shield, properties, alive?,
        abilities, action_set, vitals, auras, aura_stacks, class}

  `abilities` (known) and `action_set` (Limited Action Set) are Spell4Base ids,
  and `amps` the augment Spell4 ids of the AMPs taken, for prerequisites
  (`BezgelorWorld.Spell.Prerequisite`); empty for creatures.
  `vitals` are class resources (`BezgelorWorld.Spell.Vital`), `auras` the
  Spell4 ids the unit is under, `aura_stacks` the stack count of each
  (`%{spell4_id => stacks}`, from the aura container; SpellStack
  prerequisites), `class` a player's class
  id (nil for creatures; resolves class-specific vitals).

  `entity_type` is NexusForever's EntityType (0 NonPlayer, 20 Player, ...).
  """

  alias BezgelorData.Store
  alias BezgelorProtocol.Packets.World.ServerEntityCreate
  alias BezgelorWorld.Spell.{Auras, PlayerProperties}

  @entity_type_non_player 0
  @entity_type_ai_turret 13
  @entity_type_harvest 5
  @entity_type_player 20

  # NexusForever UnitEntity.HitRadius default.
  @default_hit_radius 1.0

  @doc """
  A player's unit from its zone entity and character record. `properties`
  defaults to the base properties for the character's class and level (the
  zone passes `PlayerProperties.for_character/1`, which adds equipment).
  `spells` may give the player's `:abilities` and `:action_set`, `vitals` its
  class resources.
  """
  @spec from_player(map(), map() | nil, map() | nil, map(), map()) :: map()
  def from_player(entity, character, properties \\ nil, spells \\ %{}, vitals \\ %{}) do
    character = character || %{}
    level = entity.level || Map.get(character, :level) || 1

    properties =
      (properties || PlayerProperties.base(Map.get(character, :class), level))
      |> Map.merge(Map.get(entity, :properties) || %{})

    %{
      guid: entity.guid,
      type: :player,
      entity_type: @entity_type_player,
      position: entity.position,
      rotation: entity.rotation,
      hit_radius: @default_hit_radius,
      faction: Map.get(character, :faction_id) || 166,
      # Faction2 id -> reputation amount (the client asks it before the faction rows).
      reputation: BezgelorWorld.Progress.ReputationCache.get(Map.get(character, :id)),
      level: level,
      health: entity.health || 0,
      max_health: entity.max_health || entity.health || 0,
      shield: 0,
      max_shield: 0,
      properties: properties,
      alive?: (entity.health || 0) > 0,
      abilities: Map.get(spells, :abilities, []),
      action_set: Map.get(spells, :action_set, []),
      # The augment spells of the AMPs taken (Prerequisite "Unknown50" AMP gates)
      amps: Map.get(spells, :amps, []),
      vitals: vitals,
      auras: [],
      aura_stacks: %{},
      class: Map.get(character, :class)
    }
  end

  @doc "A creature's unit from its CreatureManager state."
  @spec from_creature(map()) :: map()
  def from_creature(%{entity: entity} = creature_state) do
    spawn_def = Map.get(creature_state, :spawn_def) || %{}
    {faction, _} = ServerEntityCreate.creature_factions(creature_state)
    ai = Map.get(creature_state, :ai)

    %{
      guid: entity.guid,
      type: :creature,
      entity_type: spawn_def[:entity_type] || @entity_type_non_player,
      position: entity.position,
      rotation: entity.rotation,
      hit_radius: hit_radius(entity.creature_id),
      creature_id: entity.creature_id,
      # A vendor spawn (the designed service-NPC protection, Faction.units_hostile?/2).
      vendor?: spawn_def[:vendor] == true,
      # A quest scene's prop (a projection, the dead): never attackable (Zone.SceneProps).
      scene_prop?: spawn_def[:scene_prop] == true,
      faction: faction,
      level: entity.level || 1,
      health: entity.health || 0,
      max_health: entity.max_health || entity.health || 0,
      shield: 0,
      max_shield: 0,
      properties:
        entity
        |> creature_properties()
        |> BezgelorWorld.Spell.PropertyModifiers.apply(
          creature_state |> Map.get(:auras, %{}) |> Map.values(),
          entity.level || 1,
          &Store.unit_property_default/1
        ),
      creature_difficulty: creature_field(entity.creature_id, :difficulty_id),
      alive?: (entity.health || 0) > 0 and not (ai && ai.state == :dead),
      # Leashed and running home: immune to everything (Spell.Caster).
      evading?: (ai && ai.state == :evade) || false,
      abilities: [],
      action_set: [],
      vitals: %{},
      # Spell4 ids of the lasting effects on it (UnderSpell prerequisites).
      auras: creature_state |> Map.get(:auras, %{}) |> Map.values() |> Enum.map(& &1.spell4_id),
      # Stack counts per Spell4 (SpellStack prerequisites, Prerequisite type 59).
      aura_stacks: Auras.stack_counts(Map.get(creature_state, :auras, %{})),
      # A creature script's opt-in: its spells' delayed Proxy effects land after their delay (Spell.Caster).
      delay_proxies: get_in(creature_state, [Access.key(:script_flags, %{}), :delay_proxies]) == true,
      # Crowd-control states it is under (Vulnerability: DamageCalculator).
      cc_states: creature_state |> Map.get(:auras, %{}) |> BezgelorWorld.Spell.Auras.cc_states(),
      # A class pet's owner (Zone.Pets; Zone.Duels counts pets for their owners).
      owner_guid: get_in(spawn_def, [:pet, :owner]),
      # Base interrupt armor (spawn stat 21, see Zone.Creatures) plus auras'.
      interrupt_armor:
        (Map.get(creature_state, :interrupt_armor) || spawn_stat(spawn_def, 21)) +
          BezgelorWorld.Spell.Auras.interrupt_armor(Map.get(creature_state, :auras, %{})),
      class: nil
    }
  end

  defp spawn_stat(spawn_def, stat) do
    Enum.find_value(spawn_def[:stat_overrides] || [], 0, fn
      %{stat_id: ^stat, value: v} when is_number(v) and v != 0 -> trunc(v)
      _ -> nil
    end)
  end

  @doc """
  NexusForever `IsValidAttackTarget`: players and non-player creatures, and
  (beyond NexusForever, whose AiTurretEntity is not a unit) AI turrets: Quest2
  kill objectives name Creature2 rows of CreationTypeEnum 13 (the New Player
  Experience's Sim-Turrets 73494/74862, objectives 21288/21316 "Interrupt the
  Sim-Turret ... then destroy it"), and the Sim-Turret casts an interruptible
  spell (85469 "Charging - Dominion Turret"). Quest kill objectives also name
  harvest nodes the quest wants destroyed (A Fiery Escape's Fallen Trees
  30799/30798/30796, GatherResource type 21: retail's patch note tells players
  to attack the Fallen Trees, and Creature2OverrideProperties gives them 200
  health), so a HarvestUnit is attackable too. Doors and the like can't be
  attacked, nor can a quest scene's props (designed,
  `BezgelorWorld.Zone.SceneProps`: the Skywatch hologram, the dead of a scene).
  """
  @spec attackable?(map()) :: boolean()
  def attackable?(%{scene_prop?: true}), do: false

  def attackable?(%{entity_type: type}),
    do: type in [@entity_type_non_player, @entity_type_ai_turret, @entity_type_harvest, @entity_type_player]

  # Client-side defaults for the creature's level (CreatureLevel x multipliers).
  defp creature_properties(%{creature_id: id, level: level} = entity) when is_integer(id) do
    id
    |> BezgelorWorld.CreatureProperties.properties(level || 1)
    |> Map.merge(Map.get(entity, :properties) || %{})
  end

  defp creature_properties(entity), do: Map.get(entity, :properties) || %{}

  defp creature_field(nil, _field), do: nil

  defp creature_field(creature_id, field) do
    case Store.get(:creatures, creature_id) do
      {:ok, creature} -> Map.get(creature, field)
      :error -> nil
    end
  end

  # NexusForever InitialiseHitRadius: Creature2ModelInfo.hitRadius x Creature2.modelScale.
  defp hit_radius(nil), do: @default_hit_radius

  defp hit_radius(creature_id) do
    with {:ok, creature} <- Store.get(:creatures, creature_id),
         model_info when is_integer(model_info) and model_info > 0 <-
           Map.get(creature, :model_info_id),
         radius when is_float(radius) <- Store.get_model_hit_radius(model_info) do
      radius * ((Map.get(creature, :model_scale) || 1.0) / 1)
    else
      _ -> @default_hit_radius
    end
  end
end
