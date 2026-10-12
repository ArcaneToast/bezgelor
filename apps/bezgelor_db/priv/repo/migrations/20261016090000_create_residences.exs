defmodule BezgelorDb.Repo.Migrations.CreateResidences do
  use Ecto.Migration

  # Housing (BezgelorWorld.Housing), NexusForever's ResidenceModel,
  # ResidenceDecor and ResidencePlotModel, plus the neighbour list NF lacks:
  #
  # - residences: one per character (owner), its property (35, the sky plot),
  #   name, privacy level, the remodel choices (wallpaper, roof, entryway,
  #   door, ground, music, sky), flags and the neighbour harvest/garden split.
  #   guild_owner_id is for community plots (later).
  # - residence_plots: the property's plots (HousingPlotInfo), each with its
  #   plug (FABkit or house), facing and build state.
  # - residence_decor: every decor item the residence owns, crated (decor_type
  #   0) or placed (position, rotation quaternion, scale, plot, parent decor,
  #   colour shift; and the hook index, which NexusForever doesn't keep, for
  #   interior wallpaper slots). The row id is the decor id the client is sent.
  # - residence_neighbours: the residence's neighbours and roommates
  #   (permission 0 neighbour, 1 roommate; designed, not in NexusForever).
  #
  # The old invented housing_* tables were dropped in 20261011000000.
  def change do
    create table(:residences) do
      add :owner_id, references(:characters, on_delete: :delete_all)
      add :guild_owner_id, :bigint
      add :property_info_id, :integer, null: false, default: 35
      add :name, :string, null: false, default: ""
      add :privacy_level, :integer, null: false, default: 0
      add :wallpaper_id, :integer, null: false, default: 0
      add :roof_decor_info_id, :integer, null: false, default: 0
      add :entryway_decor_info_id, :integer, null: false, default: 0
      add :door_decor_info_id, :integer, null: false, default: 0
      add :ground_wallpaper_id, :integer, null: false, default: 0
      add :music_id, :integer, null: false, default: 0
      add :sky_wallpaper_id, :integer, null: false, default: 0
      add :flags, :integer, null: false, default: 0
      add :resource_sharing, :integer, null: false, default: 0
      add :garden_sharing, :integer, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:residences, [:owner_id])
    create index(:residences, [:privacy_level])

    create table(:residence_plots, primary_key: false) do
      add :residence_id, references(:residences, on_delete: :delete_all), primary_key: true
      add :index, :integer, primary_key: true
      add :plot_info_id, :integer, null: false
      add :plug_item_id, :integer, null: false, default: 0
      add :plug_facing, :integer, null: false, default: 2
      add :build_state, :integer, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create table(:residence_decor) do
      add :residence_id, references(:residences, on_delete: :delete_all), null: false
      add :decor_info_id, :integer, null: false
      add :decor_type, :integer, null: false, default: 0
      add :plot_index, :bigint, null: false, default: 2_147_483_647
      # The hook (an interior wallpaper's slot 1-6, a hook decor's hook); not in NF.
      add :hook_index, :bigint, null: false, default: 0
      add :scale, :float, null: false, default: 0.0
      add :x, :float, null: false, default: 0.0
      add :y, :float, null: false, default: 0.0
      add :z, :float, null: false, default: 0.0
      add :qx, :float, null: false, default: 0.0
      add :qy, :float, null: false, default: 0.0
      add :qz, :float, null: false, default: 0.0
      add :qw, :float, null: false, default: 1.0
      add :decor_parent_id, :bigint, null: false, default: 0
      add :colour_shift_id, :integer, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create index(:residence_decor, [:residence_id])

    create table(:residence_neighbours) do
      add :residence_id, references(:residences, on_delete: :delete_all), null: false
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :permission, :integer, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:residence_neighbours, [:residence_id, :character_id])
    create index(:residence_neighbours, [:character_id])
  end
end
