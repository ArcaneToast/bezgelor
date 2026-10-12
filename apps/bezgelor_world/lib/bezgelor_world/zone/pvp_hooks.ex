defmodule BezgelorWorld.Zone.PvpHooks do
  @moduledoc """
  A battleground inside its zone instance: who is on which team, whether
  they may hurt each other, the stats of the scoreboard, the death notices
  and the respawn waves. `BezgelorWorld.Matching.Manager` tells the zone about
  the match (`Zone.Instance.pvp/2`: `{:setup, ...}`, `{:state, s}`, `{:time_expired}`,
  `{:finish, winner, reason}`); the map script (`BezgelorWorld.Scripts.WalatikiTemple`)
  runs the objectives.

  The zone state's `:pvp` holds

      %{match_id, map_id, world_id, teams: %{character_id => team}, names,
        state: :initialized | :preparation | :in_progress | :finished,
        wave_ms, wave_ref, finished: nil | {winner, reason},
        stats: %{character_id => %{kills, deaths, assists, ...}},
        damaged_by: %{victim_guid => %{attacker_guid => monotonic ms}}}

  and each member's `player_info` has `:pvp_team` (0 Red, 1 Blue) from entry on.

  ## Rules (docs/research/2026-10-12-battlegrounds.md)

    * Members are hostile to the other team, and only while the match is in
      progress (`hostile?/2`); during the preparation and after the end nobody
      can be hurt.
    * Each member gets the temporary faction of its team (Faction2 391 / 392,
      mutually Reviled) so the client shows the others as enemies; it is
      announced with ServerEntityFaction to everyone in the zone.
    * Death: the dead wait for the next wave (`Pvp.Rules.wave_ms/1`, 30 s in
      Walatiki), then come back at their team's start with full health. The
      client's Death window closes itself for wave respawn matches.
    * Stats (kills, deaths, assists, damage, healing, kill streak) are kept per
      character and mirrored into the map's public event for the scoreboard.
    * Everything is logged with `[Pvp]` and emitted on the event stream
      (`pvp.*`); counters are `[:bezgelor, :pvp, ...]` telemetry.
  """

  alias BezgelorProtocol.Connection
  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World, as: W
  alias BezgelorWorld.Pvp.Rules
  alias BezgelorWorld.Zone.{PublicEvents, ScriptHooks}

  require Logger

  @stat_defaults %{kills: 0, deaths: 0, assists: 0, damage: 0, damage_received: 0, healed: 0, healing_received: 0, kill_streak: 0, objectives: 0}

  # -- queries --------------------------------------------------------------------------------

  @doc "The battleground's state in the zone, or nil."
  def get(state), do: Map.get(state, :pvp)

  @doc "Is this zone instance a battleground?"
  def pvp?(state), do: get(state) != nil

  @doc "The match is in progress and not in a truce (the only time members can hurt each other)."
  def active?(state) do
    case get(state) do
      %{state: :in_progress} = pvp -> not Map.get(pvp, :truce, false)
      _ -> false
    end
  end

  @doc "A player's team, or nil."
  def team_of(state, guid), do: get_in(state, [:player_info, guid, :pvp_team])

  @doc "A player's team faction (391 Red / 392 Blue), or nil outside a match."
  def faction_of(state, guid) do
    case team_of(state, guid) do
      nil -> nil
      team -> Rules.team_faction(team)
    end
  end

  @doc "The unit fields the spell pipeline reads: `%{pvp_team, pvp_active, faction}` (empty outside a match)."
  def unit_fields_of(info) do
    case info[:pvp_team] do
      nil -> %{}
      team -> %{pvp_team: team, pvp_active: info[:pvp_active] == true, faction: Rules.team_faction(team)}
    end
  end

  # Members may hurt each other only while the match is in progress.
  defp set_active(state, active?) do
    players =
      Map.new(state.player_info, fn
        {guid, %{pvp_team: t} = info} when t != nil -> {guid, Map.put(info, :pvp_active, active?)}
        other -> other
      end)

    %{state | player_info: players}
  end

  @doc "Can `attacker` hurt `victim` (both player guids)? Only members of opposite teams in a running match."
  def hit_allowed?(state, victim, attacker) do
    active?(state) and is_integer(attacker) and
      (case {team_of(state, victim), team_of(state, attacker)} do
         {a, b} when a != nil and b != nil -> a != b
         _ -> false
       end)
  end

  @doc """
  The team start for `team`: `%{position, yaw}`, the map script's override
  (`set_start/3`: Halls of the Bloodsworn swaps the ends every round) or else
  the map's instance data.
  """
  def start_of(state, team) do
    case get_in(state, [:pvp, :starts, team]) do
      %{} = start ->
        start

      _ ->
        world = get(state)[:world_id] || state.zone_id
        BezgelorData.Instances.team_start(BezgelorData.Instances.for_world(world), team)
    end
  end

  @doc "The map script moves a team's start (respawn waves and `regroup/2` use it): `%{position: {x, y, z}, yaw: radians}`."
  def set_start(%{pvp: %{} = pvp} = state, team, %{position: _} = start),
    do: Map.put(state, :pvp, Map.update(pvp, :starts, %{team => start}, &Map.put(&1, team, start)))

  def set_start(state, _team, _start), do: state

  @doc """
  A truce between rounds (the map script): nobody can hurt anybody while it
  lasts, as in the preparation. `false` ends it.
  """
  def set_truce(%{pvp: %{state: pvp_state} = pvp} = state, on?) do
    state = Map.put(state, :pvp, Map.put(pvp, :truce, on?))
    Logger.info("[Pvp] match #{pvp.match_id}: truce #{if on?, do: "on", else: "off"}", zone_id: state.zone_id)
    set_active(state, pvp_state == :in_progress and not on?)
  end

  def set_truce(state, _on?), do: state

  @doc """
  Everybody on a team goes to its start (the sides have swapped): the dead come back
  with full health, the living are moved. Both teleport within the instance, so the
  client reloads the map, as it does for a respawn wave.
  """
  def regroup(%{pvp: %{}} = state, effect) do
    Enum.reduce(members(state), state, fn {guid, team, ghost?}, s ->
      if ghost? do
        effect.(s, {:pvp_respawn, guid, team})
      else
        with %{connection: connection} <- s.player_info[guid],
             %{position: position, yaw: yaw} <- start_of(s, team) do
          send(connection, {:teleport_to, %{world_id: s.zone_id, position: position, rotation: {yaw, 0.0, 0.0}, source: :pvp}})
        end

        s
      end
    end)
  end

  def regroup(state, _effect), do: state

  defp members(state), do: for({guid, %{pvp_team: team} = info} <- state.player_info, team != nil, do: {guid, team, Map.get(info, :ghost) != nil})

  # -- messages from the Matching.Manager -------------------------------------------------------

  @doc "A message from the match (see the moduledoc)."
  def message(state, {:setup, setup}, effect) do
    Logger.info("[Pvp] match #{setup.match_id} set up in zone #{state.zone_id}/#{state.instance_id}: #{map_size(setup.teams)} players",
      zone_id: state.zone_id
    )

    pvp = %{
      match_id: setup.match_id,
      map_id: setup.map_id,
      world_id: setup.world_id,
      teams: setup.teams,
      names: setup.names,
      state: :initialized,
      prep_ms: setup.prep_ms,
      match_ms: setup.match_ms,
      wave_ms: setup.wave_ms,
      wave_ref: nil,
      finished: nil,
      started_at: nil,
      event_id: event_id(setup.world_id),
      stats: Map.new(setup.teams, fn {cid, _} -> {cid, @stat_defaults} end),
      damaged_by: %{},
      truce: false,
      starts: %{}
    }

    state = Map.put(state, :pvp, pvp)
    # Players already inside (a GM test) join their teams now.
    state = Enum.reduce(Map.keys(state.player_info), state, &entered(&2, &1, effect))
    ScriptHooks.pvp_state(state, :initialized, effect)
  end

  def message(%{pvp: %{} = pvp} = state, {:state, new_state}, effect) do
    Logger.info("[Pvp] match #{pvp.match_id}: #{new_state}", zone_id: state.zone_id)
    pvp = %{pvp | state: new_state}
    pvp = if new_state == :in_progress, do: schedule_wave(%{pvp | started_at: now()}), else: pvp
    state = state |> Map.put(:pvp, pvp) |> set_active(new_state == :in_progress and not Map.get(pvp, :truce, false))
    ScriptHooks.pvp_state(state, new_state, effect)
  end

  def message(%{pvp: %{}} = state, {:time_expired}, effect), do: ScriptHooks.pvp_state(state, :time_expired, effect)

  def message(%{pvp: %{} = pvp} = state, {:finish, winner, reason}, effect) do
    cancel_wave(pvp)
    pvp = %{pvp | state: :finished, finished: {winner, reason}, wave_ref: nil}
    state = state |> Map.put(:pvp, pvp) |> set_active(false)
    state = ScriptHooks.pvp_finish(state, winner, reason, effect)

    # Nobody stays dead for the rest of the close timer: the dead come back at their start.
    state =
      Enum.reduce(dead_members(state), state, fn {guid, team}, s -> effect.(s, {:pvp_respawn, guid, team}) end)

    # The scoreboard's numbers go to the Matching.Manager for the rewards.
    BezgelorWorld.Matching.Manager.pvp_report({state.zone_id, state.instance_id}, report(state))
    state
  end

  def message(state, message, _effect) do
    Logger.debug("[Pvp] message #{inspect(message, limit: 4)} with no match in zone #{state.zone_id}")
    state
  end

  # The map's public event that carries the scoreboard: the first of the instance data's `public_event_ids`.
  defp event_id(world_id) do
    with %{} = instance <- BezgelorData.Instances.for_world(world_id),
         [id | _] <- instance["public_event_ids"] do
      id
    else
      _ -> nil
    end
  end

  # -- players ---------------------------------------------------------------------------------

  @doc """
  A player entered the zone instance: if it is a member of the match it joins
  its team (`:pvp_team`, the temporary faction announced to everyone).
  """
  def entered(state, guid, _effect) do
    with %{teams: teams} <- get(state),
         %{character: %{id: cid}} <- state.player_info[guid],
         team when team in [0, 1] <- Map.get(teams, cid) do
      state = put_in(state.player_info[guid][:pvp_team], team)
      state = put_in(state.player_info[guid][:pvp_active], active?(state))
      Logger.debug("[Pvp] #{inspect(guid)} joined team #{team}", zone_id: state.zone_id, character_id: cid)
      announce_factions(state)
      state
    else
      _ -> state
    end
  end

  # Every member's temporary faction, to everyone (idempotent; a newcomer learns them all).
  defp announce_factions(state) do
    for {guid, %{pvp_team: team}} <- state.player_info, team != nil do
      broadcast(state, %W.ServerEntityFaction{unit_id: guid, faction: Rules.team_faction(team)})
    end

    :ok
  end

  @doc "A player left (logout, teleport out): back to its own faction for the others still here."
  def left(state, guid) do
    case team_of(state, guid) do
      nil ->
        state

      _team ->
        faction = get_in(state, [:player_info, guid, :character, Access.key(:faction_id)]) || 166
        broadcast(state, %W.ServerEntityFaction{unit_id: guid, faction: faction}, guid)
        state
    end
  end

  # -- combat ----------------------------------------------------------------------------------

  @doc "A player hit another for `dealt` health."
  def damaged(state, victim, attacker, dealt) when dealt > 0 do
    if hit_allowed?(state, victim, attacker) do
      state
      |> add_stat(attacker, :damage, dealt)
      |> add_stat(victim, :damage_received, dealt)
      |> note_damage(victim, attacker)
    else
      state
    end
  end

  def damaged(state, _victim, _attacker, _dealt), do: state

  defp note_damage(state, victim, attacker) do
    pvp = get(state)
    by = Map.update(pvp.damaged_by, victim, %{attacker => now()}, &Map.put(&1, attacker, now()))
    Map.put(state, :pvp, %{pvp | damaged_by: by})
  end

  @doc "A player healed another for `amount` health (what was actually restored)."
  def healed(state, healer, target, amount) when amount > 0 do
    cond do
      not pvp?(state) -> state
      team_of(state, healer) == nil -> state
      true -> state |> add_stat(healer, :healed, amount) |> add_stat(target, :healing_received, amount)
    end
  end

  def healed(state, _healer, _target, _amount), do: state

  @doc """
  A player died: deaths and kills and assists, the kill streak, the death notice
  to the whole match and the event stream. The dead come back with the next wave.
  """
  def died(state, guid, attacker, _effect) do
    with %{state: :in_progress} <- get(state),
         victim_team when victim_team != nil <- team_of(state, guid) do
      killer_ok? = is_integer(attacker) and team_of(state, attacker) not in [nil, victim_team]
      state = add_stat(state, guid, :deaths, 1) |> reset_streak(guid)

      assists =
        if killer_ok?,
          do: assisters(state, guid, attacker),
          else: []

      state =
        if killer_ok? do
          state
          |> add_stat(attacker, :kills, 1)
          |> bump_streak(attacker)
          |> then(fn s -> Enum.reduce(assists, s, &add_stat(&2, &1, :assists, 1)) end)
        else
          state
        end

      notify_kill(state, guid, if(killer_ok?, do: attacker), victim_team)
      emit_kill(state, guid, attacker, killer_ok?, assists)
      pvp = get(state)
      Map.put(state, :pvp, %{pvp | damaged_by: Map.delete(pvp.damaged_by, guid)})
    else
      _ -> state
    end
  end

  # Players who damaged the victim in the assist window (not the killer).
  defp assisters(state, victim, killer) do
    cutoff = now() - Rules.assist_window_ms()

    state
    |> get()
    |> Map.fetch!(:damaged_by)
    |> Map.get(victim, %{})
    |> Enum.filter(fn {guid, at} -> guid != killer and at >= cutoff and team_of(state, guid) == team_of(state, killer) end)
    |> Enum.map(&elem(&1, 0))
  end

  defp notify_kill(state, victim, killer, victim_team) do
    packet = %W.ServerMatchingPvpKillNotification{
      killer: identity(state, killer),
      victim: identity(state, victim),
      victim_team: victim_team,
      death_reason: if(killer, do: 0, else: 2)
    }

    broadcast_members(state, packet)
  end

  defp identity(_state, nil), do: {:other, 0}

  defp identity(state, guid) do
    case get_in(state, [:player_info, guid, :character]) do
      %{id: id} = c -> {:player, 1, id, Map.get(c, :class, 0)}
      _ -> {:other, 0}
    end
  end

  defp emit_kill(state, victim, killer, killer_ok?, assists) do
    pvp = get(state)

    if killer_ok? do
      Bezgelor.Events.emit(:pvp_kill, %{
        character_id: cid(state, killer),
        victim_character_id: cid(state, victim),
        match_id: pvp.match_id,
        killer_team: team_of(state, killer),
        assists: Enum.map(assists, &cid(state, &1)),
        world_id: state.zone_id,
        instance_id: state.instance_id
      })
    end

    :telemetry.execute([:bezgelor, :pvp, :death], %{count: 1}, %{match_id: pvp.match_id, killed_by_player: killer_ok?})
  end

  # -- respawn waves -----------------------------------------------------------------------------

  defp schedule_wave(%{wave_ms: ms} = pvp) do
    ref = Process.send_after(self(), {:pvp, :wave}, ms)
    %{pvp | wave_ref: ref}
  end

  defp cancel_wave(%{wave_ref: ref}) when is_reference(ref), do: Process.cancel_timer(ref)
  defp cancel_wave(_), do: :ok

  @doc "The wave timer fired: everyone dead on a team comes back at its start."
  def wave(%{pvp: %{state: :in_progress} = pvp} = state, effect) do
    state = Map.put(state, :pvp, schedule_wave(%{pvp | wave_ref: nil}))

    dead = dead_members(state)

    if dead != [], do: Logger.info("[Pvp] match #{pvp.match_id}: respawn wave for #{length(dead)}", zone_id: state.zone_id)
    :telemetry.execute([:bezgelor, :pvp, :wave], %{count: length(dead)}, %{match_id: pvp.match_id})

    Enum.reduce(dead, state, fn {guid, team}, s -> effect.(s, {:pvp_respawn, guid, team}) end)
  end

  def wave(state, _effect), do: state

  # Members of a team who are dead (ghosts), as `{guid, team}`.
  defp dead_members(state) do
    for {guid, %{pvp_team: team, ghost: ghost}} <- state.player_info, team != nil and ghost != nil, do: {guid, team}
  end

  # -- stats -------------------------------------------------------------------------------------

  @doc "Add `amount` to a stat of the player (and mirror it into the public event)."
  def add_stat(state, guid, stat, amount) do
    with %{} = pvp <- get(state),
         cid when is_integer(cid) <- cid(state, guid),
         true <- Map.has_key?(pvp.stats, cid) do
      stats = Map.update!(pvp.stats, cid, fn s -> Map.update(s, stat, amount, &(&1 + amount)) end)
      state = Map.put(state, :pvp, %{pvp | stats: stats})
      PublicEvents.stat(state, pvp_event(pvp), guid, event_stat(stat), amount)
    else
      _ -> state
    end
  end

  # The public event that carries the scoreboard (Walatiki: event 217).
  defp pvp_event(%{event_id: id}), do: id

  defp event_stat(:objectives), do: :custom_0
  defp event_stat(stat), do: stat

  defp bump_streak(state, guid) do
    with %{} = pvp <- get(state), cid when is_integer(cid) <- cid(state, guid) do
      streaks = Map.get(pvp, :streaks, %{})
      n = Map.get(streaks, cid, 0) + 1
      pvp = Map.put(pvp, :streaks, Map.put(streaks, cid, n))
      best = pvp.stats[cid][:kill_streak] || 0
      state = Map.put(state, :pvp, pvp)
      if n > best, do: add_stat(state, guid, :kill_streak, n - best), else: state
    else
      _ -> state
    end
  end

  defp reset_streak(state, guid) do
    with %{} = pvp <- get(state), cid when is_integer(cid) <- cid(state, guid) do
      Map.put(state, :pvp, Map.put(pvp, :streaks, Map.put(Map.get(pvp, :streaks, %{}), cid, 0)))
    else
      _ -> state
    end
  end

  @doc "The final numbers per character, for the rewards."
  def report(state) do
    pvp = get(state)
    Map.new(pvp.stats, fn {cid, s} -> {cid, s} end)
  end

  @doc "A summary for the portal and the tests."
  def info(state) do
    case get(state) do
      nil ->
        nil

      pvp ->
        %{
          match_id: pvp.match_id,
          state: pvp.state,
          truce: Map.get(pvp, :truce, false),
          finished: pvp.finished,
          teams: pvp.teams,
          members: for({guid, %{pvp_team: t, character: c}} <- state.player_info, t != nil, do: %{guid: guid, character_id: c.id, name: c.name, team: t}),
          stats: pvp.stats,
          # The scoreboard's objectives (Walatiki: the masks each team has placed).
          objectives: objectives(state, pvp)
        }
    end
  end

  defp objectives(state, %{event_id: id}) when is_integer(id) do
    case PublicEvents.summaries(state)[id] do
      %{objective_states: states} -> for o <- states, do: %{id: o.id, count: o.count, required: o.required, owner: Map.get(o, :owner)}
      _ -> []
    end
  end

  defp objectives(_state, _pvp), do: []

  # -- helpers -----------------------------------------------------------------------------------

  defp cid(state, guid) do
    case get_in(state, [:player_info, guid, :character]) do
      %{id: id} -> id
      _ -> nil
    end
  end

  defp broadcast(state, %module{} = packet, except \\ nil) do
    data = encode(packet)

    for {guid, %{connection: conn}} <- state.player_info, guid != except,
        do: Connection.send_packet(conn, module.opcode(), data)

    :ok
  end

  # To the members of the match only (death notices).
  defp broadcast_members(state, %module{} = packet) do
    data = encode(packet)

    for {_guid, %{connection: conn, pvp_team: t}} <- state.player_info, t != nil,
        do: Connection.send_packet(conn, module.opcode(), data)

    :ok
  end

  defp encode(%module{} = packet) do
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end

  defp now, do: System.monotonic_time(:millisecond)
end
