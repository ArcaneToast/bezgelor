defmodule BezgelorDb.Repo.Migrations.CreateCharacterLore do
  use Ecto.Migration

  # Lore and exploration state of a character:
  #
  #   * character_datacubes: NexusForever `character_datacube` (Type, Datacube,
  #     Progress). kind 0 is a datacube / tale (Datacube.tbl), kind 2 a journal
  #     volume (DatacubeVolume.tbl) - NexusForever's DatacubeType values, so a
  #     NexusForever database can be copied over. progress is a bit set.
  #   * character_archive_articles: the Galactic Archive (ServerGalacticArchiveUpdate):
  #     unlocked and viewed flag words per article. NexusForever has no table;
  #     it never handled the archive.
  #   * character_zone_map_hexgroups: NexusForever `character_zonemap_hexgroup`
  #     (ZoneMap, HexGroup): the revealed parts of the zone maps.
  #   * character_tutorials: the tutorials the server has sent a character (so
  #     the zone tutorial isn't re-sent on every zone change). The client keeps
  #     which ones were viewed itself (Tutorials.xml).
  def change do
    create table(:character_datacubes) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :kind, :smallint, null: false
      add :datacube_id, :integer, null: false
      add :progress, :bigint, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_datacubes, [:character_id, :kind, :datacube_id])

    create table(:character_archive_articles) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :article_id, :integer, null: false
      add :unlocked_flags, :bigint, null: false, default: 0
      add :viewed_flags, :bigint, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_archive_articles, [:character_id, :article_id])

    create table(:character_zone_map_hexgroups) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :zone_map_id, :integer, null: false
      add :hex_group_id, :integer, null: false

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create unique_index(:character_zone_map_hexgroups, [:character_id, :zone_map_id, :hex_group_id],
             name: :character_zone_map_hexgroups_unique
           )

    create table(:character_tutorials) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :tutorial_id, :integer, null: false
      add :sent_at, :utc_datetime, null: false
    end

    create unique_index(:character_tutorials, [:character_id, :tutorial_id])
  end
end
