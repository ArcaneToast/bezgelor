defmodule BezgelorWorld.Zone.Duels do
  @moduledoc """
  Duels in a zone instance: the state machine and its rules, as pure
  functions. NexusForever has the messages but no duel logic (its
  `Player.CanAttack` is always false between players); this is designed from
  the client (decompiled handlers, the MatchMaker addon's Duel.lua, GameFormula
  896/953, the localized refusal and result lines) and documented in
  `docs/research/2026-10-11-duels.md`. `BezgelorWorld.Zone.DuelHooks` runs it
  inside the zone process and applies the effects it returns.

  ## Lifecycle

      requested --accept--> countdown --(GameFormula 896, 5 s)--> active --> finished
          |                    |                                      |
          +-decline/expire/    +-anyone leaves (cancelled)            +-1 HP (defeated)
            leave (declined /                                         +-forfeit, left area,
            cancelled)                                                  logout, teleport,
                                                                        death, mount,
                                                                        sanctuary

  Both duelists must be in this zone instance: the challenger's target is
  looked up among the zone's own players, so a target elsewhere is an invalid
  duel target.

  ## Effects

  Every transition returns `{duels, effects}`; effects are data:

  - `{:send, guid, packet}`: one player;
  - `{:onlookers, {a, b}, packet}`: the players near either duelist, not the
    duelists themselves (the client prints "X has challenged Y" / "X has
    defeated Y" for them);
  - `{:timer, duel_id, kind, ms}` / `{:cancel_timer, ref}`: the zone schedules
    `{:duel_timer, duel_id, kind}` and hands the ref back (`put_timer/4`);
  - `{:dismount, guid}`, `{:opponent, guid, other | nil}` (the spell pipeline's
    view of who may hurt whom), `{:release, guid, from_guid}` (drop the
    lasting effects `from_guid` put on `guid`);
  - `{:flag, :spawn, duel_id, position, faction}` / `{:flag, :destroy, guid}`:
    the duel flag (Creature2 47128 Exile / 47130 Dominion "Duel Flag") at the
    centre of the area;
  - `{:check_position, guid}`: run `moved/4` with where the player is now;
  - `{:event, name, summary}`: for logs, telemetry and the duel history.
  """

  alias BezgelorProtocol.Packets.World.{
    ServerDuelCancelWarning,
    ServerDuelChallenge,
    ServerDuelCountdown,
    ServerDuelLeftArea,
    ServerDuelResult,
    ServerDuelStart
  }

  # -- values (docs/design/designed-values.md, "Duels") -------------------------

  # The accept prompt has no client timeout (Duel.lua closes it only on a
  # state change), so the server expires requests.
  @request_timeout_ms 30_000
  # "You are too far away from that player to duel." (failure 8).
  @initiate_range 40.0
  # The area around the flag (horizontal distance).
  @boundary_radius 50.0
  # Client values: GameFormula 896 (DuelAccepted's countdown, default 5000 in
  # the client) and 953 (DuelLeftArea's time remaining).
  @game_formula_countdown 896
  @game_formula_left_area 953
  @default_countdown_ms 5_000
  @default_left_area_ms 10_000

  # Creature2 "Exile Duel Flag" / "Dominion Duel Flag" (PVP Object, Simple).
  @flag_exile 47128
  @flag_dominion 47130
  @faction_dominion 166

  # ServerDuelFailure reasons (NexusForever DuelFailureReason; the client's lines).
  @failures %{
    you_have_request_pending: 1,
    player_has_request_pending: 2,
    you_in_combat: 3,
    player_in_combat: 4,
    you_dueling: 5,
    player_dueling: 6,
    cannot_duel_now: 7,
    too_far: 8,
    same_faction_only: 9,
    another_phase: 10,
    ignoring_you: 11,
    invalid_target: 12,
    cannot_duel_here: 13,
    player_cannot_duel_there: 14,
    ignoring_duels: 15,
    you_dead: 16,
    player_dead: 17,
    cross_faction_group: 18
  }

  # ServerDuelResult reasons (NexusForever DuelFinishReason).
  @reasons %{defeated: 0, left_area: 1, forfeit: 2, forfeit_other: 3, declined: 4, cancelled: 5}

  defstruct duels: %{}, by_player: %{}, next_id: 1, zones: %{}

  @type guid :: non_neg_integer()
  @type phase :: :requested | :countdown | :active

  @type duel :: %{
          id: pos_integer(),
          challenger: guid(),
          opponent: guid(),
          names: %{guid() => String.t()},
          character_ids: %{guid() => non_neg_integer()},
          faction: non_neg_integer(),
          phase: phase(),
          requested_at: integer(),
          accepted_at: integer() | nil,
          started_at: integer() | nil,
          center: {float(), float(), float()} | nil,
          flag: guid() | nil,
          outside: MapSet.t(guid()),
          timers: %{term() => reference()}
        }

  @typedoc """
  A player as the rules see it (built by the zone):
  `%{guid, character_id, name, faction, position, alive?, in_combat?,
  ignoring_duels?, sanctuary?, ignoring?: (character_id -> boolean)}`.
  """
  @type view :: map()

  @type t :: %__MODULE__{}

  @spec new() :: t()
  def new, do: %__MODULE__{}

  @doc "ServerDuelFailure reason codes by name."
  def failures, do: @failures
  @doc "ServerDuelResult reason codes by name."
  def reasons, do: @reasons
  def boundary_radius, do: @boundary_radius
  def initiate_range, do: @initiate_range
  def request_timeout_ms, do: @request_timeout_ms

  @doc "The countdown (GameFormula 896 dataint0; the client counts down from the same value)."
  def countdown_ms, do: game_formula(@game_formula_countdown, @default_countdown_ms)

  @doc "The time to get back into the area (GameFormula 953 dataint0; the client's warning shows it)."
  def left_area_ms, do: game_formula(@game_formula_left_area, @default_left_area_ms)

  defp game_formula(id, default) do
    case BezgelorData.Store.get_game_formula(id) do
      {:ok, %{dataint0: ms}} when is_integer(ms) and ms > 0 -> ms
      _ -> default
    end
  rescue
    _ -> default
  end

  # -- queries ------------------------------------------------------------------

  @doc "The duel `guid` is in (any phase), or nil."
  @spec duel_of(t(), guid()) :: duel() | nil
  def duel_of(%__MODULE__{} = ds, guid) do
    case Map.get(ds.by_player, guid) do
      nil -> nil
      id -> Map.get(ds.duels, id)
    end
  end

  @doc "The duel with `id`, or nil."
  def get(%__MODULE__{} = ds, id), do: Map.get(ds.duels, id)

  @doc "All duels."
  def list(%__MODULE__{} = ds), do: Map.values(ds.duels)

  @doc "`guid`'s opponent while their duel is active (blows land), else nil."
  @spec opponent(t(), guid()) :: guid() | nil
  def opponent(ds, guid) do
    case duel_of(ds, guid) do
      %{phase: :active} = d -> other(d, guid)
      _ -> nil
    end
  end

  @doc "Players in an active duel: they count as in combat (no out-of-combat regeneration)."
  @spec active_duelists(t()) :: MapSet.t(guid())
  def active_duelists(%__MODULE__{} = ds) do
    for {_id, %{phase: :active} = d} <- ds.duels,
        g <- [d.challenger, d.opponent],
        into: MapSet.new(),
        do: g
  end

  @doc "The world zone the zone last saw `guid` in (ClientZoneChange), or nil."
  def world_zone(%__MODULE__{} = ds, guid), do: Map.get(ds.zones, guid)

  @doc "Remember the world zone `guid` is in."
  def put_world_zone(%__MODULE__{} = ds, guid, zone_id),
    do: %{ds | zones: Map.put(ds.zones, guid, zone_id)}

  @doc "Store a timer's ref (from a `{:timer, ...}` effect)."
  def put_timer(%__MODULE__{} = ds, id, kind, ref) do
    case Map.get(ds.duels, id) do
      nil -> ds
      d -> put_duel(ds, %{d | timers: Map.put(d.timers, kind, ref)})
    end
  end

  @doc "Store the duel flag's unit id."
  def put_flag(%__MODULE__{} = ds, id, guid) do
    case Map.get(ds.duels, id) do
      nil -> ds
      d -> put_duel(ds, %{d | flag: guid})
    end
  end

  # -- rules for the spell pipeline -----------------------------------------------

  @doc """
  Can `caster` hurt `victim` because they are duelling each other? Units carry
  `:duel_opponent` (the guid of the player they're duelling, set while the duel
  is active). A pet (`:owner_guid`) fights for its owner: a duellist's pets and
  its opponent's are hostile to each other and to the other duellist.
  """
  @spec hostile?(map(), map()) :: boolean()
  def hostile?(victim, caster) do
    opp = duel_opponent(victim)
    opp != nil and opp == owner(caster)
  end

  @doc """
  Would `caster` affecting `target` interfere with a duel? While duelling, a
  player is affected only by itself, its opponent (and their pets) and
  creatures: heals, shields and buffs from other players are refused. A
  duellist may still help others.
  """
  @spec interferes?(map(), map()) :: boolean()
  def interferes?(target, caster) do
    target_owner = owner(target)
    caster_owner = owner(caster)

    cond do
      target_owner == caster_owner -> false
      Map.get(caster, :type) == :creature and Map.get(caster, :owner_guid) == nil -> false
      duel_opponent(target) != nil -> duel_opponent(target) != caster_owner
      true -> false
    end
  end

  defp duel_opponent(unit), do: Map.get(unit, :duel_opponent)
  defp owner(unit), do: Map.get(unit, :owner_guid) || Map.get(unit, :guid)

  # -- transitions ----------------------------------------------------------------

  @doc """
  `challenger` challenges `target` (nil when its target isn't a player in this
  zone). `{:ok, duels, effects}` or `{:error, failure}` (a key of
  `failures/0`), checked in the order the reasons are listed in the research
  doc.
  """
  @spec initiate(t(), view(), view() | nil, integer()) :: {:ok, t(), list()} | {:error, atom()}
  def initiate(%__MODULE__{} = ds, challenger, target, now) do
    with :ok <- check_initiate(ds, challenger, target) do
      id = ds.next_id
      c = challenger.guid
      t = target.guid

      duel = %{
        id: id,
        challenger: c,
        opponent: t,
        names: %{c => challenger.name, t => target.name},
        character_ids: %{c => challenger.character_id, t => target.character_id},
        faction: challenger.faction,
        phase: :requested,
        requested_at: now,
        accepted_at: nil,
        started_at: nil,
        center: nil,
        flag: nil,
        outside: MapSet.new(),
        timers: %{}
      }

      ds = %{
        ds
        | next_id: id + 1,
          duels: Map.put(ds.duels, id, duel),
          by_player: ds.by_player |> Map.put(c, id) |> Map.put(t, id)
      }

      packet = %ServerDuelChallenge{challenger_unit_id: c, opponent_unit_id: t}

      {:ok, ds,
       [
         {:send, c, packet},
         {:send, t, packet},
         {:onlookers, {c, t}, packet},
         {:timer, id, :request, @request_timeout_ms},
         {:event, :requested, summary(duel, now)}
       ]}
    end
  end

  defp check_initiate(ds, c, t) do
    cond do
      not c.alive? -> {:error, :you_dead}
      t == nil or t.guid == c.guid -> {:error, :invalid_target}
      busy(ds, c.guid) == :dueling -> {:error, :you_dueling}
      busy(ds, c.guid) == :pending -> {:error, :you_have_request_pending}
      busy(ds, t.guid) == :dueling -> {:error, :player_dueling}
      busy(ds, t.guid) == :pending -> {:error, :player_has_request_pending}
      not t.alive? -> {:error, :player_dead}
      c.sanctuary? -> {:error, :cannot_duel_here}
      t.sanctuary? -> {:error, :player_cannot_duel_there}
      c.faction != t.faction -> {:error, :same_faction_only}
      c.in_combat? -> {:error, :you_in_combat}
      t.in_combat? -> {:error, :player_in_combat}
      distance(c.position, t.position) > @initiate_range -> {:error, :too_far}
      ignoring?(t, c) -> {:error, :ignoring_you}
      t.ignoring_duels? -> {:error, :ignoring_duels}
      true -> :ok
    end
  end

  defp busy(ds, guid) do
    case duel_of(ds, guid) do
      nil -> nil
      %{phase: :requested} -> :pending
      _ -> :dueling
    end
  end

  defp ignoring?(target, challenger) do
    case Map.get(target, :ignoring?) do
      fun when is_function(fun, 1) -> fun.(challenger.character_id)
      _ -> false
    end
  end

  @doc """
  `guid` accepts its pending challenge. `positions` (`%{guid => position}`)
  place the flag halfway between the two. Not the challenged player of a
  pending request: `:ignore`.
  """
  @spec accept(t(), guid(), map(), integer()) :: {t(), list()} | :ignore
  def accept(ds, guid, positions, now) do
    case duel_of(ds, guid) do
      %{phase: :requested, opponent: ^guid} = d ->
        center = midpoint(Map.get(positions, d.challenger), Map.get(positions, d.opponent))
        {timer_effects, d} = cancel_timer(d, :request)
        d = %{d | phase: :countdown, accepted_at: now, center: center}

        packet = %ServerDuelCountdown{
          challenger_unit_id: d.challenger,
          opponent_unit_id: d.opponent
        }

        {put_duel(ds, d),
         timer_effects ++
           [
             {:send, d.challenger, packet},
             {:send, d.opponent, packet},
             {:dismount, d.challenger},
             {:dismount, d.opponent},
             {:flag, :spawn, d.id, center, flag_creature(d.faction)},
             {:timer, d.id, :countdown, countdown_ms()},
             {:event, :accepted, summary(d, now)}
           ]}

      _ ->
        :ignore
    end
  end

  @doc "`guid` declines its pending challenge (the challenger \"wins\", reason 4). Else `:ignore`."
  @spec decline(t(), guid(), integer()) :: {t(), list()} | :ignore
  def decline(ds, guid, now) do
    case duel_of(ds, guid) do
      %{phase: :requested, opponent: ^guid} = d ->
        finish(ds, d, d.challenger, guid, :declined, :declined, now)

      _ ->
        :ignore
    end
  end

  @doc """
  `guid` forfeits (ClientDuelForfeit, reason 2). A forfeit before the duel
  starts calls it off: a challenger withdraws (cancelled), the challenged
  player declines.
  """
  @spec forfeit(t(), guid(), integer()) :: {t(), list()} | :ignore
  def forfeit(ds, guid, now) do
    case duel_of(ds, guid) do
      nil ->
        :ignore

      %{phase: :active} = d ->
        finish(ds, d, other(d, guid), guid, :forfeit, :forfeit, now)

      %{phase: :requested, opponent: ^guid} = d ->
        finish(ds, d, d.challenger, guid, :declined, :declined, now)

      d ->
        cancel_duel(ds, d, :withdrawn, now)
    end
  end

  @doc """
  `guid` can't go on (`cause`: `:logout`, `:teleport`, `:death`, `:mount`,
  `:sanctuary`): an active duel is forfeited (reason 3), one not yet started
  is cancelled. Entering a sanctuary with a challenge pending declines it, which
  the client explains ("...because you've entered an area where dueling isn't
  allowed").
  """
  @spec left(t(), guid(), atom(), integer()) :: {t(), list()} | :ignore
  def left(ds, guid, cause, now) do
    case duel_of(ds, guid) do
      nil ->
        :ignore

      %{phase: :active} = d ->
        finish(ds, d, other(d, guid), guid, :forfeit_other, cause, now)

      %{phase: :requested, opponent: ^guid} = d when cause == :sanctuary ->
        finish(ds, d, d.challenger, guid, :declined, cause, now)

      d ->
        cancel_duel(ds, d, cause, now)
    end
  end

  @doc "`winner` brought `loser` to 1 HP: the duel is won (reason 0). Else `:ignore`."
  @spec defeated(t(), guid(), guid(), integer()) :: {t(), list()} | :ignore
  def defeated(ds, loser, winner, now) do
    case duel_of(ds, loser) do
      %{phase: :active} = d ->
        if other(d, loser) == winner,
          do: finish(ds, d, winner, loser, :defeated, :defeated, now),
          else: :ignore

      _ ->
        :ignore
    end
  end

  @doc "Call off duel `id` (a GM action): cancelled, no winner. Else `:ignore`."
  @spec cancel(t(), pos_integer(), atom(), integer()) :: {t(), list()} | :ignore
  def cancel(ds, id, cause, now) do
    case Map.get(ds.duels, id) do
      nil -> :ignore
      d -> cancel_duel(ds, d, cause, now)
    end
  end

  @doc "Would this blow from `attacker` take `victim` to 0? Then the duel ends at 1 HP instead."
  @spec lethal_duel_blow?(t(), guid(), guid() | nil) :: boolean()
  def lethal_duel_blow?(ds, victim, attacker),
    do: attacker != nil and opponent(ds, victim) == attacker

  @doc "A duel timer fired."
  @spec timer(t(), pos_integer(), term(), integer()) :: {t(), list()} | :ignore
  def timer(ds, id, kind, now) do
    case Map.get(ds.duels, id) do
      nil ->
        :ignore

      d ->
        d = %{d | timers: Map.delete(d.timers, kind)}
        ds = put_duel(ds, d)
        fire(ds, d, kind, now)
    end
  end

  defp fire(ds, %{phase: :requested} = d, :request, now), do: cancel_duel(ds, d, :expired, now)

  defp fire(ds, %{phase: :countdown} = d, :countdown, now) do
    d = %{d | phase: :active, started_at: now}
    packet = %ServerDuelStart{challenger_unit_id: d.challenger, opponent_unit_id: d.opponent}

    {put_duel(ds, d),
     [
       {:send, d.challenger, packet},
       {:send, d.opponent, packet},
       {:opponent, d.challenger, d.opponent},
       {:opponent, d.opponent, d.challenger},
       {:check_position, d.challenger},
       {:check_position, d.opponent},
       {:event, :started, summary(d, now)}
     ]}
  end

  defp fire(ds, %{phase: :active} = d, {:left_area, guid}, now) do
    if MapSet.member?(d.outside, guid),
      do: finish(ds, d, other(d, guid), guid, :left_area, :left_area, now),
      else: :ignore
  end

  defp fire(_ds, _d, _kind, _now), do: :ignore

  @doc """
  `guid` is now at `position`. In an active duel, leaving the area starts the
  client's "return or forfeit" countdown (ServerDuelLeftArea and a timer of
  `left_area_ms/0`); coming back stops it (ServerDuelCancelWarning).
  """
  @spec moved(t(), guid(), tuple(), integer()) :: {t(), list()} | :ignore
  def moved(ds, guid, position, now) do
    case duel_of(ds, guid) do
      %{phase: :active, center: center} = d when center != nil ->
        outside? = distance(center, position) > @boundary_radius
        warned? = MapSet.member?(d.outside, guid)

        cond do
          outside? and not warned? ->
            d = %{d | outside: MapSet.put(d.outside, guid)}

            {put_duel(ds, d),
             [
               {:send, guid, %ServerDuelLeftArea{}},
               {:timer, d.id, {:left_area, guid}, left_area_ms()},
               {:event, :left_area, Map.put(summary(d, now), :guid, guid)}
             ]}

          warned? and not outside? ->
            {timer_effects, d} = cancel_timer(d, {:left_area, guid})
            d = %{d | outside: MapSet.delete(d.outside, guid)}
            {put_duel(ds, d), timer_effects ++ [{:send, guid, %ServerDuelCancelWarning{}}]}

          true ->
            :ignore
        end

      _ ->
        :ignore
    end
  end

  # -- ending -----------------------------------------------------------------------

  defp cancel_duel(ds, d, cause, now),
    do: finish(ds, d, d.challenger, d.opponent, :cancelled, cause, now)

  # The duel ends: ServerDuelResult, timers cancelled, flag removed, and for an
  # active duel the opponents released. Results that clear state (cancelled) or
  # concern only the two (declined) go to the duellists only: the client resets
  # *any* receiver's duel state on a cancel.
  defp finish(ds, d, winner, loser, reason, cause, now) do
    ds = %{
      ds
      | duels: Map.delete(ds.duels, d.id),
        by_player: ds.by_player |> Map.delete(d.challenger) |> Map.delete(d.opponent)
    }

    packet = %ServerDuelResult{
      winner_unit_id: winner,
      loser_unit_id: loser,
      reason: Map.fetch!(@reasons, reason)
    }

    onlookers =
      if reason in [:cancelled, :declined], do: [], else: [{:onlookers, {winner, loser}, packet}]

    release =
      if d.phase == :active,
        do: [
          {:opponent, d.challenger, nil},
          {:opponent, d.opponent, nil},
          {:release, d.challenger, d.opponent},
          {:release, d.opponent, d.challenger}
        ],
        else: []

    flag = if d.flag, do: [{:flag, :destroy, d.flag}], else: []
    timers = for {_kind, ref} <- d.timers, do: {:cancel_timer, ref}

    outcome =
      d
      |> summary(now)
      |> Map.merge(%{
        reason: reason,
        cause: cause,
        winner: if(reason == :cancelled, do: nil, else: winner),
        loser: if(reason == :cancelled, do: nil, else: loser)
      })

    {ds,
     timers ++
       [{:send, d.challenger, packet}, {:send, d.opponent, packet}] ++
       onlookers ++ release ++ flag ++ [{:event, :finished, outcome}]}
  end

  # -- helpers ------------------------------------------------------------------------

  defp put_duel(ds, d), do: %{ds | duels: Map.put(ds.duels, d.id, d)}

  defp cancel_timer(d, kind) do
    case Map.pop(d.timers, kind) do
      {nil, _} -> {[], d}
      {ref, timers} -> {[{:cancel_timer, ref}], %{d | timers: timers}}
    end
  end

  defp other(%{challenger: c, opponent: o}, guid), do: if(guid == c, do: o, else: c)

  defp flag_creature(@faction_dominion), do: @flag_dominion
  defp flag_creature(_), do: @flag_exile

  defp midpoint({x1, y1, z1}, {x2, y2, z2}), do: {(x1 + x2) / 2, (y1 + y2) / 2, (z1 + z2) / 2}
  defp midpoint(nil, p), do: p
  defp midpoint(p, _), do: p

  # Horizontal distance: jumping or falling doesn't take a player out of the area.
  @doc false
  def distance({x1, _y1, z1}, {x2, _y2, z2}),
    do: :math.sqrt((x1 - x2) * (x1 - x2) + (z1 - z2) * (z1 - z2))

  def distance(_, _), do: 0.0

  @doc "What logs, telemetry and the duel history need about a duel."
  def summary(d, now) do
    %{
      id: d.id,
      challenger: d.challenger,
      opponent: d.opponent,
      challenger_id: Map.get(d.character_ids, d.challenger),
      opponent_id: Map.get(d.character_ids, d.opponent),
      challenger_name: Map.get(d.names, d.challenger),
      opponent_name: Map.get(d.names, d.opponent),
      phase: d.phase,
      center: d.center,
      requested_at: d.requested_at,
      accepted_at: d.accepted_at,
      started_at: d.started_at,
      now: now,
      duration_ms: if(d.started_at, do: now - d.started_at, else: 0)
    }
  end
end
