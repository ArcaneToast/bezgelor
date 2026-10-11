defmodule BezgelorDb.Reputations do
  @moduledoc """
  Persistence for a character's reputation (NexusForever `CharacterReputation`:
  FactionId, Amount). Standings, levels and gains are in
  `BezgelorWorld.Progress.Reputation`; this module only stores amounts.
  Writes are upserts of the absolute amount, so a retried write is harmless.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.CharacterReputation

  @doc "A character's reputation rows."
  @spec list(integer()) :: [CharacterReputation.t()]
  def list(character_id) do
    CharacterReputation
    |> where([r], r.character_id == ^character_id)
    |> order_by([r], r.faction_id)
    |> Repo.all()
  end

  @doc "A character's reputation as `%{faction_id => amount}`."
  @spec amounts(integer()) :: %{non_neg_integer() => float()}
  def amounts(character_id) do
    character_id |> list() |> Map.new(&{&1.faction_id, &1.amount})
  end

  @doc "Store the amount of reputation with a faction."
  @spec save(integer(), integer(), number()) :: :ok
  def save(character_id, faction_id, amount) do
    now = DateTime.utc_now() |> DateTime.truncate(:second)

    Repo.insert_all(
      CharacterReputation,
      [
        %{
          character_id: character_id,
          faction_id: faction_id,
          amount: amount * 1.0,
          inserted_at: now,
          updated_at: now
        }
      ],
      on_conflict: {:replace, [:amount, :updated_at]},
      conflict_target: [:character_id, :faction_id]
    )

    :ok
  end

  @doc "Forget a character's reputation with a faction (admin reset)."
  @spec delete(integer(), integer()) :: non_neg_integer()
  def delete(character_id, faction_id) do
    {count, _} =
      CharacterReputation
      |> where([r], r.character_id == ^character_id and r.faction_id == ^faction_id)
      |> Repo.delete_all()

    count
  end
end
