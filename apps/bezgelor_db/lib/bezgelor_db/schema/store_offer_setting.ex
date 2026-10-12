defmodule BezgelorDb.Schema.StoreOfferSetting do
  @moduledoc """
  What staff changed about one storefront offer (the catalog itself is built from the
  client tables, `BezgelorWorld.Storefront.Catalog`): whether it is on sale and its
  prices and display flags. A nil field means "the catalog's default".
  """
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:offer_id, :integer, autogenerate: false}
  @type t :: %__MODULE__{}

  schema "store_offer_settings" do
    field :active, :boolean
    field :premium_price, :integer
    field :alternative_price, :integer
    field :display_flags, :integer
    field :note, :string
    field :updated_by, :string

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:offer_id, :active, :premium_price, :alternative_price, :display_flags, :note, :updated_by])
    |> validate_required([:offer_id])
    |> validate_number(:premium_price, greater_than_or_equal_to: 0)
    |> validate_number(:alternative_price, greater_than_or_equal_to: 0)
    |> validate_number(:display_flags, greater_than_or_equal_to: 0, less_than: 16)
  end
end
