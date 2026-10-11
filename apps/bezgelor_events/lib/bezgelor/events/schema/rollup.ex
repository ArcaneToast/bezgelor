defmodule Bezgelor.Events.Schema.Rollup do
  @moduledoc "A tier-2 per-minute rollup row (`event_rollups`, partitioned by month, kept forever)."
  use Ecto.Schema

  @primary_key false
  schema "event_rollups" do
    field :minute, :utc_datetime
    field :type, :string
    field :scope, :string
    field :scope_key, :string
    field :field, :string
    field :count, :integer
    field :sum, :float
    field :min, :float
    field :max, :float
  end
end
