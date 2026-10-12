defmodule BezgelorWorld.Pvp.Hold do
  @moduledoc """
  Halls of the Bloodsworn's Hold the Line rules, pure: the control points, the
  victory points, the ejector panels, the rounds and who wins.
  `BezgelorWorld.Scripts.HallsOfTheBloodsworn` runs it inside the zone and turns
  its events into creatures, public event progress, LuaEvents and the finish.
  Which value comes from the client and which is ours is in
  `BezgelorWorld.Pvp.Rules.hold/0` and `docs/design/designed-values.md`.

  ## The game (docs/research/2026-10-12-battlegrounds.md)

  Three control points (Center, East, West). A team that has more living
  players on a point than the other owns it; a tie changes nothing. Each point
  a team owns gives it victory points every second. The first team to reach
  `pool` (1000) wins the round. An ejector panel next to each point, used by
  a player (a 3 second cast), throws the enemies standing on its point off it
  and gives the team a burst of victory points for each; it then needs to cool
  down. The first team to win two rounds wins the match; the sides swap ends each
  round (`side/2`), at most three rounds are played.

  ## Phases

      idle -> fight(1) -> round_over -> prep -> fight(2) -> round_over -> prep -> fight(3) -> over

    * `fight`: points count, panels work;
    * `round_over` (`round_end_ms`): the winner is shown, nobody can be hurt;
    * `prep` (`between_prep_ms`): the sides have swapped, the teams are back at
      their starts, nobody can be hurt;
    * `over`: a team has won (or three rounds are played).

  ## Events (the second element of every result)

  `{:round_started, round, swapped?}`, `{:captured, point, team, previous_owner}`,
  `{:points, %{team => points}}` (only when they changed), `{:panel_ready, point}`,
  `{:panel_fired, point, team, burst, ejected}`, `{:round_won, round, team | :draw}`,
  `{:regroup, round, swapped?}` (the next round's sides: move everybody),
  `{:match_won, team | :draw}`.
  Refusals are `{:error, reason}` and change nothing.
  """

  alias BezgelorWorld.Pvp.Rules

  @points [:center, :east, :west]

  defstruct rules: %{},
            phase: :idle,
            round: 0,
            phase_until: nil,
            last_tick: nil,
            owners: %{center: nil, east: nil, west: nil},
            pool: %{0 => 0, 1 => 0},
            frac: %{0 => 0.0, 1 => 0.0},
            wins: %{0 => 0, 1 => 0},
            scored: %{0 => 0, 1 => 0},
            rounds: [],
            ready_at: %{},
            announced: %{},
            winner: nil

  @type team :: 0 | 1
  @type point :: :center | :east | :west
  @type t :: %__MODULE__{}
  @type presence :: %{point() => %{team() => non_neg_integer()}}

  @doc "The control points, in the order the client's objectives list them."
  def points, do: @points

  @doc "A fresh game; `rules` overrides `Rules.hold/0`."
  @spec new(map()) :: t()
  def new(rules \\ %{}), do: %__MODULE__{rules: Map.merge(Rules.hold(), rules)}

  @doc """
  Which start (0 or 1, an entrance's `team` in the instance data) `team` uses in
  `round`: the sides swap every round.
  """
  @spec side(pos_integer(), team()) :: 0 | 1
  def side(round, team) when rem(round, 2) == 1, do: team
  def side(_round, team), do: 1 - team

  @doc "Do the sides differ from round 1's in `round`?"
  def swapped?(round), do: rem(round, 2) == 0

  @doc "The match starts: round 1 begins (the game type's preparation has just ended)."
  @spec start(t(), integer()) :: {t(), [tuple()]}
  def start(%__MODULE__{phase: :idle} = h, now), do: begin_round(h, 1, now)
  def start(%__MODULE__{} = h, _now), do: {h, []}

  @doc "Is a round being fought?"
  def fighting?(%__MODULE__{phase: :fight}), do: true
  def fighting?(_), do: false

  @doc "The number of control points `team` owns."
  def owned(%__MODULE__{owners: owners}, team),
    do: Enum.count(owners, fn {_p, o} -> o == team end)

  @doc """
  Time passes. `presence` says how many living players of each team stand on
  each point (`%{center: %{0 => 2, 1 => 1}, ...}`; missing means nobody).
  """
  @spec tick(t(), integer(), presence()) :: {t(), [tuple()]}
  def tick(%__MODULE__{phase: :fight} = h, now, presence) do
    dt = max(now - (h.last_tick || now), 0)
    {h, captures} = ownership(h, presence)
    {h, gained} = gain(h, dt)
    {h, ready} = panels_ready(h, now)
    h = %{h | last_tick: now}
    events = captures ++ points_event(h, gained) ++ ready

    case round_leader(h) do
      nil -> {h, events}
      {:win, team} -> finish_round(h, team, now, events)
      :draw -> finish_round(h, :draw, now, events)
    end
  end

  def tick(%__MODULE__{phase: :round_over, phase_until: until, round: round} = h, now, _presence)
      when now >= until do
    next = round + 1

    {%{h | phase: :prep, phase_until: now + h.rules.between_prep_ms},
     [{:regroup, next, swapped?(next)}]}
  end

  def tick(%__MODULE__{phase: :prep, phase_until: until, round: round} = h, now, _presence)
      when now >= until,
      do: begin_round(h, round + 1, now)

  def tick(%__MODULE__{} = h, _now, _presence), do: {h, []}

  @doc """
  A player of `team` uses the ejector panel of `point`; `enemies` is how many
  living players of the other team stand on the point. The enemies are blasted
  off (the script moves them), the team gets `ejector_burst` victory points for
  each, and the panel cools down.
  """
  @spec fire_panel(t(), point(), team(), non_neg_integer(), integer()) ::
          {t(), [tuple()]} | {:error, atom()}
  def fire_panel(%__MODULE__{phase: phase}, _point, _team, _enemies, _now) when phase != :fight,
    do: {:error, :not_fighting}

  def fire_panel(%__MODULE__{}, point, _team, _enemies, _now) when point not in @points,
    do: {:error, :unknown_point}

  def fire_panel(%__MODULE__{} = h, point, team, enemies, now) do
    if now < Map.get(h.ready_at, point, 0) do
      {:error, :not_ready}
    else
      burst = h.rules.ejector_burst * enemies

      h = %{
        h
        | pool: Map.update!(h.pool, team, &(&1 + burst)),
          ready_at: Map.put(h.ready_at, point, now + h.rules.ejector_cooldown_ms),
          announced: Map.put(h.announced, point, false)
      }

      events =
        [{:panel_fired, point, team, burst, enemies}] ++
          if(burst > 0, do: [{:points, h.pool}], else: [])

      case round_leader(h) do
        nil -> {h, events}
        {:win, winner} -> finish_round(h, winner, now, events)
        :draw -> finish_round(h, :draw, now, events)
      end
    end
  end

  @doc """
  The match clock ran out: the team with more rounds wins; level, the one that scored
  more victory points over the whole match (this round's included); level, a draw.
  """
  @spec expire(t()) :: {:win, team()} | :draw
  def expire(%__MODULE__{wins: wins} = h) do
    total = fn t -> h.scored[t] + if(h.phase == :fight, do: h.pool[t], else: 0) end

    cond do
      wins[0] > wins[1] -> {:win, 0}
      wins[1] > wins[0] -> {:win, 1}
      total.(0) > total.(1) -> {:win, 0}
      total.(1) > total.(0) -> {:win, 1}
      true -> :draw
    end
  end

  # -- rounds ------------------------------------------------------------------------------

  defp begin_round(h, round, now) do
    ready = Map.new(@points, &{&1, now + h.rules.ejector_initial_ms})

    h = %{
      h
      | phase: :fight,
        round: round,
        phase_until: nil,
        last_tick: now,
        owners: %{center: nil, east: nil, west: nil},
        pool: %{0 => 0, 1 => 0},
        frac: %{0 => 0.0, 1 => 0.0},
        ready_at: ready,
        announced: Map.new(@points, &{&1, false})
    }

    {h, [{:round_started, round, swapped?(round)}, {:points, h.pool}]}
  end

  # Who leads when a pool is full: the higher pool, then the team owning more
  # points; level on both is a drawn round.
  defp round_leader(%{pool: pool, rules: %{pool: max}} = h) do
    if pool[0] >= max or pool[1] >= max do
      cond do
        pool[0] > pool[1] -> {:win, 0}
        pool[1] > pool[0] -> {:win, 1}
        owned(h, 0) > owned(h, 1) -> {:win, 0}
        owned(h, 1) > owned(h, 0) -> {:win, 1}
        true -> :draw
      end
    end
  end

  defp finish_round(h, winner, now, events) do
    wins = if winner == :draw, do: h.wins, else: Map.update!(h.wins, winner, &(&1 + 1))
    scored = %{0 => h.scored[0] + h.pool[0], 1 => h.scored[1] + h.pool[1]}
    h = %{h | wins: wins, scored: scored, rounds: h.rounds ++ [{h.round, winner}]}
    events = events ++ [{:round_won, h.round, winner}]

    decided =
      cond do
        wins[0] >= h.rules.rounds_to_win ->
          {:win, 0}

        wins[1] >= h.rules.rounds_to_win ->
          {:win, 1}

        h.round >= h.rules.max_rounds ->
          if(wins[0] > wins[1],
            do: {:win, 0},
            else: if(wins[1] > wins[0], do: {:win, 1}, else: :draw)
          )

        true ->
          nil
      end

    case decided do
      nil ->
        {%{h | phase: :round_over, phase_until: now + h.rules.round_end_ms}, events}

      {:win, team} ->
        {%{h | phase: :over, winner: team}, events ++ [{:match_won, team}]}

      :draw ->
        {%{h | phase: :over, winner: :draw}, events ++ [{:match_won, :draw}]}
    end
  end

  # -- the fight ---------------------------------------------------------------------------

  # The team with strictly more living players on a point owns it.
  defp ownership(h, presence) do
    Enum.reduce(@points, {h, []}, fn point, {h, events} ->
      counts = Map.get(presence, point, %{})
      {red, blue} = {Map.get(counts, 0, 0), Map.get(counts, 1, 0)}
      previous = h.owners[point]

      new =
        cond do
          red > blue -> 0
          blue > red -> 1
          true -> previous
        end

      if new == previous,
        do: {h, events},
        else:
          {%{h | owners: Map.put(h.owners, point, new)},
           events ++ [{:captured, point, new, previous}]}
    end)
  end

  # `point_rate` victory points a second for every point owned (fractions carry over).
  defp gain(h, dt) do
    Enum.reduce([0, 1], {h, false}, fn team, {h, changed} ->
      exact = h.rules.point_rate * owned(h, team) * dt / 1000 + h.frac[team]
      whole = trunc(exact)

      {%{
         h
         | pool: Map.update!(h.pool, team, &(&1 + whole)),
           frac: Map.put(h.frac, team, exact - whole)
       }, changed or whole > 0}
    end)
  end

  defp points_event(h, true), do: [{:points, h.pool}]
  defp points_event(_h, false), do: []

  # A panel whose cooldown is over says so once ("has initialized").
  defp panels_ready(h, now) do
    Enum.reduce(@points, {h, []}, fn point, {h, events} ->
      if now >= Map.get(h.ready_at, point, now + 1) and not h.announced[point],
        do:
          {%{h | announced: Map.put(h.announced, point, true)}, events ++ [{:panel_ready, point}]},
        else: {h, events}
    end)
  end
end
