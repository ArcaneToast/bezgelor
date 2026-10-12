defmodule Bezgelor.Events.Schema.DebugEvent do
  @moduledoc "A tier-3 debug row (`game_events_debug`, kept `debug_retention_days`)."
  use Ecto.Schema

  @primary_key {:id, :id, autogenerate: true}
  schema "game_events_debug" do
    field :occurred_at, :utc_datetime_usec
    field :type, :string
    field :account_id, :integer
    field :character_id, :integer
    field :world_id, :integer
    field :world_zone_id, :integer
    field :instance_id, :integer
    field :data, :map, default: %{}
  end
end
