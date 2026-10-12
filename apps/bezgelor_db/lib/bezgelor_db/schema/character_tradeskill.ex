defmodule BezgelorDb.Schema.CharacterTradeskill do
  @moduledoc """
  A tradeskill a character has learned: its XP (the tier follows from
  TradeskillTier.requiredXp), whether it is active (one of the two primary
  tradeskills, or a hobby), its talent points and the TradeskillBonus picked in
  each talent tier. Dropping a tradeskill keeps the row inactive, so its
  progress returns when it is relearned.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_tradeskills" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :tradeskill_id, :integer
    field :xp, :integer, default: 0
    field :active, :boolean, default: true
    field :talent_points, :integer, default: 0
    field :talents, {:array, :integer}, default: []

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :tradeskill_id, :xp, :active, :talent_points, :talents])
    |> validate_required([:character_id, :tradeskill_id])
    |> validate_number(:xp, greater_than_or_equal_to: 0)
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :tradeskill_id])
  end
end

defmodule BezgelorDb.Schema.CharacterSchematic do
  @moduledoc """
  A schematic a character was taught (a schematic item, a vendor recipe) or
  discovered on the crafting grid. Auto-learned schematics (flag 0x1) are not
  stored: they follow from the tradeskill's tier. A discoverable variant gets
  its per-character grid centre (`discovery_x`, `discovery_y`) when its parent
  is first crafted; `learned` turns true when the player crafts into it.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "character_schematics" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :schematic_id, :integer
    field :tradeskill_id, :integer
    field :learned, :boolean, default: true
    field :discovery_x, :float
    field :discovery_y, :float

    timestamps(type: :utc_datetime)
  end

  def changeset(row, attrs) do
    row
    |> cast(attrs, [:character_id, :schematic_id, :tradeskill_id, :learned, :discovery_x, :discovery_y])
    |> validate_required([:character_id, :schematic_id, :tradeskill_id])
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :schematic_id])
  end
end

defmodule BezgelorDb.Schema.CharacterSupplySatchel do
  @moduledoc """
  One supply satchel slot of a character: a TradeskillMaterial id and how many
  (NexusForever `character_tradeskill_material`).
  """
  use Ecto.Schema

  @type t :: %__MODULE__{}

  schema "character_supply_satchel" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :material_id, :integer
    field :amount, :integer, default: 0

    timestamps(type: :utc_datetime)
  end
end

defmodule BezgelorDb.Schema.CharacterCraftingState do
  @moduledoc """
  A character's crafting state: when it may next swap a primary tradeskill,
  how many swaps it has made, and the coordinate craft in progress (so the
  client's CraftingResume can pick it up after a relog).
  """
  use Ecto.Schema

  @type t :: %__MODULE__{}

  @primary_key {:character_id, :id, autogenerate: false}
  schema "character_crafting_state" do
    field :relearn_cooldown_until, :utc_datetime
    field :relearn_count, :integer, default: 0
    field :current_craft, :map

    timestamps(type: :utc_datetime)
  end
end
