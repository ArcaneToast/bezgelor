defmodule BezgelorDb.Lore do
  @moduledoc """
  Persistence for a character's lore and exploration: datacubes and journals
  (NexusForever `character_datacube`), Galactic Archive articles, revealed zone
  map hex groups (`character_zonemap_hexgroup`) and the tutorials the server
  sent. The rules are in `BezgelorWorld.Lore.*`; this module only stores rows.

  Every write is an upsert of the absolute value (or an insert that ignores a
  duplicate), so a retried write is harmless.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.{CharacterArchiveArticle, CharacterDatacube, CharacterTutorial, CharacterZoneMapHexGroup}

  defp now, do: DateTime.utc_now() |> DateTime.truncate(:second)

  # -- datacubes -----------------------------------------------------------------

  @doc "A character's datacubes and volumes: `[%{kind, datacube_id, progress}]` (kind 0 datacube, 2 volume)."
  @spec list_datacubes(integer()) :: [map()]
  def list_datacubes(character_id) do
    CharacterDatacube
    |> where([d], d.character_id == ^character_id)
    |> order_by([d], [d.kind, d.datacube_id])
    |> select([d], %{kind: d.kind, datacube_id: d.datacube_id, progress: d.progress})
    |> Repo.all()
  end

  @doc "Store a datacube's (or volume's) progress."
  @spec save_datacube(integer(), 0 | 2, integer(), integer()) :: :ok
  def save_datacube(character_id, kind, datacube_id, progress) do
    t = now()

    Repo.insert_all(
      CharacterDatacube,
      [%{character_id: character_id, kind: kind, datacube_id: datacube_id, progress: progress, inserted_at: t, updated_at: t}],
      on_conflict: {:replace, [:progress, :updated_at]},
      conflict_target: [:character_id, :kind, :datacube_id]
    )

    :ok
  end

  @doc "Forget a datacube (admin revoke). Returns the rows removed."
  @spec delete_datacube(integer(), 0 | 2, integer()) :: non_neg_integer()
  def delete_datacube(character_id, kind, datacube_id) do
    {count, _} =
      CharacterDatacube
      |> where([d], d.character_id == ^character_id and d.kind == ^kind and d.datacube_id == ^datacube_id)
      |> Repo.delete_all()

    count
  end

  # -- Galactic Archive ------------------------------------------------------------

  @doc "A character's archive articles: `[%{article_id, unlocked_flags, viewed_flags}]`."
  @spec list_archive(integer()) :: [map()]
  def list_archive(character_id) do
    CharacterArchiveArticle
    |> where([a], a.character_id == ^character_id)
    |> order_by([a], a.article_id)
    |> select([a], %{article_id: a.article_id, unlocked_flags: a.unlocked_flags, viewed_flags: a.viewed_flags})
    |> Repo.all()
  end

  @doc "Store an article's flag words."
  @spec save_archive(integer(), integer(), integer(), integer()) :: :ok
  def save_archive(character_id, article_id, unlocked_flags, viewed_flags) do
    t = now()

    Repo.insert_all(
      CharacterArchiveArticle,
      [
        %{
          character_id: character_id,
          article_id: article_id,
          unlocked_flags: unlocked_flags,
          viewed_flags: viewed_flags,
          inserted_at: t,
          updated_at: t
        }
      ],
      on_conflict: {:replace, [:unlocked_flags, :viewed_flags, :updated_at]},
      conflict_target: [:character_id, :article_id]
    )

    :ok
  end

  @doc "Forget an article."
  @spec delete_archive(integer(), integer()) :: non_neg_integer()
  def delete_archive(character_id, article_id) do
    {count, _} =
      CharacterArchiveArticle
      |> where([a], a.character_id == ^character_id and a.article_id == ^article_id)
      |> Repo.delete_all()

    count
  end

  # -- zone map --------------------------------------------------------------------

  @doc "A character's revealed hex groups as `%{zone_map_id => [hex_group_id]}`."
  @spec list_hex_groups(integer()) :: %{integer() => [integer()]}
  def list_hex_groups(character_id) do
    CharacterZoneMapHexGroup
    |> where([h], h.character_id == ^character_id)
    |> order_by([h], [h.zone_map_id, h.hex_group_id])
    |> select([h], {h.zone_map_id, h.hex_group_id})
    |> Repo.all()
    |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
  end

  @doc "Reveal hex groups of a zone map."
  @spec save_hex_groups(integer(), integer(), [integer()]) :: :ok
  def save_hex_groups(_character_id, _zone_map_id, []), do: :ok

  def save_hex_groups(character_id, zone_map_id, hex_group_ids) do
    t = now()

    rows =
      for id <- hex_group_ids,
          do: %{character_id: character_id, zone_map_id: zone_map_id, hex_group_id: id, inserted_at: t}

    Repo.insert_all(CharacterZoneMapHexGroup, rows,
      on_conflict: :nothing,
      conflict_target: [:character_id, :zone_map_id, :hex_group_id]
    )

    :ok
  end

  @doc "Hide a zone map again (admin reset): one map, or every map with `:all`."
  @spec delete_hex_groups(integer(), integer() | :all) :: non_neg_integer()
  def delete_hex_groups(character_id, :all) do
    {count, _} = CharacterZoneMapHexGroup |> where([h], h.character_id == ^character_id) |> Repo.delete_all()
    count
  end

  def delete_hex_groups(character_id, zone_map_id) do
    {count, _} =
      CharacterZoneMapHexGroup
      |> where([h], h.character_id == ^character_id and h.zone_map_id == ^zone_map_id)
      |> Repo.delete_all()

    count
  end

  # -- tutorials -------------------------------------------------------------------

  @doc "The tutorial ids the server has sent a character."
  @spec list_tutorials(integer()) :: [integer()]
  def list_tutorials(character_id) do
    CharacterTutorial
    |> where([t], t.character_id == ^character_id)
    |> order_by([t], t.tutorial_id)
    |> select([t], t.tutorial_id)
    |> Repo.all()
  end

  @doc "The tutorials with when they were sent."
  @spec list_tutorial_rows(integer()) :: [map()]
  def list_tutorial_rows(character_id) do
    CharacterTutorial
    |> where([t], t.character_id == ^character_id)
    |> order_by([t], t.tutorial_id)
    |> select([t], %{tutorial_id: t.tutorial_id, sent_at: t.sent_at})
    |> Repo.all()
  end

  @doc "Record that a tutorial was sent."
  @spec save_tutorial(integer(), integer()) :: :ok
  def save_tutorial(character_id, tutorial_id) do
    Repo.insert_all(
      CharacterTutorial,
      [%{character_id: character_id, tutorial_id: tutorial_id, sent_at: now()}],
      on_conflict: :nothing,
      conflict_target: [:character_id, :tutorial_id]
    )

    :ok
  end

  @doc "Forget sent tutorials (admin reset): one, or all with `:all`."
  @spec delete_tutorials(integer(), integer() | :all) :: non_neg_integer()
  def delete_tutorials(character_id, :all) do
    {count, _} = CharacterTutorial |> where([t], t.character_id == ^character_id) |> Repo.delete_all()
    count
  end

  def delete_tutorials(character_id, tutorial_id) do
    {count, _} =
      CharacterTutorial
      |> where([t], t.character_id == ^character_id and t.tutorial_id == ^tutorial_id)
      |> Repo.delete_all()

    count
  end
end
