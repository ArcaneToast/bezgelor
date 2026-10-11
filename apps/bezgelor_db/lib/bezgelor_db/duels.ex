defmodule BezgelorDb.Duels do
  @moduledoc """
  The duel history (`BezgelorDb.Schema.DuelResult`): recorded by the zone when
  a duel that reached its countdown ends, read by the portal (recent duels, a
  character's record, standings).
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.DuelResult

  @doc "Record a finished duel."
  @spec record(map()) :: {:ok, DuelResult.t()} | {:error, Ecto.Changeset.t()}
  def record(attrs), do: %DuelResult{} |> DuelResult.changeset(attrs) |> Repo.insert()

  @doc "The most recent duels, newest first (optionally only `character_id`'s)."
  @spec recent(pos_integer(), integer() | nil) :: [DuelResult.t()]
  def recent(limit \\ 50, character_id \\ nil) do
    DuelResult
    |> maybe_for(character_id)
    |> order_by(desc: :ended_at, desc: :id)
    |> limit(^limit)
    |> Repo.all()
  end

  defp maybe_for(query, nil), do: query

  defp maybe_for(query, id),
    do: where(query, [d], d.challenger_id == ^id or d.opponent_id == ^id)

  @doc """
  A character's record: `%{wins, losses, cancelled, total}`. A cancelled duel
  has no winner.
  """
  @spec record_for(integer()) :: %{
          wins: non_neg_integer(),
          losses: non_neg_integer(),
          cancelled: non_neg_integer(),
          total: non_neg_integer()
        }
  def record_for(character_id) do
    rows =
      from(d in DuelResult,
        where: d.challenger_id == ^character_id or d.opponent_id == ^character_id,
        select: {d.winner_id, d.loser_id, d.reason}
      )
      |> Repo.all()

    %{
      wins: Enum.count(rows, fn {w, _l, r} -> w == character_id and r != "cancelled" end),
      losses: Enum.count(rows, fn {_w, l, r} -> l == character_id and r != "cancelled" end),
      cancelled: Enum.count(rows, fn {_w, _l, r} -> r == "cancelled" end),
      total: length(rows)
    }
  end

  @doc """
  Win/loss standings, most wins first: `[%{character_id, name, wins, losses}]`
  (names as last recorded).
  """
  @spec standings(pos_integer()) :: [map()]
  def standings(limit \\ 25) do
    decided = from(d in DuelResult, where: d.reason != "cancelled" and not is_nil(d.winner_id))

    wins = counts(from(d in decided, group_by: d.winner_id, select: {d.winner_id, count(d.id)}))
    losses = counts(from(d in decided, group_by: d.loser_id, select: {d.loser_id, count(d.id)}))
    ids = (Map.keys(wins) ++ Map.keys(losses)) |> Enum.reject(&is_nil/1) |> Enum.uniq()
    names = names(ids)

    ids
    |> Enum.map(fn id ->
      %{
        character_id: id,
        name: Map.get(names, id, "##{id}"),
        wins: Map.get(wins, id, 0),
        losses: Map.get(losses, id, 0)
      }
    end)
    |> Enum.sort_by(&{-&1.wins, &1.losses, &1.name})
    |> Enum.take(limit)
  end

  defp counts(query), do: query |> Repo.all() |> Map.new()

  # The latest recorded name of each character.
  defp names([]), do: %{}

  defp names(ids) do
    from(d in DuelResult,
      where: d.challenger_id in ^ids or d.opponent_id in ^ids,
      order_by: [asc: d.ended_at],
      select: {d.challenger_id, d.challenger_name, d.opponent_id, d.opponent_name}
    )
    |> Repo.all()
    |> Enum.reduce(%{}, fn {c, cn, o, on}, acc -> acc |> Map.put(c, cn) |> Map.put(o, on) end)
  end
end
