defmodule BezgelorDb.ActionSets do
  @moduledoc "A character's saved Limited Action Sets (see `BezgelorDb.Schema.ActionSet`)."

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.ActionSet

  @doc "Saved specs: `%{spec_index => %{slot => spell4_base_id}}` (unsaved specs absent)."
  @spec get(integer()) :: %{non_neg_integer() => %{non_neg_integer() => non_neg_integer()}}
  def get(character_id) do
    from(a in ActionSet, where: a.character_id == ^character_id)
    |> Repo.all()
    |> Map.new(fn set ->
      {set.spec_index, Map.new(set.slots, fn {slot, base} -> {to_int(slot), base} end)}
    end)
  end

  @doc "Save one spec's slots (`%{slot => spell4_base_id}`)."
  @spec put(integer(), non_neg_integer(), %{non_neg_integer() => non_neg_integer()}) ::
          {:ok, ActionSet.t()} | {:error, Ecto.Changeset.t()}
  def put(character_id, spec_index, slots) do
    slots = Map.new(slots, fn {slot, base} -> {Integer.to_string(slot), base} end)

    %ActionSet{}
    |> ActionSet.changeset(%{character_id: character_id, spec_index: spec_index, slots: slots})
    |> Repo.insert(
      on_conflict: [set: [slots: slots, updated_at: DateTime.utc_now() |> DateTime.truncate(:second)]],
      conflict_target: [:character_id, :spec_index]
    )
  end

  defp to_int(slot) when is_integer(slot), do: slot
  defp to_int(slot) when is_binary(slot), do: String.to_integer(slot)
end
