defmodule BezgelorDb.Schema.GuildMember do
  @moduledoc """
  A guild member (NexusForever `guild_member`) with today's bank withdrawals:
  they count for `withdraw_day` and start again at zero on the next day.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key false
  schema "guild_members" do
    field :guild_id, :integer, primary_key: true
    field :character_id, :integer, primary_key: true
    field :rank, :integer, default: 9
    field :note, :string, default: ""
    field :community_plot_reservation, :integer, default: -1
    field :recruitment_availability, :integer, default: 0
    field :withdraw_day, :date
    field :money_withdrawn, :integer, default: 0
    field :repair_money, :integer, default: 0
    field :tab_withdrawals, {:array, :integer}, default: []
    field :joined_at, :utc_datetime_usec
  end

  @doc false
  def changeset(member, attrs) do
    member
    |> cast(attrs, [
      :guild_id,
      :character_id,
      :rank,
      :note,
      :community_plot_reservation,
      :recruitment_availability,
      :withdraw_day,
      :money_withdrawn,
      :repair_money,
      :tab_withdrawals,
      :joined_at
    ])
    |> validate_required([:guild_id, :character_id])
    |> validate_inclusion(:rank, 0..9)
    |> validate_length(:note, max: 32)
  end
end
