defmodule Bezgelor.Events.Schema.GameEvent do
  @moduledoc "A tier-1 event row (`game_events`, partitioned by month, kept forever)."
  use Ecto.Schema

  @primary_key false
  schema "game_events" do
    field :id, :integer, read_after_writes: true
    field :occurred_at, :utc_datetime_usec
    field :type, :string
    field :category, :string
    field :v, :integer
    field :node, :string
    field :account_id, :integer
    field :character_id, :integer
    field :conn_id, :string
    field :world_id, :integer
    field :world_zone_id, :integer
    field :instance_id, :integer
    field :subject_type, :string
    field :subject_id, :integer
    field :participant_character_ids, {:array, :integer}, default: []
    field :amount, :integer
    field :ip_hash, :string
    field :ip, Bezgelor.Events.Schema.Inet
    field :data, :map, default: %{}
  end
end
