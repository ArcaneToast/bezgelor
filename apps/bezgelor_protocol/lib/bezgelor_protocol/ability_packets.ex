defmodule BezgelorProtocol.AbilityPackets do
  @moduledoc """
  A character's abilities and Limited Action Set, and the packets that give them
  to the client on world entry.

  Mirrors NexusForever `SpellManager`:

    * Abilities (`GrantSpells`): every SpellLevel entry for the class at or below
      the character's level without a prerequisite, plus the Class table's innate
      active/passive, primary attack and unarmed attack spells, plus the active
      path's level reward spells up to its path level (`PathManager.GrantPathReward`,
      `BezgelorProtocol.PathPackets`). Each is identified by its Spell4Base id
      (Spell4.base_spell_id), at tier 1.
    * Default action set (`ClientCharacterCreateHandler`): the class's level-1
      SpellLevel abilities in LAS slots 0, 1, 2, ...
    * `SendInitialPackets`: one ServerItemAdd per ability (Ability inventory
      location, Spell4Base id as the item id), ServerAbilityBook,
      ServerAbilityPoints, a ServerActionSet and ServerAmpList per spec, and
      ServerCooldownList. Sent right after ServerPlayerCreate.

  Mounts are spells too (NexusForever UnlockMount: `SpellManager.AddSpell` of
  the mount spell's Spell4Base): the character's unlocked mount spells
  (`BezgelorDb.Collections`, by Spell4 id) get ability items and book entries
  like its abilities, so the client's mount list (CollectiblesLib.GetMountList,
  whose bIsKnown is the book entry's) shows them and the mount button casts
  them by their Ability slot. Their items sit at Ability slots 256+ (the bag
  holds 512, NexusForever InventoryLocation.Ability) so that abilities granted
  on level up keep the slots after the class's.

  Action sets are saved when the player edits them (`BezgelorDb.ActionSets`,
  ClientRequestActionSetChanges); unsaved specs get the default (spec 0) or
  nothing.
  """

  alias BezgelorData.Store
  alias BezgelorProtocol.PacketWriter

  alias BezgelorProtocol.Packets.World.{
    ServerAbilityBook,
    ServerAbilityPoints,
    ServerActionSet,
    ServerAmpList,
    ServerCooldownList,
    ServerItemAdd
  }

  @max_action_sets 4
  @max_tier_points 42
  # Spell4SpellTypes id for class abilities (one ability-book entry per spec).
  @spell_type_class_ability 5
  # Ability items are client-side spellbook entries, not database items; keep their
  # guids far above database item ids.
  @ability_item_guid_base 0x7000_0000_0000
  # First Ability slot of the mount spells' items, and of the vanity pet spells'.
  @mount_slot_base 256
  @pet_slot_base 384

  @class_spell_fields [
    :spell4IdInnateAbilityActive00,
    :spell4IdInnateAbilityActive01,
    :spell4IdInnateAbilityActive02,
    :spell4IdInnateAbilityPassive00,
    :spell4IdInnateAbilityPassive01,
    :spell4IdInnateAbilityPassive02,
    :spell4IdAttackPrimary00,
    :spell4IdAttackPrimary01,
    :spell4IdAttackUnarmed00,
    :spell4IdAttackUnarmed01
  ]

  @doc "Spell4Base ids the character knows, in grant order."
  @spec abilities(map()) :: [non_neg_integer()]
  def abilities(%{class: class_id} = character) do
    level = Map.get(character, :level) || 1

    from_levels =
      for entry <- Store.get_class_spell_levels(class_id),
          entry.characterLevel <= level,
          entry.prerequisiteId == 0,
          base = spell4_base_id(entry.spell4Id),
          do: base

    from_class =
      case Store.get_class(class_id) do
        {:ok, class} ->
          for field <- @class_spell_fields,
              spell4_id = Map.get(class, field, 0),
              spell4_id > 0,
              base = spell4_base_id(spell4_id),
              do: base

        :error ->
          []
      end

    from_path =
      for spell4_id <- BezgelorProtocol.PathPackets.ability_spells(character),
          base = spell4_base_id(spell4_id),
          do: base

    Enum.uniq(from_levels ++ from_class ++ from_path)
  end

  @doc """
  Spell4Base ids of the character's unlocked mount spells, in unlock order
  (their Ability slots are #{@mount_slot_base}, #{@mount_slot_base + 1}, ...).
  """
  @spec mount_abilities(map()) :: [non_neg_integer()]
  def mount_abilities(character) do
    character
    |> unlocked_mount_spells()
    |> Enum.map(&spell4_base_id/1)
    |> Enum.reject(&is_nil/1)
    |> Enum.uniq()
  end

  defp unlocked_mount_spells(%{id: id}) when is_integer(id) do
    BezgelorDb.Collections.get_character_mounts(id)
  rescue
    _ -> []
  catch
    :exit, _ -> []
  end

  defp unlocked_mount_spells(_character), do: []

  @doc "The Ability slot of a mount spell's item (`index` in mount_abilities/1)."
  @spec mount_slot(non_neg_integer()) :: non_neg_integer()
  def mount_slot(index), do: @mount_slot_base + index

  @doc """
  Spell4Base ids of the character's unlocked vanity pet spells, in unlock order.
  Like mounts, a vanity pet is a spell (NexusForever UnlockVanityPet:
  `SpellManager.AddSpell`): it gets an ability item and a book entry so the
  client's pet list (CollectiblesLib.GetVanityPetList) shows it as known. Their
  items sit at Ability slots #{@pet_slot_base}+.
  """
  @spec pet_abilities(map()) :: [non_neg_integer()]
  def pet_abilities(character) do
    character
    |> unlocked_pet_spells()
    |> Enum.map(&spell4_base_id/1)
    |> Enum.reject(&is_nil/1)
    |> Enum.uniq()
  end

  defp unlocked_pet_spells(%{id: id}) when is_integer(id) do
    BezgelorDb.Collections.get_character_pets(id)
  rescue
    _ -> []
  catch
    :exit, _ -> []
  end

  defp unlocked_pet_spells(_character), do: []

  @doc "The Ability slot of a vanity pet spell's item (`index` in pet_abilities/1)."
  @spec pet_slot(non_neg_integer()) :: non_neg_integer()
  def pet_slot(index), do: @pet_slot_base + index

  @doc """
  Packets for a vanity pet spell the character just unlocked (NexusForever
  HandleEffectUnlockVanityPet: AddSpell - its ability item, ServerSpellUpdate -
  then the unlock message; NexusForever sends ServerUnlockMount there, the
  client's ServerUnlockVanityPet is the right one). `index` is its place among
  the character's pet abilities.
  """
  @spec pet_unlock_packets(map(), non_neg_integer(), non_neg_integer()) :: [{atom(), binary()}]
  def pet_unlock_packets(character, spell4_id, index) do
    case spell4_base_id(spell4_id) do
      nil ->
        []

      base ->
        [
          encode(pet_item(character, base, index)),
          encode(%BezgelorProtocol.Packets.World.ServerSpellUpdate{
            spell4_base_id: base,
            tier_index: 1,
            activated: true
          }),
          encode(%BezgelorProtocol.Packets.World.ServerUnlockVanityPet{spell4_id: spell4_id})
        ]
    end
  end

  defp pet_item(character, base, index) do
    %ServerItemAdd{
      guid: @ability_item_guid_base + character.id * 1_000 + pet_slot(index),
      item_id: base,
      location: :ability,
      bag_index: pet_slot(index),
      stack_count: 1,
      durability: 0.0
    }
  end

  @doc "The mount abilities' first Ability slot."
  def mount_slot_base, do: @mount_slot_base

  @doc """
  Packets for a mount spell the character just unlocked (NexusForever
  HandleEffectUnlockMount: AddSpell - its ability item, ServerSpellUpdate -
  then ServerUnlockMount). `index` is its place among the character's mount
  abilities.
  """
  @spec mount_unlock_packets(map(), non_neg_integer(), non_neg_integer()) :: [{atom(), binary()}]
  def mount_unlock_packets(character, spell4_id, index) do
    case spell4_base_id(spell4_id) do
      nil ->
        []

      base ->
        [
          encode(mount_item(character, base, index)),
          encode(%BezgelorProtocol.Packets.World.ServerSpellUpdate{
            spell4_base_id: base,
            tier_index: 1,
            activated: true
          }),
          encode(%BezgelorProtocol.Packets.World.ServerUnlockMount{spell4_id: spell4_id})
        ]
    end
  end

  defp mount_item(character, base, index) do
    %ServerItemAdd{
      guid: @ability_item_guid_base + character.id * 1_000 + mount_slot(index),
      item_id: base,
      location: :ability,
      bag_index: mount_slot(index),
      stack_count: 1,
      durability: 0.0
    }
  end

  @doc "Default LAS for spec 0: the class's level-1 abilities in slots 0, 1, 2, ..."
  @spec default_action_set(map()) :: %{non_neg_integer() => non_neg_integer()}
  def default_action_set(%{class: class_id}) do
    class_id
    |> Store.get_class_spell_levels()
    |> Enum.filter(&(&1.characterLevel == 1))
    |> Enum.map(&spell4_base_id(&1.spell4Id))
    |> Enum.reject(&is_nil/1)
    |> Enum.uniq()
    |> Enum.with_index()
    |> Map.new(fn {base, slot} -> {slot, base} end)
  end

  @doc """
  The character's action set for a spec: saved, else the default for spec 0
  (empty for the others). Only known abilities are kept.
  """
  @spec action_set(map(), non_neg_integer()) :: %{non_neg_integer() => non_neg_integer()}
  def action_set(character, spec) do
    case Map.get(saved_action_sets(character), spec) do
      nil -> if spec == 0, do: default_action_set(character), else: %{}
      slots ->
        known = abilities(character)
        Map.filter(slots, fn {_slot, base} -> base in known end)
    end
  end

  defp saved_action_sets(%{id: id}) when is_integer(id) do
    BezgelorDb.ActionSets.get(id)
  rescue
    _ -> %{}
  catch
    :exit, _ -> %{}
  end

  defp saved_action_sets(_character), do: %{}

  @doc """
  Encoded `{opcode, payload}` packets to send after ServerPlayerCreate.
  `cooldowns` (`%{spell4_id => remaining_ms}`) go in ServerCooldownList
  (NexusForever SpellManager.SendInitialPackets; after a teleport, the
  cooldowns carried over).
  """
  @spec initial_packets(map(), map()) :: [{atom(), binary()}]
  def initial_packets(character, cooldowns \\ %{}) do
    abilities = abilities(character)

    item_packets =
      abilities
      |> Enum.with_index()
      |> Enum.map(fn {base, index} ->
        encode(%ServerItemAdd{
          guid: @ability_item_guid_base + character.id * 1_000 + index,
          item_id: base,
          location: :ability,
          bag_index: index,
          stack_count: 1,
          durability: 0.0
        })
      end)

    mounts = mount_abilities(character)

    mount_items =
      mounts
      |> Enum.with_index()
      |> Enum.map(fn {base, index} -> encode(mount_item(character, base, index)) end)

    pets = pet_abilities(character)

    pet_items =
      pets
      |> Enum.with_index()
      |> Enum.map(fn {base, index} -> encode(pet_item(character, base, index)) end)

    book = encode(%ServerAbilityBook{spells: Enum.flat_map(abilities ++ mounts ++ pets, &book_entries/1)})

    points =
      encode(%ServerAbilityPoints{
        ability_points: @max_tier_points,
        total_ability_points: @max_tier_points
      })

    action_sets =
      for spec <- 0..(@max_action_sets - 1) do
        encode(%ServerActionSet{
          spec_index: spec,
          unlocked: 1,
          spells: action_set(character, spec)
        })
      end

    amps = for spec <- 0..(@max_action_sets - 1), do: encode(%ServerAmpList{spec_index: spec})

    running =
      for {spell4_id, ms} <- Enum.sort(cooldowns),
          ms > 0,
          do: %{spell_id: spell4_id, time_remaining_ms: ms}

    cooldown_list = %ServerCooldownList{cooldowns: running}

    item_packets ++
      mount_items ++ pet_items ++ [book, points] ++ action_sets ++ amps ++ [encode(cooldown_list)]
  end

  @doc """
  Packets for the abilities a character gains on reaching its current level
  from `old_level` (NexusForever `SpellManager.GrantSpells` on level up, which
  `AddSpell`s each new one: its ability item via `Inventory.SpellCreate`, then
  ServerSpellUpdate). New ability items take the Ability slots after those
  sent at entry. Returns the new Spell4Base ids and the encoded packets.
  """
  @spec level_up_packets(map(), pos_integer()) :: {[non_neg_integer()], [{atom(), binary()}]}
  def level_up_packets(character, old_level) do
    before = abilities(%{character | level: old_level})
    new = abilities(character) -- before
    {new, added_packets(character, length(before), new)}
  end

  @doc """
  Packets that add abilities to a character's spell book in play (NexusForever
  `SpellManager.AddSpell`): per Spell4Base id its ability item at the next
  Ability slots from `first_index` (the length of the ability list the client
  has), then ServerSpellUpdate.
  """
  @spec added_packets(map(), non_neg_integer(), [non_neg_integer()]) :: [{atom(), binary()}]
  def added_packets(character, first_index, bases) do
    bases
    |> Enum.with_index(first_index)
    |> Enum.flat_map(fn {base, index} ->
      [
        encode(%ServerItemAdd{
          guid: @ability_item_guid_base + character.id * 1_000 + index,
          item_id: base,
          location: :ability,
          bag_index: index,
          stack_count: 1,
          durability: 0.0
        }),
        encode(%BezgelorProtocol.Packets.World.ServerSpellUpdate{
          spell4_base_id: base,
          tier_index: 1,
          activated: true
        })
      ]
    end)
  end

  @doc "The Spell4Base id of a Spell4 id (nil when unknown)."
  @spec spell4_base(non_neg_integer()) :: non_neg_integer() | nil
  def spell4_base(spell4_id), do: spell4_base_id(spell4_id)

  # Class abilities appear once per spec, everything else once.
  defp book_entries(base) do
    specs =
      case Store.get_spell4_base(base) do
        {:ok, %{spell4SpellTypesIdSpellType: @spell_type_class_ability}} ->
          0..(@max_action_sets - 1)

        _ ->
          0..0
      end

    for spec <- specs, do: %{spell4_base_id: base, tier: 1, spec_index: spec}
  end

  defp spell4_base_id(spell4_id) do
    case Store.get(:spells, spell4_id) do
      {:ok, %{base_spell_id: base}} when is_integer(base) and base > 0 -> base
      _ -> nil
    end
  end

  defp encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    {module.opcode(), PacketWriter.to_binary(writer)}
  end
end
