defmodule BezgelorDb.Schema.LootSetting do
  @moduledoc "A realm loot multiplier (`BezgelorDb.LootSettings`)."
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:key, :string, autogenerate: false}
  schema "loot_settings" do
    field :value, :float
    field :updated_by_account_id, :integer

    timestamps(type: :utc_datetime)
  end

  @type t :: %__MODULE__{}

  def changeset(setting, attrs) do
    setting
    |> cast(attrs, [:key, :value, :updated_by_account_id])
    |> validate_required([:key, :value])
    |> validate_number(:value, greater_than_or_equal_to: 0.0, less_than_or_equal_to: 100.0)
  end
end
