defmodule BezgelorDb.Schema.GuildPerk do
  @moduledoc "A perk a guild has unlocked, and when an activated one ends (GuildPerk.tbl ids)."
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key false
  schema "guild_perks" do
    field :guild_id, :integer, primary_key: true
    field :perk_id, :integer, primary_key: true
    field :unlocked_at, :utc_datetime_usec
    field :active_until, :utc_datetime_usec
  end

  @doc false
  def changeset(perk, attrs) do
    perk
    |> cast(attrs, [:guild_id, :perk_id, :unlocked_at, :active_until])
    |> validate_required([:guild_id, :perk_id, :unlocked_at])
  end
end
