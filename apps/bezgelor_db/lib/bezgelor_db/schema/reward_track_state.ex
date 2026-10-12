defmodule BezgelorDb.Schema.RewardTrackState do
  @moduledoc """
  A reward track's progress: the points earned and which reward points are claimed
  (bit i = the i-th cost of the track). `character_id` is nil for the account-wide
  Loyalty (Cosmic Rewards) tracks.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "reward_track_states" do
    belongs_to :account, BezgelorDb.Schema.Account
    belongs_to :character, BezgelorDb.Schema.Character
    field :track_id, :integer
    field :points, :integer, default: 0
    field :claimed, :integer, default: 0
    field :active, :boolean, default: false

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:account_id, :character_id, :track_id, :points, :claimed, :active])
    |> validate_required([:account_id, :track_id])
    |> validate_number(:points, greater_than_or_equal_to: 0)
  end
end
