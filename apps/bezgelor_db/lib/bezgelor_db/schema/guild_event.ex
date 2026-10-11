defmodule BezgelorDb.Schema.GuildEvent do
  @moduledoc """
  One line of a guild's event log or of a bank log. The client tells the logs
  apart by `type`: 0-6 guild news (achievement, perk unlocked, perk activated,
  member added, member removed, rank changed, message of the day), 1000 / 1001
  money deposited / withdrawn, 2000 repairs, `100000 + 1000 * tab + 0|1` item
  deposited / withdrawn in a bank tab.

  The four slots are what the client reads: `character_id` (or the perk /
  achievement id for those news), `item_id` (the item, or the old rank),
  `amount` (copper, stack size, or the new rank) and `extra`.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "guild_events" do
    field :guild_id, :integer
    field :type, :integer
    field :character_id, :integer, default: 0
    field :item_id, :integer, default: 0
    field :amount, :integer, default: 0
    field :extra, :integer, default: 0
    field :at, :utc_datetime_usec
  end

  @doc false
  def changeset(event, attrs) do
    event
    |> cast(attrs, [:guild_id, :type, :character_id, :item_id, :amount, :extra, :at])
    |> validate_required([:guild_id, :type, :at])
  end
end
