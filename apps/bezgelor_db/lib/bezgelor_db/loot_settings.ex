defmodule BezgelorDb.LootSettings do
  @moduledoc """
  Realm loot multipliers (`BezgelorDb.Schema.LootSetting`), read at world
  start and set from the admin portal through `BezgelorWorld.Loot.Settings`.
  """

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.LootSetting

  @doc "Every stored multiplier: `%{\"credits\" => 1.5, ...}`."
  @spec all() :: %{String.t() => float()}
  def all, do: LootSetting |> Repo.all() |> Map.new(&{&1.key, &1.value})

  @doc "Every stored row (with who changed it and when)."
  @spec rows() :: [LootSetting.t()]
  def rows, do: Repo.all(LootSetting)

  @doc "Store a multiplier (insert or update)."
  @spec put(String.t(), number(), integer() | nil) :: {:ok, LootSetting.t()} | {:error, Ecto.Changeset.t()}
  def put(key, value, account_id \\ nil) do
    %LootSetting{key: key}
    |> LootSetting.changeset(%{key: key, value: value / 1, updated_by_account_id: account_id})
    |> Repo.insert(
      on_conflict: {:replace, [:value, :updated_by_account_id, :updated_at]},
      conflict_target: :key
    )
  end
end
