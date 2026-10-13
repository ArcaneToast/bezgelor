defmodule BezgelorPortalWeb.Races do
  @moduledoc """
  The playable races for the public `/features/races` page.

  Which classes each race may be comes from the client's CharacterCreation
  table (`BezgelorData`), the same rows the character-creation handler checks,
  so the page cannot drift from what the game offers. The descriptions and
  colours are presentation only.
  """

  alias BezgelorData.Store
  alias BezgelorPortal.GameData

  @exile 167
  @dominion 166

  # {race id, faction id} => presentation. Race 1 is both the Exile Human and
  # the Dominion Cassian (the table keys them by faction).
  @presentation [
    %{
      key: {1, @exile},
      name: "Human",
      emoji: "👤",
      text_class: "text-blue-400",
      box_class: "bg-blue-500/20",
      blurb:
        "Resilient and adaptable, Humans fled their homeworld and now seek a new beginning on Nexus."
    },
    %{
      key: {4, @exile},
      name: "Aurin",
      emoji: "🌿",
      text_class: "text-green-400",
      box_class: "bg-green-500/20",
      blurb:
        "Forest dwellers with a deep connection to nature, and fierce protectors of their new home."
    },
    %{
      key: {3, @exile},
      name: "Granok",
      emoji: "🪨",
      text_class: "text-orange-400",
      box_class: "bg-orange-500/20",
      blurb: "Living rock creatures who love nothing more than a good fight and a strong drink."
    },
    %{
      key: {16, @exile},
      name: "Mordesh",
      emoji: "💀",
      text_class: "text-purple-400",
      box_class: "bg-purple-500/20",
      blurb:
        "Once elegant scientists, now undead beings fighting off a degenerative disease. They seek a cure on Nexus."
    },
    %{
      key: {1, @dominion},
      name: "Cassian",
      emoji: "👑",
      text_class: "text-red-400",
      box_class: "bg-red-500/20",
      blurb:
        "The noble founders of the Dominion. Proud, sophisticated, and utterly convinced of their superiority."
    },
    %{
      key: {5, @dominion},
      name: "Draken",
      emoji: "🐲",
      text_class: "text-yellow-400",
      box_class: "bg-yellow-500/20",
      blurb:
        "Savage warriors from a brutal homeworld. The Draken live for the hunt and glory in battle."
    },
    %{
      key: {12, @dominion},
      name: "Mechari",
      emoji: "🤖",
      text_class: "text-cyan-400",
      box_class: "bg-cyan-500/20",
      blurb: "Sentient robots in the Dominion's service. Logical, efficient, and deadly."
    },
    %{
      key: {13, @dominion},
      name: "Chua",
      emoji: "🐹",
      text_class: "text-pink-400",
      box_class: "bg-pink-500/20",
      blurb:
        "Small, furry, and dangerously brilliant. The Chua are mad scientists who create wonderful and terrible inventions."
    }
  ]

  # Display order of the class ids of the client (there is no class 6).
  @class_order [1, 2, 3, 4, 5, 7]

  @doc "The Exile races, each with the names of the classes it can be."
  def exiles, do: races_of(@exile)

  @doc "The Dominion races, each with the names of the classes it can be."
  def dominion, do: races_of(@dominion)

  @doc "Every race on the page."
  def all, do: exiles() ++ dominion()

  @doc """
  The class ids each `{race_id, faction_id}` may be, from the enabled rows of
  the client's CharacterCreation table.
  """
  def class_ids_by_race do
    for row <- Store.get_all_character_creations(),
        field(row, :enabled) == true,
        field(row, :costumeOnly) != true,
        class_id = field(row, :classId),
        class_id in @class_order,
        reduce: %{} do
      acc ->
        key = {field(row, :raceId), field(row, :factionId)}
        Map.update(acc, key, MapSet.new([class_id]), &MapSet.put(&1, class_id))
    end
  end

  @doc "The names of the classes with the given ids, in display order."
  def class_names(class_ids) do
    for id <- @class_order, id in class_ids, do: GameData.class_name(id)
  end

  defp races_of(faction) do
    by_race = class_ids_by_race()

    for %{key: {_race, f} = key} = race <- @presentation, f == faction do
      ids = Map.get(by_race, key, MapSet.new())

      race
      |> Map.put(:class_ids, ids)
      |> Map.put(:classes, class_names(ids))
      |> Map.put(:all_classes?, MapSet.size(ids) == length(@class_order))
    end
  end

  defp field(row, key) do
    case Map.fetch(row, key) do
      {:ok, v} -> v
      :error -> Map.get(row, Atom.to_string(key))
    end
  end
end
