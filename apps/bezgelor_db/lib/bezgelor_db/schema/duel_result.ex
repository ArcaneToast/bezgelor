defmodule BezgelorDb.Schema.DuelResult do
  @moduledoc """
  A finished duel (`BezgelorWorld.Zone.Duels`): who fought, who won (nil when
  cancelled), the ServerDuelResult reason and what ended it.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @reasons ~w(defeated left_area forfeit forfeit_other declined cancelled)

  schema "duel_results" do
    field :challenger_id, :integer
    field :opponent_id, :integer
    field :winner_id, :integer
    field :loser_id, :integer
    field :challenger_name, :string
    field :opponent_name, :string
    field :reason, :string
    field :cause, :string
    field :world_id, :integer
    field :started_at, :utc_datetime_usec
    field :ended_at, :utc_datetime_usec
    field :duration_ms, :integer, default: 0

    timestamps(type: :utc_datetime, updated_at: false)
  end

  @type t :: %__MODULE__{}

  @fields ~w(challenger_id opponent_id winner_id loser_id challenger_name opponent_name reason
             cause world_id started_at ended_at duration_ms)a

  def changeset(result, attrs) do
    result
    |> cast(attrs, @fields)
    |> validate_required([
      :challenger_name,
      :opponent_name,
      :reason,
      :cause,
      :started_at,
      :ended_at
    ])
    |> validate_inclusion(:reason, @reasons)
    |> validate_number(:duration_ms, greater_than_or_equal_to: 0)
  end
end
