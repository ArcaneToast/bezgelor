defmodule BezgelorDb.Schema.InstanceLockout do
  @moduledoc """
  A character saved to an instance of a world with a lockout (instanced maps,
  F4): the saved instance, the encounters defeated in it and when the save
  expires. One per character, world and difficulty.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "instance_lockouts" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :world_id, :integer
    field :difficulty, :integer, default: 0
    field :instance_id, :integer
    field :prime_level, :integer, default: 0
    field :encounters, {:array, :string}, default: []
    field :expires_at, :utc_datetime

    timestamps(type: :utc_datetime)
  end

  @fields ~w(character_id world_id difficulty instance_id prime_level encounters expires_at)a

  def changeset(lockout, attrs) do
    lockout
    |> cast(attrs, @fields)
    |> validate_required([:character_id, :world_id, :difficulty, :instance_id, :expires_at])
    |> foreign_key_constraint(:character_id)
    |> unique_constraint([:character_id, :world_id, :difficulty])
  end
end
