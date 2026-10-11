defmodule BezgelorDb.Schema.GuildAchievement do
  @moduledoc "A guild's progress on a guild achievement (NexusForever `guild_achievement`)."
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key false
  schema "guild_achievements" do
    field :guild_id, :integer, primary_key: true
    field :achievement_id, :integer, primary_key: true
    field :data0, :integer, default: 0
    field :data1, :integer, default: 0
    field :completed_at, :utc_datetime_usec
  end

  @doc false
  def changeset(achievement, attrs) do
    achievement
    |> cast(attrs, [:guild_id, :achievement_id, :data0, :data1, :completed_at])
    |> validate_required([:guild_id, :achievement_id])
  end
end
