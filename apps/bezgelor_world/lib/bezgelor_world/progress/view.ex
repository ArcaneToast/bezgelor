defmodule BezgelorWorld.Progress.View do
  @moduledoc """
  A character's achievements, titles and reputation as the admin portal shows
  them: names from the client text table next to the stored numbers. Read-only;
  changes go through `BezgelorWorld.Progress.command/2`.
  """

  alias BezgelorData.{AchievementIndex, AchievementTypes, Store}
  alias BezgelorWorld.Progress.{Achievements, Engine, Reputation, Titles}

  @type achievement_row :: %{
          id: non_neg_integer(),
          name: String.t(),
          description: String.t(),
          category: String.t(),
          type_id: non_neg_integer(),
          points: non_neg_integer(),
          title_id: non_neg_integer(),
          status: :complete | :in_progress | :none,
          have: non_neg_integer(),
          need: non_neg_integer(),
          completed_at: DateTime.t() | nil,
          tracked?: boolean(),
          guild?: boolean()
        }

  @doc "Totals for a state: completed achievements, points, in progress."
  @spec achievement_summary(Engine.t()) :: map()
  def achievement_summary(%{achievements: achievements}) do
    done = Achievements.completed_ids(achievements)

    %{
      completed: length(done),
      points: Achievements.points(achievements),
      in_progress: map_size(achievements.rows) - length(done)
    }
  end

  @doc """
  Achievements for the portal: the character's own (complete or in progress)
  when `query` is empty; otherwise every player achievement whose id, title,
  description or category contains `query`. At most `limit`.
  """
  @spec achievements(Engine.t(), String.t(), keyword()) :: [achievement_row()]
  def achievements(state, query \\ "", opts \\ []) do
    limit = Keyword.get(opts, :limit, 50)
    query = query |> to_string() |> String.trim() |> String.downcase()

    candidates =
      if query == "" do
        state.achievements.rows
        |> Map.keys()
        |> Enum.flat_map(fn id ->
          case Store.get_achievement(id) do
            {:ok, a} -> [a]
            :error -> []
          end
        end)
      else
        Store.list(:achievements)
      end

    candidates
    |> Enum.filter(&matches?(&1, query))
    |> Enum.sort_by(&{status_order(stored_status(state, &1.id)), &1.id})
    |> Enum.take(limit)
    |> Enum.map(&row(state, &1))
  end

  # (Matching and ordering use only the cheap facts; the full row, with its
  # checklist, is built for the page shown.)
  defp stored_status(state, id) do
    case Map.get(state.achievements.rows, id) do
      %{completed_at: %DateTime{}} -> :complete
      nil -> :none
      _ -> :in_progress
    end
  end

  defp status_order(:in_progress), do: 0
  defp status_order(:complete), do: 1
  defp status_order(:none), do: 2

  defp matches?(_a, ""), do: true

  defp matches?(a, query) do
    to_string(a.id) == query or
      Enum.any?(
        [text(a.localizedTextIdTitle, ""), text(a.localizedTextIdDesc, ""), category_name(a.achievementCategoryId)],
        &String.contains?(String.downcase(&1), query)
      )
  end

  defp row(state, a) do
    stored = Map.get(state.achievements.rows, a.id)
    definition = AchievementIndex.definition(a.id) || AchievementIndex.definition_for_row(a)
    {have, need} = Achievements.progress_of(stored, definition)

    %{
      id: a.id,
      name: text(a.localizedTextIdTitle, "Achievement #{a.id}"),
      description: text(a.localizedTextIdDesc, ""),
      category: category_name(a.achievementCategoryId),
      type_id: a.achievementTypeId,
      points: AchievementTypes.points_for_enum(a.achievementPointEnum),
      title_id: a.characterTitleId,
      status:
        cond do
          stored && stored.completed_at -> :complete
          stored -> :in_progress
          true -> :none
        end,
      have: have,
      need: need,
      completed_at: stored && stored.completed_at,
      tracked?: AchievementTypes.implemented?(a.achievementTypeId) and Bitwise.band(a.flags, 4) == 0,
      guild?: Bitwise.band(a.flags, 4) != 0
    }
  end

  defp category_name(0), do: ""

  defp category_name(id) do
    case Store.get_achievement_category(id) do
      {:ok, c} -> text(c.localizedTextId, "")
      :error -> ""
    end
  end

  # ---------------------------------------------------------------------------

  @type title_row :: %{
          id: non_neg_integer(),
          name: String.t(),
          category: String.t(),
          owned?: boolean(),
          revoked?: boolean(),
          active?: boolean(),
          time_remaining: non_neg_integer(),
          lifetime: non_neg_integer()
        }

  @doc """
  Titles for the portal: the character's own (including revoked) when `query`
  is empty, else every CharacterTitle whose id, name or category contains it.
  """
  @spec titles(Engine.t(), String.t(), keyword()) :: [title_row()]
  def titles(state, query \\ "", opts \\ []) do
    limit = Keyword.get(opts, :limit, 60)
    query = query |> to_string() |> String.trim() |> String.downcase()

    entries =
      if query == "" do
        for id <- Map.keys(state.titles.titles), {:ok, e} <- [Store.get_character_title(id)], do: e
      else
        Store.list_character_titles()
      end

    entries
    |> Enum.map(&title_row(state, &1))
    |> Enum.filter(fn r ->
      query == "" or to_string(r.id) == query or String.contains?(String.downcase(r.name), query) or
        String.contains?(String.downcase(r.category), query)
    end)
    |> Enum.sort_by(&{not &1.owned?, &1.id})
    |> Enum.take(limit)
  end

  defp title_row(state, e) do
    owned = Map.get(state.titles.titles, e.id)

    %{
      id: e.id,
      name: title_name(e),
      category:
        case Store.get_character_title_category(e.characterTitleCategoryId) do
          {:ok, c} -> text(c.localizedTextId, "")
          :error -> ""
        end,
      owned?: match?(%{revoked: false}, owned),
      revoked?: match?(%{revoked: true}, owned),
      active?: state.titles.active == e.id,
      time_remaining: (owned && owned.time_remaining) || 0,
      lifetime: e.lifeTimeSeconds
    }
  end

  @doc "A title's display name: the text with the `$(self.name)` style markup removed."
  @spec title_name(map()) :: String.t()
  def title_name(entry) do
    name = text(entry.localizedTextIdTitle, "Title #{entry.id}")

    name
    |> String.replace(~r/\$\?g\/[^\/]*\/[^\/]*\/([^\/\s]*)/, "\\1")
    |> String.replace(~r/\$\(self\.name\)/, "")
    |> String.trim()
    |> case do
      "" -> "Title #{entry.id}"
      other -> other
    end
  end

  @doc "How many titles the character owns."
  @spec owned_titles(Engine.t()) :: non_neg_integer()
  def owned_titles(state), do: Titles.owned_count(state.titles)

  # ---------------------------------------------------------------------------

  @type reputation_row :: %{
          faction_id: non_neg_integer(),
          name: String.t(),
          parent: String.t(),
          amount: float(),
          level: 0..10,
          level_name: String.t(),
          min: float(),
          max: float(),
          tracked?: boolean()
        }

  @doc """
  The character's reputation per faction (those with an amount), strongest
  first; with `query`, every faction that appears in the reputation window
  matching the id or name instead (so one can be given a first value).
  """
  @spec reputations(Engine.t(), String.t(), keyword()) :: [reputation_row()]
  def reputations(state, query \\ "", opts \\ []) do
    limit = Keyword.get(opts, :limit, 60)
    query = query |> to_string() |> String.trim() |> String.downcase()

    ids =
      if query == "" do
        Map.keys(state.reputation)
      else
        for f <- Store.list_factions2(), Reputation.reputation_faction?(f.id), do: f.id
      end

    ids
    |> Enum.map(&reputation_row(state, &1))
    |> Enum.filter(fn r ->
      query == "" or to_string(r.faction_id) == query or String.contains?(String.downcase(r.name), query) or
        String.contains?(String.downcase(r.parent), query)
    end)
    |> Enum.sort_by(&{-&1.amount, &1.faction_id})
    |> Enum.take(limit)
  end

  defp reputation_row(state, faction_id) do
    amount = Map.get(state.reputation, faction_id, 0.0)
    standing = Reputation.standing(amount)

    parent =
      case Store.get_faction2(faction_id) do
        {:ok, %{faction2IdParent: p}} when p != 0 -> Reputation.name(p)
        _ -> ""
      end

    %{
      faction_id: faction_id,
      name: Reputation.name(faction_id),
      parent: parent,
      amount: amount,
      level: standing.level,
      level_name: standing.name,
      min: standing.min,
      max: standing.max,
      tracked?: Reputation.tracked?(faction_id)
    }
  end

  # The client's text for an id (nil-safe).
  defp text(0, default), do: default
  defp text(nil, default), do: default

  defp text(id, default) do
    case BezgelorData.get_text(id) do
      {:ok, ""} -> default
      {:ok, text} -> text
      :error -> default
    end
  end
end
