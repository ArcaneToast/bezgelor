defmodule BezgelorDb.Titles do
  @moduledoc """
  Persistence for a character's titles (NexusForever `CharacterTitleModel`)
  and the active title (`characters.title`).

  Rules (what grants a title, which may be active) are in
  `BezgelorWorld.Progress.Titles`; this module only stores rows. Writes are
  upserts, so a retried write is harmless.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.{Character, CharacterTitle}

  @doc "All of a character's title rows (including revoked ones), by title id."
  @spec list(integer()) :: [CharacterTitle.t()]
  def list(character_id) do
    CharacterTitle
    |> where([t], t.character_id == ^character_id)
    |> order_by([t], t.title_id)
    |> Repo.all()
  end

  @doc "Save a title row: `%{title_id, time_remaining, revoked}`."
  @spec save(integer(), map()) :: :ok
  def save(character_id, %{title_id: title_id} = title) do
    now = DateTime.utc_now() |> DateTime.truncate(:second)

    Repo.insert_all(
      CharacterTitle,
      [
        %{
          character_id: character_id,
          title_id: title_id,
          time_remaining: Map.get(title, :time_remaining, 0),
          revoked: Map.get(title, :revoked, false),
          inserted_at: now,
          updated_at: now
        }
      ],
      on_conflict: {:replace, [:time_remaining, :revoked, :updated_at]},
      conflict_target: [:character_id, :title_id]
    )

    :ok
  end

  @doc "Save several title rows."
  @spec save_all(integer(), [map()]) :: :ok
  def save_all(character_id, titles) do
    Enum.each(titles, &save(character_id, &1))
  end

  @doc "Remove a title row altogether (admin)."
  @spec delete(integer(), integer()) :: non_neg_integer()
  def delete(character_id, title_id) do
    {count, _} =
      CharacterTitle
      |> where([t], t.character_id == ^character_id and t.title_id == ^title_id)
      |> Repo.delete_all()

    count
  end

  @doc "Store the active title (0 for none)."
  @spec set_active(integer(), integer()) :: :ok
  def set_active(character_id, title_id) do
    Character
    |> where([c], c.id == ^character_id)
    |> Repo.update_all(set: [title: title_id])

    :ok
  end

  @doc "The stored active title (0 for none)."
  @spec active(integer()) :: integer()
  def active(character_id) do
    Character
    |> where([c], c.id == ^character_id)
    |> select([c], c.title)
    |> Repo.one()
    |> Kernel.||(0)
  end
end
