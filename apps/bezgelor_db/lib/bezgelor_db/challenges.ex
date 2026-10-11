defmodule BezgelorDb.Challenges do
  @moduledoc """
  Characters' challenge records (`BezgelorDb.Schema.CharacterChallenge`):
  loaded at world entry, written when a challenge unlocks, completes or fails,
  read by the portal (a character's challenges, stats per challenge).
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.CharacterChallenge

  @doc "A character's records, by challenge id."
  @spec load(integer()) :: %{non_neg_integer() => CharacterChallenge.t()}
  def load(character_id) do
    CharacterChallenge
    |> where([c], c.character_id == ^character_id)
    |> Repo.all()
    |> Map.new(&{&1.challenge_id, &1})
  end

  @doc "Insert or update a character's record of a challenge (idempotent on the pair)."
  @spec upsert(integer(), non_neg_integer(), map()) :: {:ok, CharacterChallenge.t()} | {:error, term()}
  def upsert(character_id, challenge_id, attrs) do
    case Repo.get_by(CharacterChallenge, character_id: character_id, challenge_id: challenge_id) do
      nil ->
        %CharacterChallenge{}
        |> CharacterChallenge.changeset(Map.merge(attrs, %{character_id: character_id, challenge_id: challenge_id}))
        |> Repo.insert(on_conflict: {:replace, Map.keys(attrs) ++ [:updated_at]}, conflict_target: [:character_id, :challenge_id])

      record ->
        record |> CharacterChallenge.changeset(attrs) |> Repo.update()
    end
  end

  @doc "Clear a character's cooldown on a challenge (GM / portal)."
  @spec clear_cooldown(integer(), non_neg_integer()) :: {:ok, term()} | {:error, term()}
  def clear_cooldown(character_id, challenge_id), do: upsert(character_id, challenge_id, %{cooldown_until: nil})

  @doc "Forget a character's record of a challenge (GM / portal)."
  @spec delete(integer(), non_neg_integer()) :: :ok
  def delete(character_id, challenge_id) do
    CharacterChallenge
    |> where([c], c.character_id == ^character_id and c.challenge_id == ^challenge_id)
    |> Repo.delete_all()

    :ok
  end

  @doc "A character's records, most recently completed first."
  @spec for_character(integer()) :: [CharacterChallenge.t()]
  def for_character(character_id) do
    CharacterChallenge
    |> where([c], c.character_id == ^character_id)
    |> order_by([c], desc_nulls_last: c.last_completed_at, asc: c.challenge_id)
    |> Repo.all()
  end

  @doc "Per challenge: characters who unlocked it, completions, failures and best tiers."
  @spec stats(pos_integer()) :: [map()]
  def stats(limit \\ 100) do
    from(c in CharacterChallenge,
      group_by: c.challenge_id,
      select: %{
        challenge_id: c.challenge_id,
        characters: count(c.id),
        completions: sum(c.completion_count),
        failures: sum(c.failure_count),
        gold: sum(fragment("CASE WHEN ? >= 3 THEN 1 ELSE 0 END", c.best_tier)),
        silver: sum(fragment("CASE WHEN ? = 2 THEN 1 ELSE 0 END", c.best_tier)),
        bronze: sum(fragment("CASE WHEN ? = 1 THEN 1 ELSE 0 END", c.best_tier))
      },
      order_by: [desc: sum(c.completion_count)],
      limit: ^limit
    )
    |> Repo.all()
    |> Enum.map(fn s -> Map.new(s, fn {k, v} -> {k, to_int(v)} end) end)
  end

  defp to_int(nil), do: 0
  defp to_int(%Decimal{} = d), do: Decimal.to_integer(d)
  defp to_int(n), do: n
end
