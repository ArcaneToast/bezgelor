defmodule BezgelorWorld.Pvp.Deathmatch do
  @moduledoc """
  The arena's rules (the Slaughterdome): a team deathmatch with a respawn pool,
  pure. The client's own words (MatchingGameMap text 291766): "Deathmatch Pool:
  Each Arena team has 4 respawns. Win the match by reducing the enemy team's
  respawns to zero and defeating any living opponents."

  A team's **pool** is its respawns left (the game type's `matchingRulesData01`:
  4, 6 and 10 for 2v2, 3v3 and 5v5; **derived**). A dead player is brought back
  at the team's start by a respawn, which takes one from the pool (the public
  record: "each time a team member respawns the shared pool decreases by one").
  A team with an empty pool and nobody alive has lost. When the time runs out
  the team with more respawns and living players left wins, a draw if level
  (**guess**: the tables and the record give none; NexusForever always
  draws).

  The state is `%{pool: %{team => respawns}, dead: MapSet of character ids,
  teams: %{character_id => team}}`; `BezgelorWorld.Zone.PvpHooks` keeps it in
  the zone's `:pvp` map and calls these functions. Teams are 0 Red and 1 Blue.
  """

  @type t :: %{pool: %{0 => non_neg_integer(), 1 => non_neg_integer()}, dead: MapSet.t(), teams: %{integer() => 0 | 1}}

  @doc "The state at the start: `pool` respawns for each team."
  @spec new(non_neg_integer(), %{integer() => 0 | 1}) :: t()
  def new(pool, teams), do: %{pool: %{0 => pool, 1 => pool}, dead: MapSet.new(), teams: teams}

  @doc "The respawns left of a team."
  @spec lives(t(), 0 | 1) :: non_neg_integer()
  def lives(%{pool: pool}, team), do: Map.fetch!(pool, team)

  @doc "The team's members who are not dead (members who are away, logged out or in transit, count as alive)."
  @spec alive(t(), 0 | 1) :: [integer()]
  def alive(%{teams: teams, dead: dead}, team),
    do: for({cid, t} <- teams, t == team, not MapSet.member?(dead, cid), do: cid)

  @doc "A member died."
  @spec died(t(), integer()) :: t()
  def died(%{dead: dead} = dm, cid), do: %{dm | dead: MapSet.put(dead, cid)}

  @doc """
  A dead member is brought back: `{:ok, dm}` taking one respawn from the team's
  pool, or `{:error, :not_dead}` / `{:error, :no_lives}`.
  """
  @spec respawn(t(), integer()) :: {:ok, t()} | {:error, :not_dead | :no_lives}
  def respawn(%{dead: dead, teams: teams, pool: pool} = dm, cid) do
    team = Map.get(teams, cid)

    cond do
      not MapSet.member?(dead, cid) -> {:error, :not_dead}
      team == nil -> {:error, :not_dead}
      Map.fetch!(pool, team) <= 0 -> {:error, :no_lives}
      true -> {:ok, %{dm | dead: MapSet.delete(dead, cid), pool: Map.update!(pool, team, &(&1 - 1))}}
    end
  end

  @doc "A member is gone for good (left the match): not counted any more, dead or alive."
  @spec left(t(), integer()) :: t()
  def left(%{teams: teams, dead: dead} = dm, cid), do: %{dm | teams: Map.delete(teams, cid), dead: MapSet.delete(dead, cid)}

  @doc "Has the team lost: no respawns left and nobody alive?"
  @spec eliminated?(t(), 0 | 1) :: boolean()
  def eliminated?(dm, team), do: lives(dm, team) <= 0 and alive(dm, team) == []

  @doc """
  The winner by elimination: `{:win, team}` when one team is eliminated and the
  other is not, `:draw` when both are, else `:none`.
  """
  @spec winner(t()) :: {:win, 0 | 1} | :draw | :none
  def winner(dm) do
    case {eliminated?(dm, 0), eliminated?(dm, 1)} do
      {true, true} -> :draw
      {true, false} -> {:win, 1}
      {false, true} -> {:win, 0}
      {false, false} -> :none
    end
  end

  @doc "A team's standing at the time limit: its respawns plus its living players."
  @spec standing(t(), 0 | 1) :: non_neg_integer()
  def standing(dm, team), do: lives(dm, team) + length(alive(dm, team))

  @doc "The winner when the time runs out: the team with the higher standing, a draw if level."
  @spec expire(t()) :: {:win, 0 | 1} | :draw
  def expire(dm) do
    case {standing(dm, 0), standing(dm, 1)} do
      {a, b} when a > b -> {:win, 0}
      {a, b} when b > a -> {:win, 1}
      _ -> :draw
    end
  end

  @doc """
  The pool message's figures (`ServerMatchingMatchPvpPoolUpdated`): the
  respawns of Team 1 (Red), then of Team 2 (Blue).
  """
  @spec figures(t()) :: {non_neg_integer(), non_neg_integer()}
  def figures(dm), do: {lives(dm, 0), lives(dm, 1)}
end
