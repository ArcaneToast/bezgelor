defmodule BezgelorDb.Schema.ResidencePlot do
  @moduledoc """
  One plot of a residence's property (NexusForever `ResidencePlotModel`): its
  HousingPlotInfo row, the plug on it (HousingPlugItem, 0 for none), the plug's
  facing (`HousingPlugFacing`: 0 north, 1 south, 2 east, 3 west) and its build
  state (`BuildState`: 0 initialising, 1 complete, 2 clearing, 3 starting,
  4 in progress, 5 finishing). `upkeep_expires_at` is when a plug with upkeep
  decays (nil: none).
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key false
  schema "residence_plots" do
    belongs_to(:residence, BezgelorDb.Schema.Residence, primary_key: true)
    field(:index, :integer, primary_key: true)
    field(:plot_info_id, :integer)
    field(:plug_item_id, :integer, default: 0)
    field(:plug_facing, :integer, default: 2)
    field(:build_state, :integer, default: 0)
    field(:upkeep_expires_at, :utc_datetime)

    timestamps(type: :utc_datetime)
  end

  @fields ~w(residence_id index plot_info_id plug_item_id plug_facing build_state upkeep_expires_at)a

  def changeset(plot, attrs) do
    plot
    |> cast(attrs, @fields)
    |> validate_required([:residence_id, :index, :plot_info_id])
    |> foreign_key_constraint(:residence_id)
  end
end
