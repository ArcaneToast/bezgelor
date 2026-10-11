defmodule BezgelorDb.Schema.Guild do
  @moduledoc """
  A guild, circle, community, war party or arena team (NexusForever `guild`).

  `type`: 1 guild, 2 circle, 3 war party, 4-6 arena teams (2v2, 3v3, 5v5),
  7 community. `flags` is NexusForever's GuildFlag (1 taxes, 2 recruiting,
  4 mercenary, 8 forced rename, 0x10 private community). A disbanded guild
  keeps its row with `deleted_at` set and its name moved to `original_name`
  (NexusForever); living guilds have unique names per type, case-insensitively.
  """
  use Ecto.Schema
  import Ecto.Changeset

  alias BezgelorDb.Schema.{GuildAchievement, GuildData, GuildMember, GuildPerk, GuildRank}

  @type t :: %__MODULE__{}

  schema "guilds" do
    field :type, :integer
    field :name, :string
    field :flags, :integer, default: 0
    field :leader_id, :integer
    field :deleted_at, :utc_datetime_usec
    field :original_name, :string
    field :original_leader_id, :integer

    has_one :data, GuildData, foreign_key: :guild_id
    has_many :ranks, GuildRank, foreign_key: :guild_id
    has_many :members, GuildMember, foreign_key: :guild_id
    has_many :perks, GuildPerk, foreign_key: :guild_id
    has_many :achievements, GuildAchievement, foreign_key: :guild_id

    timestamps(type: :utc_datetime_usec)
  end

  @doc false
  def changeset(guild, attrs) do
    guild
    |> cast(attrs, [:type, :name, :flags, :leader_id, :deleted_at, :original_name, :original_leader_id])
    |> validate_required([:type])
    |> validate_inclusion(:type, 1..7)
    |> validate_length(:name, min: 1, max: 30)
    |> unique_constraint([:type, :name], name: :guilds_type_name_index, message: "is taken")
  end
end
