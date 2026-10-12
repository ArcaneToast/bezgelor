defmodule BezgelorWorld.Scripts.HallsOfTheBloodsworn do
  @moduledoc """
  Halls of the Bloodsworn (world 3449, Hold the Line): the map script of the
  battleground, in the shape of `BezgelorWorld.Scripts.WalatikiTemple` (NF's
  `OnPvpMatchState`, `OnPvpMatchFinish`) with the rules of
  `BezgelorWorld.Pvp.Hold` and the data of the client's tables
  (`priv/data/instances/halls-of-the-bloodsworn.json`, public events 877 and 876).

  What it does, in the order of a match:

    * **load**: the three Control Points (Creature2 73161) and their Ejector Panels
      (73162) stand in the hall; they are invulnerable objects;
    * **preparation**: public events 877 (Hold the Line: the team points, the control
      points, the scoreboard) and 876 (its sub event: "Prepare for Battle", "Fight
      for control!", the three round winners) start; the client's tracker shows
      the prepare phase (LuaEvent `PvP_HTL_PrepPhase`);
    * **in progress**: round 1 begins. Every second the living players on each point
      are counted; the team with more owns it and the owned points give victory points
      (public event objectives 5170 Red and 5171 Blue, 1000 each). A player who
      uses an ejector panel (a 3 second cast, range 5) blasts the enemies on its
      point off it and the team gets a burst of points;
    * **a round ends** when a team has 1000 points: the winner is the owning team
      of the round's objective (5173, 5174, 5203; what the client's tracker reads)
      and `PVP_BG_HALLS_ROUND_WINNER` is sent; nobody can be hurt for a few
      seconds (the truce); then the sides swap ends: everybody is moved to the
      other start (the dead come back), a preparation, and the next round. The first team
      with two rounds wins the match;
    * **time expired** (the game type's 10 minutes): the team with more rounds wins,
      then the one with more points;
    * **finish**: both public events end (the scoreboard is shown); the group finder
      announces the result and pays the rewards.

  The client's own scoreboard column "Secondary Control Points Captured" is the
  `objectives` stat: every player on a point when their team captured it gets one.
  """
  use BezgelorWorld.Script, map: 3449

  alias BezgelorProtocol.Packets.World.Chat.ServerChat
  alias BezgelorWorld.Pvp.{Hold, Rules}
  alias BezgelorWorld.Script.Context

  @event 877
  @sub_event 876
  # Creature2 73161 "Control Point", 73162 "Ejector Panel".
  @control_point 73161
  @panel 73162
  # PublicEventObjective: "Red Team Points" 5170 (team 6), "Blue Team Points" 5171 (team 7).
  @points_objective %{0 => 5170, 1 => 5171}
  # Event 876: the round winners ("Rounds 1/2/3"), the "Prepare for Battle" timers and "Fight for control!".
  @round_objective %{1 => 5173, 2 => 5174, 3 => 5203}
  @prep_objective %{1 => 5157, 2 => 5159, 3 => 5175}
  @fight_objective %{1 => 5158, 2 => 5160, 3 => 5176}
  @prep_first_ms 60_000
  # LuaEvent: PvP_HTL_PrepPhase (75, bool), PVP_BG_HALLS_ROUND_WINNER (106, round, winner team).
  @lua_prep_phase 75
  @lua_round_winner 106
  # The client's texts: "The Red Team has won the round!" 744598 / Blue 744599; "The Central Ejector Panel
  # has initialized!" 744600 (East 744601, West 744602); "The Red Team has activated the Central Ejector
  # Panel!" 750611 (East 750612, West 750613), Blue 750619 (750620, 750621).
  @won_text %{0 => 744_598, 1 => 744_599}
  @ready_text %{center: 744_600, east: 744_601, west: 744_602}
  @fired_text %{
    0 => %{center: 750_611, east: 750_612, west: 750_613},
    1 => %{center: 750_619, east: 750_620, west: 750_621}
  }
  @invulnerable %{invulnerable: true, passive: true, stationary: true}
  @tick_ms 1_000
  # The client enforces the 5 unit cast range; the server tolerates a little drift.
  @range_slack 3.0
  # Players this far above or below a point's floor are not on it.
  @height 8.0

  @doc "The map's public events: the match and its sub event."
  def public_events, do: [@event, @sub_event]

  # -- hooks -------------------------------------------------------------------------------

  @impl true
  def on_load(_ctx) do
    config = config()

    actions =
      for(p <- config.points, do: {:spawn, @control_point, p.position, tag: :points, yaw: 0.0}) ++
        for(p <- config.panels, do: {:spawn, @panel, p.position, tag: :panels, yaw: 0.0}) ++
        [
          {:set_flags, {:spawned, :points}, @invulnerable},
          {:set_flags, {:spawned, :panels}, @invulnerable}
        ]

    {actions, %{hold: Hold.new(), done: false, events?: false, result: nil}}
  end

  @impl true
  def on_pvp_match_state(:initialized, _ctx), do: :ok

  def on_pvp_match_state(:preparation, ctx) do
    s = state(ctx)
    {start, s} = ensure_events(s)
    {start ++ [{:lua_event, :players, @lua_prep_phase, [true]}], s}
  end

  def on_pvp_match_state(:in_progress, ctx) do
    s = state(ctx)
    {start, s} = ensure_events(s)
    {hold, events} = Hold.start(s.hold, Context.now(ctx))

    actions =
      start ++
        [{:public_event, :advance, @sub_event, @prep_objective[1], @prep_first_ms}] ++
        translate_all(events, hold, ctx, %{}) ++ [{:timer, :tick, @tick_ms}]

    {actions, %{s | hold: hold}}
  end

  # The clock ran out: the team with more rounds wins, then the one with more points.
  def on_pvp_match_state(:time_expired, ctx) do
    s = state(ctx)

    winner =
      case Hold.expire(s.hold) do
        {:win, team} -> team
        :draw -> :draw
      end

    {[{:match, :finish, {:pvp, winner, :time_expired}}], %{s | done: true}}
  end

  def on_pvp_match_state(_state, _ctx), do: :ok

  @impl true
  def on_pvp_match_finish(winner, reason, ctx) do
    s = state(ctx)
    result = if winner == :draw or reason == :cancelled, do: :failure, else: :success

    actions = [
      {:cancel_timer, :tick},
      {:pvp, :truce, true},
      {:public_event, :complete, @sub_event, result},
      {:public_event, :complete, @event, result}
    ]

    {actions, %{s | done: true, result: {winner, reason}}}
  end

  @impl true
  def on_timer(:tick, _data, ctx) do
    s = state(ctx)

    if s.done do
      :ok
    else
      config = config()

      {hold, events} =
        Hold.tick(s.hold, Context.now(ctx), presence(ctx, config, s.hold.rules.capture_radius))

      {translate_all(events, hold, ctx, %{}) ++ [{:timer, :tick, @tick_ms}],
       %{s | hold: hold, done: hold.phase == :over}}
    end
  end

  def on_timer(_name, _data, _ctx), do: :ok

  # A player used an Ejector Panel (the client's 3 second cast).
  @impl true
  def on_activate(player, %{creature_id: @panel} = unit, kind, ctx)
      when kind in [:activate, :plain] do
    s = state(ctx)
    config = config()
    rules = s.hold.rules

    cond do
      s.done or not Hold.fighting?(s.hold) ->
        :ok

      player.team == nil ->
        :ok

      Context.distance(player.position, unit.position) > rules.ejector_range + @range_slack ->
        [{:log, :debug, "#{player.name} is too far from the ejector panel"}]

      true ->
        fire(s, player, unit, config, ctx)
    end
  end

  def on_activate(_player, _unit, _kind, _ctx), do: :ok

  # -- the ejector panels ---------------------------------------------------------------------

  defp fire(s, player, unit, config, ctx) do
    point = Enum.min_by(config.panels, &Context.distance(&1.position, unit.position)).point
    spot = Enum.find(config.points, &(&1.id == point))
    radius = s.hold.rules.capture_radius

    enemies =
      for p <- Context.players(ctx),
          p.alive?,
          p.team in [0, 1],
          p.team != player.team,
          on_point?(p, spot.position, radius),
          do: p

    case Hold.fire_panel(s.hold, point, player.team, length(enemies), Context.now(ctx)) do
      {:error, reason} ->
        [{:log, :debug, "#{player.name}: ejector panel #{point} refused (#{reason})"}]

      {hold, events} ->
        extra = %{player: player, enemies: enemies, spot: spot}
        {translate_all(events, hold, ctx, extra), %{s | hold: hold, done: hold.phase == :over}}
    end
  end

  # An enemy stands just outside the point, on the line away from its centre.
  defp ejected_to(%{position: {px, _py, pz}}, {cx, cy, cz}, rules) do
    {dx, dz} = {px - cx, pz - cz}
    len = :math.sqrt(dx * dx + dz * dz)
    {ux, uz} = if len < 0.01, do: {1.0, 0.0}, else: {dx / len, dz / len}
    distance = min(rules.ejector_push, rules.capture_radius + rules.ejector_clearance)
    {cx + ux * distance, cy, cz + uz * distance}
  end

  # -- Hold events to actions ----------------------------------------------------------------

  @doc false
  # The actions of Hold events; `hold` is the state after them. `extra` carries the
  # player and enemies of an ejector use.
  def translate_all(events, hold, ctx, extra),
    do: Enum.flat_map(events, &translate(&1, hold, ctx, extra))

  defp translate({:round_started, round, swapped?}, hold, _ctx, _extra) do
    [
      {:log, :info,
       "round #{round} begins (#{if swapped?, do: "sides swapped", else: "first sides"})"},
      {:pvp, :truce, false},
      {:lua_event, :players, @lua_prep_phase, [false]},
      {:public_event, :activate, @sub_event, @fight_objective[round]},
      {:pvp, :objective, :match, :round_started, nil, round}
    ] ++ points_actions(hold.pool)
  end

  defp translate({:points, pool}, _hold, _ctx, _extra), do: points_actions(pool)

  defp translate({:captured, point, team, previous}, _hold, ctx, _extra) do
    config = config()
    spot = Enum.find(config.points, &(&1.id == point))

    on =
      for p <- Context.players(ctx),
          p.alive?,
          p.team == team,
          on_point?(p, spot.position, Rules.hold().capture_radius),
          do: p

    [{:log, :info, "#{point} point captured by team #{team} (was #{inspect(previous)})"}] ++
      Enum.flat_map(on, fn p ->
        [
          {:pvp, :stat, p.guid, :objectives, 1},
          {:pvp, :objective, p.guid, :point_captured, team, point}
        ]
      end)
  end

  defp translate({:panel_ready, point}, _hold, _ctx, _extra),
    do: [{:packet, :players, ServerChat.system(text(@ready_text[point]))}]

  defp translate({:panel_fired, point, team, burst, ejected}, hold, _ctx, extra) do
    enemies = Map.get(extra, :enemies, [])
    player = Map.get(extra, :player)
    spot = Map.get(extra, :spot)

    pushes =
      if spot,
        do: for(e <- enemies, do: {:push, e.guid, ejected_to(e, spot.position, hold.rules)}),
        else: []

    [
      {:log, :info,
       "team #{team} used the #{point} ejector panel: #{ejected} enemies, #{burst} points"},
      {:packet, :players, ServerChat.system(text(@fired_text[team][point]))}
    ] ++
      pushes ++
      if(player, do: [{:pvp, :objective, player.guid, :ejector, team, burst}], else: [])
  end

  defp translate({:round_won, round, winner}, _hold, _ctx, _extra) do
    event_team = if winner == :draw, do: 0, else: Rules.event_team(winner)
    objective = @round_objective[round]

    [
      {:log, :info, "round #{round} won by #{inspect(winner)}"},
      {:pvp, :truce, true},
      {:public_event, :set, @sub_event, {objective, 100}},
      {:public_event, :owner, @sub_event, {objective, event_team}},
      {:lua_event, :players, @lua_round_winner, [round, event_team]},
      {:pvp, :objective, :match, :round_won, if(winner == :draw, do: nil, else: winner), round}
    ] ++
      if(winner == :draw,
        do: [],
        else: [{:packet, :players, ServerChat.system(text(@won_text[winner]))}]
      )
  end

  defp translate({:regroup, round, _swapped?}, _hold, _ctx, _extra) do
    starts =
      for team <- [0, 1] do
        {:pvp, :start, team, BezgelorData.Instances.team_start(instance(), Hold.side(round, team))}
      end

    starts ++
      [
        {:pvp, :regroup},
        {:lua_event, :players, @lua_prep_phase, [true]},
        {:public_event, :activate, @sub_event, @prep_objective[round]},
        {:public_event, :set, @event, {@points_objective[0], 0}},
        {:public_event, :set, @event, {@points_objective[1], 0}}
      ]
  end

  defp translate({:match_won, winner}, _hold, _ctx, _extra),
    do: [{:match, :finish, {:pvp, winner, :completed}}]

  defp translate(_event, _hold, _ctx, _extra), do: []

  defp points_actions(pool) do
    for team <- [0, 1],
        do:
          {:public_event, :set, @event,
           {@points_objective[team], min(pool[team], Rules.hold().pool)}}
  end

  # -- helpers ---------------------------------------------------------------------------------

  # Players standing on a point: close in the plane, near its floor.
  defp on_point?(%{position: {px, py, pz}}, {cx, cy, cz}, radius),
    do:
      abs(py - cy) <= @height and (px - cx) * (px - cx) + (pz - cz) * (pz - cz) <= radius * radius

  # Living players of each team on each point.
  defp presence(ctx, config, radius) do
    players = for p <- Context.players(ctx), p.alive?, p.team in [0, 1], do: p

    Map.new(config.points, fn point ->
      on = Enum.filter(players, &on_point?(&1, point.position, radius))
      {point.id, %{0 => Enum.count(on, &(&1.team == 0)), 1 => Enum.count(on, &(&1.team == 1))}}
    end)
  end

  # Both public events start once: with the preparation, or with the match if the preparation was missed.
  defp ensure_events(%{events?: true} = s), do: {[], s}

  defp ensure_events(s),
    do:
      {[{:public_event, :start, @event}, {:public_event, :start, @sub_event}],
       %{s | events?: true}}

  defp text(id) do
    case BezgelorData.get_text(id) do
      {:ok, text} when is_binary(text) -> text
      _ -> ""
    end
  end

  # -- data --------------------------------------------------------------------------------------

  defp instance do
    case BezgelorData.Instances.get("halls-of-the-bloodsworn") do
      %{"pvp" => _} = instance -> instance
      _ -> raise "halls-of-the-bloodsworn instance data missing"
    end
  end

  # The control points and panels of the instance data, as tuples.
  defp config do
    pvp = instance()["pvp"]

    %{
      points:
        for(
          p <- pvp["control_points"],
          do: %{id: String.to_atom(p["id"]), position: List.to_tuple(p["position"])}
        ),
      panels:
        for(
          p <- pvp["ejector_panels"],
          do: %{point: String.to_atom(p["point"]), position: List.to_tuple(p["position"])}
        )
    }
  end
end
