defmodule Bezgelor.Events.Schema.DebugTarget do
  @moduledoc "A debug toggle (`event_debug_targets`): global, or one character."
  use Ecto.Schema
  import Ecto.Changeset

  schema "event_debug_targets" do
    field :scope, :string
    field :character_id, :integer
    field :enabled_by_account_id, :integer
    field :reason, :string
    field :expires_at, :utc_datetime
    timestamps(type: :utc_datetime, updated_at: false)
  end

  def changeset(target, attrs) do
    target
    |> cast(attrs, [:scope, :character_id, :enabled_by_account_id, :reason, :expires_at])
    |> validate_required([:scope])
    |> validate_inclusion(:scope, ["global", "character"])
  end
end
