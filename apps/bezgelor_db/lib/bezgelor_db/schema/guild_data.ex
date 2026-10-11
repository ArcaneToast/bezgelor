defmodule BezgelorDb.Schema.GuildData do
  @moduledoc """
  The rest of a guild's state (NexusForever `guild_guild_data` and what it
  never persisted): message of the day, info, holomark, influence, the bank's
  credits, bank tab names, classification, recruitment and the PvP record.
  One row per guild of any type.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key {:guild_id, :id, autogenerate: false}
  schema "guild_data" do
    field :motd, :string, default: ""
    field :additional_info, :string, default: ""
    field :background_part_id, :integer, default: 0
    field :foreground_part_id, :integer, default: 0
    field :scan_lines_part_id, :integer, default: 0
    field :influence, :integer, default: 0
    field :bonus_influence, :integer, default: 0
    field :bonus_day, :date
    field :money, :integer, default: 0
    field :war_coins, :integer, default: 0
    field :bank_tab_names, {:array, :string}, default: []
    field :classification, :integer, default: 0
    field :recruit_description, :string, default: ""
    field :recruit_min_level, :integer, default: 0
    field :recruit_demands, {:array, :integer}, default: []
    field :pvp_wins, :integer, default: 0
    field :pvp_losses, :integer, default: 0
    field :pvp_draws, :integer, default: 0
    field :pvp_rating, :integer, default: 0
  end

  @fields ~w(guild_id motd additional_info background_part_id foreground_part_id scan_lines_part_id
             influence bonus_influence bonus_day money war_coins bank_tab_names classification
             recruit_description recruit_min_level recruit_demands pvp_wins pvp_losses pvp_draws
             pvp_rating)a

  @doc false
  def changeset(data, attrs) do
    data
    |> cast(attrs, @fields)
    |> validate_required([:guild_id])
    |> validate_number(:money, greater_than_or_equal_to: 0)
    |> validate_number(:influence, greater_than_or_equal_to: 0)
  end
end
