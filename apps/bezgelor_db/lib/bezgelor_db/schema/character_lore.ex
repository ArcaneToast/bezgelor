defmodule BezgelorDb.Schema.CharacterDatacube do
  @moduledoc """
  A datacube (kind 0: Datacube.tbl, a tale included) or journal volume (kind 2:
  DatacubeVolume.tbl) a character has unlocked, with its progress bits
  (NexusForever `character_datacube`).
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_datacubes" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :kind, :integer
    field :datacube_id, :integer
    field :progress, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :kind, :datacube_id, :progress])
    |> validate_required([:character_id, :kind, :datacube_id])
    |> validate_inclusion(:kind, [0, 2])
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :kind, :datacube_id])
  end
end

defmodule BezgelorDb.Schema.CharacterArchiveArticle do
  @moduledoc """
  A Galactic Archive article a character has unlocked entries of: the unlocked
  and viewed flag words of ServerGalacticArchiveUpdate (bit `i` of 0-15 is the
  article's entry `i`, bit 31 the article).
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_archive_articles" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :article_id, :integer
    field :unlocked_flags, :integer, default: 0
    field :viewed_flags, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :article_id, :unlocked_flags, :viewed_flags])
    |> validate_required([:character_id, :article_id])
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :article_id])
  end
end

defmodule BezgelorDb.Schema.CharacterZoneMapHexGroup do
  @moduledoc "A hex group of a zone map a character has revealed (NexusForever `character_zonemap_hexgroup`)."
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_zone_map_hexgroups" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :zone_map_id, :integer
    field :hex_group_id, :integer

    timestamps(type: :utc_datetime, updated_at: false)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :zone_map_id, :hex_group_id])
    |> validate_required([:character_id, :zone_map_id, :hex_group_id])
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :zone_map_id, :hex_group_id], name: :character_zone_map_hexgroups_unique)
  end
end

defmodule BezgelorDb.Schema.CharacterTutorial do
  @moduledoc "A tutorial the server has sent a character."
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_tutorials" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :tutorial_id, :integer
    field :sent_at, :utc_datetime
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :tutorial_id, :sent_at])
    |> validate_required([:character_id, :tutorial_id, :sent_at])
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :tutorial_id])
  end
end
