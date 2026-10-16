defmodule BezgelorWorld.Sweep.Player do
  @moduledoc """
  Part B of the coverage sweep: one quest played by a fresh headless character through the real
  listeners and handlers (the day-one bot's session code, `BezgelorWorld.DayOne.Bot.sweep_*`).

  The point is the mechanics, not navigation: the character is raised to the quest's level by GM command,
  teleported (GM) beside each thing it needs, and then does what a client does there:

    * accept: ClientEntityInteract + ClientQuestAccept at a live giver (a GM-free, realistic accept). Quests
      that need earlier quests get those written as completed before the character enters the world
      (recorded as `seeded`); a communicator quest is mentioned by ClientCommunicatorAction. No other
      shortcut exists, so a quest that cannot be accepted this way fails or is skipped, with the reason.
    * each objective, by what `DayOne.Knowledge.plan/1` says it needs: ClientActivateUnitCast /
      ClientActivateUnit on a live target unit and a wait for the cast; talk (ClientEntityInteract);
      kill (a GM kill: `Zone.Instance.damage_creature/4` by the player, so the kill credits the player as
      a fight would); the quest ability (ClientCastObjectiveAbility); a map marker or zone (a move there);
      buying from a vendor.
    * checks per objective: the progress reached the objective's total (the quest log as stored), the client
      was sent a ServerQuestObjectiveUpdate for it, and - for activations of objectives that need more than
      one - a second activation of the same unit did not count again.
    * checks per quest item with a use spell (ItemSpecial): the item arrived, ClientItemUse started its cast,
      and it was used up or went on cooldown.
    * the turn-in at a live receiver (ClientQuestComplete), checked in the log and by the client's
      ServerQuestStateChange.

  Every step has a timeout; a quest that overruns its time budget stops with what it had.
  A result is `%{checks: [%{name, status, detail}]}` with statuses `"pass"`, `"fail"` and `"skipped"`
  (with the reason); objectives and the quest roll the statuses up.
  """

  alias BezgelorDb.Accounts
  alias BezgelorWorld.DayOne.{Bot, Knowledge, LogCapture, Wire}
  alias BezgelorWorld.Quest.{Info, QuestLog, Relations}
  alias BezgelorWorld.Quest.Store, as: QuestStore
  alias BezgelorWorld.Sweep.Scope
  alias BezgelorWorld.Zone.Instance

  @accepted 1
  @achieved 2
  @completed 3

  # CharacterCreation start: Nexus (veteran).
  @veteran 3
  @races %{human: 1, granok: 3, aurin: 4, draken: 5, mechari: 12, chua: 13, mordesh: 16}

  defstruct [:quest, :s, :deadline, :mark, checks: [], objectives: [], notes: [], seeded: [], accept_method: nil]

  # -- one quest ---------------------------------------------------------------------------

  @doc """
  Play `quest` (a `Scope.quests/0` entry) as `faction`. `opts`: `:port`, `:oracle` (default false),
  `:budget_ms` (default 240 s).
  """
  def run(quest, faction, opts) do
    started = System.monotonic_time(:millisecond)
    mark = LogCapture.mark()
    budget = Keyword.get(opts, :budget_ms, 240_000)

    base = %{
      quest: quest.id,
      title: quest.title,
      zone: quest.zone,
      faction: Atom.to_string(faction),
      level: quest.level
    }

    result =
      try do
        case prepare(quest, faction, opts) do
          {:skip, reason} ->
            %{checks: [check("setup", "skipped", reason)], objectives: [], seeded: [], accept_method: nil, notes: []}

          {:ok, p} ->
            p = %{p | deadline: started + budget, mark: mark}

            try do
              p |> play() |> finish_result()
            after
              Bot.sweep_close(p.s)
            end
        end
      rescue
        e ->
          %{
            checks: [check("run", "fail", "crashed: " <> String.slice(Exception.format(:error, e, __STACKTRACE__), 0, 600))],
            objectives: [],
            seeded: [],
            accept_method: nil,
            notes: []
          }
      catch
        :throw, {:sweep_budget, reason} ->
          %{checks: [check("run", "fail", reason)], objectives: [], seeded: [], accept_method: nil, notes: []}

        kind, reason ->
          %{checks: [check("run", "fail", "#{kind}: #{inspect(reason) |> String.slice(0, 300)}")], objectives: [], seeded: [], accept_method: nil, notes: []}
      end

    result
    |> Map.merge(base)
    |> Map.put(:duration_s, Float.round((System.monotonic_time(:millisecond) - started) / 1000, 1))
    |> Map.put(:status, rollup(result.checks ++ Enum.map(result.objectives, &%{status: &1.status})))
    |> Map.put(:server_problems, LogCapture.problems(mark) |> Enum.map(&String.slice(&1, 0, 240)) |> Enum.uniq() |> Enum.take(6))
  end

  defp finish_result(p) do
    %{checks: Enum.reverse(p.checks), objectives: Enum.reverse(p.objectives), seeded: p.seeded, accept_method: p.accept_method, notes: Enum.reverse(p.notes)}
  end

  defp rollup(checks) do
    statuses = Enum.map(checks, & &1.status)

    cond do
      "fail" in statuses -> "fail"
      statuses != [] and Enum.all?(statuses, &(&1 == "skipped")) -> "skipped"
      true -> "pass"
    end
  end

  defp check(name, status, detail), do: %{name: name, status: status, detail: detail}

  defp add(p, name, status, detail), do: %{p | checks: [check(name, status, detail) | p.checks]}

  # -- character -----------------------------------------------------------------------------

  defp prepare(quest, faction, opts) do
    info = quest.info
    race_pref = Info.field(info, :preq_race)
    class = if (c = Info.field(info, :preq_class)) != 0, do: c, else: 1
    faction_id = Scope.faction_id(faction)

    race = if race_pref != 0, do: race_pref, else: Map.fetch!(@races, :human)

    case creation(class, faction_id, race) do
      nil ->
        {:skip, "no CharacterCreation row for race #{race}, class #{class}, faction #{faction_id}"}

      {creation_id, race} ->
        email = "sweep#{System.unique_integer([:positive])}@test.com"
        {:ok, account} = Accounts.create_account(email, "password123")
        key = :crypto.strong_rand_bytes(16)
        {:ok, account} = Accounts.update_session_key(account, Base.encode16(key))

        config = %{
          port: Keyword.fetch!(opts, :port),
          account: account,
          email: email,
          session_key: key,
          creation_id: creation_id,
          class: class,
          class_name: "sweep",
          race: race,
          race_name: "race#{race}",
          faction: faction_id,
          faction_name: Atom.to_string(faction),
          start: @veteran,
          path: 0,
          mode: :fast,
          target_level: 15,
          time_budget_s: 3600,
          worlds: [],
          oracle: Keyword.get(opts, :oracle, false),
          name: "Sw" <> Integer.to_string(rem(System.unique_integer([:positive]), 10_000_000_000))
        }

        s = Bot.sweep_new(config) |> Bot.sweep_connect()
        seeded = seed_prerequisites(s.character_id, info)
        s = Bot.sweep_enter(s)

        level = Enum.max([Info.field(info, :conLevel), Info.field(info, :preq_level), 1])
        s = Bot.sweep_chat(s, "character level #{level}")
        {s, _} = Bot.sweep_pump(s, 1_500)

        {:ok, %__MODULE__{quest: quest, s: s, seeded: seeded}}
    end
  end

  defp creation(class, faction, race) do
    rows =
      BezgelorData.Store.list(:character_creations)
      |> Enum.filter(fn r ->
        g = &(Map.get(r, &1) || Map.get(r, String.to_atom(to_string(&1))))
        g.(:classId) == class and g.(:factionId) == faction and g.(:characterCreationStartEnum) == @veteran and g.(:sex) == 0 and g.(:enabled) != false and g.(:raceId) == race
      end)

    case rows do
      [r | _] -> {Map.get(r, :id) || Map.get(r, :ID), race}
      [] -> nil
    end
  end

  # Earlier quests the quest requires, written as completed before the character enters the world.
  defp seed_prerequisites(character_id, info) do
    for q <- info.prerequisite_quests do
      QuestStore.impl().complete_quest(character_id, %{id: q, state: @completed, flags: 0, objectives: [], reset: nil})
      q
    end
  end

  # -- time ------------------------------------------------------------------------------------

  defp over?(p), do: System.monotonic_time(:millisecond) > p.deadline
  defp guard(p), do: if(over?(p), do: throw({:sweep_budget, "quest time budget used up"}), else: p)

  defp pump(p, ms) do
    {s, _} = Bot.sweep_pump(p.s, ms)
    %{p | s: s}
  end

  # -- the quest -------------------------------------------------------------------------------

  defp play(p) do
    p = accept(p)

    if accepted?(p) do
      p = p |> check_pushed_items() |> run_objectives() |> check_achieved()
      p = if state(p) == @achieved, do: turn_in(p), else: skip_turn_in(p)
      item_checks(p)
    else
      p
    end
  end

  defp accepted?(p), do: state(p) in [@accepted, @achieved, @completed]

  defp state(p), do: QuestLog.quest_state(Bot.sweep_quest_log(p.s), p.quest.id)

  # -- accept ------------------------------------------------------------------------------------

  defp accept(p) do
    q = p.quest
    givers = Relations.givers(q.id)

    place =
      for cid <- givers, pl <- Scope.places(cid), do: {cid, pl}

    cond do
      place != [] ->
        {cid, pl} = Enum.find(place, hd(place), fn {_c, pl} -> pl.world == p.s.world end)
        p = go(p, pl.world, pl.position)

        case live_unit(p, cid, pl.position) do
          nil ->
            add(p, "accept", "fail", "giver #{cid} (#{Knowledge.creature_name(cid)}) is not live near #{inspect(round_pos(pl.position))} in world #{pl.world}")

          unit ->
            p = %{p | accept_method: "giver ClientEntityInteract + ClientQuestAccept"}
            since = p.s.pkt_seq
            s = Bot.sweep_send(p.s, :client_entity_interact, Wire.interact(unit.entity.guid))
            {s, _} = Bot.sweep_await(s, &match?({:server_dialog_start, _}, &1), 8_000)
            s = Bot.sweep_send(s, :client_quest_accept, Wire.quest_accept(q.id))
            {s, got} = Bot.sweep_await(s, &quest_state?(&1, q.id, [@accepted, @achieved]), 12_000)
            p = %{p | s: s}

            if got,
              do: add(p, "accept", "pass", "accepted from #{Knowledge.creature_name(cid)} (#{cid})"),
              else: add(p, "accept", "fail", "no ServerQuestStateChange Accepted from #{Knowledge.creature_name(cid)} (#{cid}); #{refusal_reason(p)}; the giver stood at #{inspect(round_pos(unit.entity.position))} (spawn #{inspect(round_pos(pl.position))}); packets since the interaction: #{ops_since(p, since)}; #{Enum.join(Enum.take(p.notes, 2), " | ")}")
        end

      Info.communicator_received?(q.info) ->
        p = %{p | accept_method: "communicator ClientCommunicatorAction + ClientQuestAccept"}
        s = Bot.sweep_send(p.s, :client_communicator_action, Wire.communicator_action(q.id, true))
        {s, _} = Bot.sweep_pump(s, 800)
        s = Bot.sweep_send(s, :client_quest_accept, Wire.quest_accept(q.id))
        {s, got} = Bot.sweep_await(s, &quest_state?(&1, q.id, [@accepted, @achieved]), 12_000)
        p = %{p | s: s}
        if got, do: add(p, "accept", "pass", "accepted by communicator"), else: add(p, "accept", "fail", "communicator accept refused; #{refusal_reason(p)}")

      true ->
        add(p, "accept", "skipped", "no live quest giver and not a communicator quest")
    end
  end

  # What the log says about why a quest was not accepted (the same checks the server makes).
  defp refusal_reason(p) do
    info = p.quest.info
    level = Bot.sweep_level(p.s)
    log = Bot.sweep_quest_log(p.s)
    givers = Relations.givers(p.quest.id)

    character = BezgelorDb.Characters.get_character(p.s.character_id)

    unit =
      Map.merge(BezgelorWorld.Sweep.Semantics.full_unit(), %{
        level: level,
        race: character.race,
        class: character.class,
        faction: character.faction_id,
        quests: log
      })

    ctx = %{
      visible_creatures: MapSet.new(givers),
      level: level,
      race: character.race,
      class: character.class,
      faction: character.faction_id,
      meets_prerequisite: &BezgelorWorld.Spell.Prerequisite.met?(&1, unit),
      communicator_offers?: fn _ -> false end,
      item: nil,
      shared: false,
      now: DateTime.utc_now()
    }

    said =
      for {_, _level, text} <- LogCapture.since(p.mark), String.contains?(text, "[Quest]") and String.contains?(text, "refused"), do: String.slice(text, 0, 200)

    said = if said == [], do: "", else: "; the server logged: " <> hd(Enum.reverse(said))

    where =
      case Instance.get_entity({p.s.world, p.s.instance}, p.s.guid) do
        {:ok, e} -> "; the zone has the player at #{inspect(round_pos(e.position))}, the bot thinks #{inspect(round_pos(p.s.position))}, world #{p.s.world}"
        _ -> "; the player is not in zone #{inspect({p.s.world, p.s.instance})}"
      end

    near = Instance.creatures_in_range({p.s.world, p.s.instance}, p.s.position, 200.0, true)
    giver_near = Enum.filter(near, &(&1.entity.creature_id in givers))

    where =
      where <>
        "; creatures within 200: #{length(near)}, givers among them: #{inspect(Enum.map(giver_near, &{&1.entity.creature_id, round_pos(&1.entity.position), Map.get(&1, :despawned)}))}"

    said = said <> where

    case QuestLog.accept(log, p.quest.id, ctx) do
      {:error, reason} ->
        "the quest log's own check says #{inspect(reason)} (level #{level}, prerequisite quests #{inspect(info.prerequisite_quests)}, prerequisite #{Info.field(info, :prerequisiteId)})" <> said

      {:ok, _, _} ->
        "the quest log's own check passes with the giver in view; the zone refused" <> said

      other ->
        "unexpected check result #{inspect(other) |> String.slice(0, 100)}" <> said
    end
  end

  # The kinds of packets received since mark `since`, with counts (what the server did instead).
  defp ops_since(p, since) do
    p.s.recent
    |> Enum.filter(fn {n, op, _} -> n > since and op not in [:server_entity_command, :server_entity_create, :server_entity_destroy] end)
    |> Enum.map(&elem(&1, 1))
    |> Enum.frequencies()
    |> Enum.map_join(", ", fn {op, n} -> "#{op}x#{n}" end)
    |> case do
      "" -> "none"
      text -> String.slice(text, 0, 300)
    end
  end

  defp quest_state?({:server_quest_state_change, data}, quest_id, states) do
    {q, st} = Wire.quest_state(data)
    q == quest_id and st in states
  end

  defp quest_state?(_, _, _), do: false

  # -- pushed items ---------------------------------------------------------------------------------

  defp check_pushed_items(p) do
    Enum.reduce(Info.pushed_items(p.quest.info), p, fn {item_id, count}, p ->
      have = bag_items(p) |> Enum.filter(&(&1.item_id == item_id)) |> Enum.map(& &1.quantity) |> Enum.sum()

      cond do
        count < 1 -> add(p, "pushed_item #{item_id}", "skipped", "Quest2 pushes count 0 of item #{item_id}: the server gives nothing (audit: pushed_item_zero_count); the bag holds #{have}")
        have >= count -> add(p, "pushed_item #{item_id}", "pass", "#{have} in the bag")
        true -> add(p, "pushed_item #{item_id}", "fail", "pushed #{count} of item #{item_id}, the bag holds #{have}")
      end
    end)
  end

  defp bag_items(p), do: for(i <- BezgelorDb.Inventory.get_items(p.s.character_id), i.container_type == :bag, do: i)

  # -- objectives -----------------------------------------------------------------------------------

  defp run_objectives(p) do
    p.quest.info.objectives
    |> Enum.with_index()
    |> Enum.reduce(p, fn {o, idx}, p ->
      p = guard(p)
      result = objective(p, o, idx)
      %{result.p | objectives: [Map.delete(result.entry, :p) | result.p.objectives]}
    end)
  end

  defp objective(p, o, idx) do
    plan = Knowledge.plan(o)
    entry = %{id: o.id, index: idx, type: o.type, text: Knowledge.objective_text(o.id), plan: plan_name(plan), count: o.count}
    max = Info.max_progress(o)

    cond do
      Info.optional?(o) ->
        skipped(p, entry, "optional objective")

      Info.undriven?(o) ->
        skipped(p, entry, "undriven hidden objective: completes with the quest")

      done?(p, idx, max) ->
        skipped(p, entry, "already complete (credited by an earlier step)")

      true ->
        {p, checks} = drive(p, o, idx, plan, max)
        status = rollup(checks)
        %{p: p, entry: Map.merge(entry, %{checks: checks, status: status})}
    end
  end

  defp skipped(p, entry, reason),
    do: %{p: p, entry: Map.merge(entry, %{checks: [check("objective", "skipped", reason)], status: "skipped"})}

  defp kind_label({:spell, _}), do: "cast"
  defp kind_label(kind), do: Atom.to_string(kind)

  defp plan_name({kind, _}) when is_atom(kind), do: Atom.to_string(kind)
  defp plan_name({kind, _, _}) when is_atom(kind), do: Atom.to_string(kind)
  defp plan_name(_), do: "unknown"

  defp progress(p, idx) do
    case Map.get(Bot.sweep_quest_log(p.s).quests, p.quest.id) do
      %{objectives: objs} -> Enum.at(objs, idx, 0) || 0
      _ -> 0
    end
  end

  defp done?(p, idx, max), do: progress(p, idx) >= max

  # A ServerQuestObjectiveUpdate for this objective since packet mark `since`.
  defp update_seen?(p, since, idx) do
    Enum.any?(p.s.recent, fn {n, op, data} ->
      n > since and op == :server_quest_objective_update and
        match?({q, i, _} when q == p.quest.id and i == idx, Wire.objective_update(data))
    end)
  end

  # -- driving one objective -------------------------------------------------------------------------

  defp drive(p, o, idx, {kind, ids}, max) when kind in [:kill, :activate, :talk] do
    since = p.s.pkt_seq
    {p, acted, double, stats} = loop_units(p, o, idx, kind, ids, max)
    p = pump(p, 600)
    reached = progress(p, idx)

    checks =
      [
        if(acted == 0,
          do: check("progress", "fail", "no live #{kind_label(kind)} target of #{inspect(Enum.take(ids, 4))} found near its spawn" <> " (#{stats.places} places)"),
          else:
            if(reached >= max,
              do: check("progress", "pass", "#{reached} of #{max} after #{acted} #{kind_label(kind)}s"),
              else: check("progress", "fail", "#{reached} of #{max} after #{acted} #{kind_label(kind)}s" <> stats_text(acted, stats))
            )
        )
      ] ++
        if(reached > 0,
          do: [
            if(update_seen?(p, since, idx),
              do: check("progress_update", "pass", "ServerQuestObjectiveUpdate received"),
              else: check("progress_update", "fail", "progress moved to #{reached} but the client got no ServerQuestObjectiveUpdate for it")
            )
          ],
          else: []
        ) ++ double

    {p, checks}
  end

  defp drive(p, o, idx, {:location, places}, max), do: drive_location(p, o, idx, places, max)

  defp drive(p, o, idx, {:zone, zone_id}, max) do
    case Knowledge.place_in_zone(p.s.world, zone_id, o) do
      {pos, reported} when is_tuple(pos) ->
        since = p.s.pkt_seq
        p = go(p, p.s.world, pos)
        s = Bot.sweep_send(p.s, :client_zone_change, Wire.zone_change(p.s.world_zone || 0, reported))
        p = pump(%{p | s: %{s | world_zone: reported}}, 800)
        moved_checks(p, idx, max, since, "entering zone #{zone_id}")

      _ ->
        {p, [check("progress", "skipped", "no place found in zone #{zone_id}")]}
    end
  end

  defp drive(p, o, idx, {:spell, spell, ids}, max) do
    since = p.s.pkt_seq

    {p, acted, stats} =
      if ids == [] do
        # No target named: the quest ability is cast on nothing, as often as the objective needs.
        Enum.reduce_while(1..min(max, 12), {p, 0, %{places: 0, live: 0}}, fn _, {p, acted, stats} ->
          p = guard(p)

          if progress(p, idx) >= max,
            do: {:halt, {p, acted, stats}},
            else: {:cont, {cast_ability(p, spell, 0), acted + 1, stats}}
        end)
      else
        {p, acted, _double, stats} = loop_units(p, o, idx, {:spell, spell}, ids, max)
        {p, acted, stats}
      end

    p = pump(p, 600)
    {p, checks} = moved_checks(p, idx, max, since, "#{acted} casts of quest ability spell #{spell}")
    {p, checks ++ stats_note(acted, stats, max, progress(p, idx))}
  end

  defp drive(p, o, idx, {:buy, buys}, max) do
    {vendor, index, _item} = hd(buys)
    pl = Scope.places(vendor) |> List.first()

    if pl do
      p = go(p, pl.world, pl.position)
      s = Bot.sweep_chat(p.s, "currency character add credits 5000")
      p = pump(%{p | s: s}, 800)

      case live_unit(p, vendor, pl.position) do
        nil ->
          {p, [check("progress", "fail", "vendor #{vendor} not live near its spawn")]}

        unit ->
          since = p.s.pkt_seq
          s = Bot.sweep_send(p.s, :client_entity_interact, Wire.interact(unit.entity.guid, 0x31))
          {s, _} = Bot.sweep_pump(s, 600)
          s = Bot.sweep_send(s, :client_vendor_purchase, Wire.vendor_purchase(index, max(o.count, 1)))
          p = pump(%{p | s: s}, 1_200)
          moved_checks(p, idx, max, since, "buying from vendor #{vendor}")
      end
    else
      {p, [check("progress", "skipped", "vendor has no spawn")]}
    end
  end

  defp drive(p, _o, _idx, plan, _max), do: {p, [check("objective", "skipped", skip_reason(plan))]}

  defp skip_reason({:event, id}), do: "public event #{id}: the sweep does not run events (covered by the event sessions)"
  defp skip_reason({:reputation, f}), do: "reputation threshold with faction #{f}: needs standing, not an action"
  defp skip_reason({:quest, q}), do: "CompleteQuest #{q}: credited when that quest completes"
  defp skip_reason({:follows_previous, e}), do: "event #{e} completes with the step before it"
  defp skip_reason({:training_room, z}), do: "Combat Training Room #{z}: covered by training_room_session_test"
  defp skip_reason({:unsupported, why}), do: "no generic action: #{why}"
  defp skip_reason(other), do: "no generic action for #{inspect(other) |> String.slice(0, 80)}"

  # Why the loop stopped short: the spawns it could use were exhausted, or the actions did not credit.
  defp stats_text(acted, %{places: places, live: live}) do
    if live <= acted,
      do: " (ran out of targets: #{places} spawn places, #{live} had a live unit to use; each unit once)",
      else: " (#{live} live units found, #{acted} acted on: the actions did not all credit)"
  end

  defp stats_note(_acted, _stats, _max, _reached), do: []

  defp moved_checks(p, idx, max, since, what) do
    reached = progress(p, idx)

    refused =
      p.s.recent
      |> Enum.filter(fn {n, op, _} -> n > since and op == :server_spell_cast_result end)
      |> Enum.map(fn {_, _, data} -> cast_result(data) end)
      |> Enum.frequencies()
      |> Enum.map_join(", ", fn {code, n} -> "0x#{Integer.to_string(code || 0, 16)}x#{n}" end)

    refused = if refused == "", do: "", else: "; casts refused: " <> refused

    checks =
      [
        if(reached >= max,
          do: check("progress", "pass", "#{reached} of #{max} (#{what})"),
          else: check("progress", "fail", "#{reached} of #{max} after #{what}#{refused}")
        )
      ] ++
        if(reached > 0,
          do: [
            if(update_seen?(p, since, idx),
              do: check("progress_update", "pass", "ServerQuestObjectiveUpdate received"),
              else: check("progress_update", "fail", "progress moved to #{reached} but the client got no ServerQuestObjectiveUpdate")
            )
          ],
          else: []
        )

    {p, checks}
  end

  defp drive_location(p, _o, idx, places, max) do
    since = p.s.pkt_seq

    p =
      Enum.reduce_while(places, p, fn {world, pos}, p ->
        p = go(p, world, pos)
        s = Bot.sweep_move_to(p.s, pos)
        p = pump(%{p | s: s}, 900)
        if done?(p, idx, max), do: {:halt, p}, else: {:cont, p}
      end)

    moved_checks(p, idx, max, since, "going to the map marker")
  end

  # Repeatedly act on live units of `ids`, spawn by spawn, until the objective is full, nothing is left or the
  # attempts are used up. Returns {p, actions, double_count_checks}.
  defp loop_units(p, o, idx, kind, ids, max) do
    places =
      for cid <- ids, pl <- Scope.places(cid), do: {cid, pl}

    places = Enum.sort_by(places, fn {_c, pl} -> {pl.world != p.s.world, Knowledge.distance(pl.position, p.s.position)} end)
    places = Enum.take(places, 24)

    total = length(places)

    Enum.reduce_while(places, {p, 0, [], MapSet.new(), 0}, fn {cid, pl}, {p, acted, double, used, missing} ->
      p = guard(p)

      if progress(p, idx) >= max do
        {:halt, {p, acted, double, used, missing}}
      else
        p = go(p, pl.world, pl.position)

        case live_unit(p, cid, pl.position, used) do
          nil ->
            {:cont, {p, acted, double, used, missing + 1}}

          unit ->
            guid = unit.entity.guid
            before = progress(p, idx)
            p = act(p, kind, unit)
            after1 = progress(p, idx)
            used = MapSet.put(used, guid)

            {p, double} =
              if kind == :activate and o.count > 1 and after1 > before and after1 < max and double == [] do
                p2 = act(p, :activate, unit)
                after2 = progress(p2, idx)

                result =
                  if after2 > after1,
                    do: check("no_double_count", "fail", "activating the same unit (#{cid}) twice counted twice: #{after1} -> #{after2} of #{max}"),
                    else: check("no_double_count", "pass", "a second activation of the same unit (#{cid}) did not count (#{after1} -> #{after2})")

                {p2, [result]}
              else
                {p, double}
              end

            {:cont, {p, acted + 1, double, used, missing}}
        end
      end
    end)
    |> then(fn {p, acted, double, _, missing} -> {p, acted, double, %{places: total, live: total - missing}} end)
  end

  defp cast_ability(p, spell, target) do
    s = Bot.sweep_send(p.s, :client_cast_objective_ability, Wire.cast_objective_ability(p.s.seq, spell, target))
    cast_time = BezgelorData.Store.get(:spells, spell) |> then(fn {:ok, sp} -> sp.cast_time || 0; _ -> 0 end)
    pump(%{p | s: %{s | seq: s.seq + 1}}, min(cast_time, 10_000) + 1500)
  end

  defp act(p, {:spell, spell}, unit), do: cast_ability(p, spell, unit.entity.guid)

  defp act(p, :talk, unit) do
    s = Bot.sweep_send(p.s, :client_entity_interact, Wire.interact(unit.entity.guid))
    pump(%{p | s: s}, 900)
  end

  defp act(p, :activate, unit) do
    cid = unit.entity.creature_id
    guid = unit.entity.guid

    s =
      cond do
        Knowledge.activatable?(cid) -> Bot.sweep_send(p.s, :client_activate_unit_cast, Wire.activate_unit(p.s.seq, guid))
        Knowledge.usable?(cid) -> Bot.sweep_send(p.s, :client_activate_unit, Wire.activate_plain(guid))
        true -> Bot.sweep_send(p.s, :client_entity_interact, Wire.interact(guid))
      end

    cast_time = Map.get(Knowledge.creature(cid) || %{}, :activateSpellCastTime, 0) || 0
    pump(%{p | s: %{s | seq: s.seq + 1}}, min(cast_time, 10_000) + 1_200)
  end

  # The GM kill: the player deals lethal damage in the zone (credit, loot and quest events as a fight's).
  defp act(p, :kill, unit) do
    zone = {p.s.world, p.s.instance}
    _ = Instance.damage_creature(zone, unit.entity.guid, p.s.guid, 10_000_000)
    pump(p, 900)
  end

  # -- finding things -------------------------------------------------------------------------------------

  # Move the character beside a place: GM teleport (the sweep is about mechanics, not navigation).
  defp go(p, world, {x, y, z} = pos) do
    cond do
      world == p.s.world and Knowledge.distance(p.s.position, pos) < 30 ->
        p

      true ->
        since = p.s.pkt_seq
        s = Bot.sweep_teleport(p.s, world, {x + 2.0, y, z})

        said =
          for {n, op, data} <- s.recent, n > since, op in [:server_chat, :server_generic_error], do: if(op == :server_chat, do: Wire.chat_text(data), else: "generic error " <> Base.encode16(data))

        p = %{p | notes: ["teleport to world #{world} #{inspect(round_pos({x, y, z}))}: now at #{inspect(round_pos(s.position))}, server said #{inspect(said)}" | p.notes]}
        p = pump(%{p | s: s}, 600)
        s = p.s
        Process.delete(:day_one_relocated)
        Process.delete(:day_one_change_world)
        # The client reports where it landed (ClientEntityCommand), as it does after a teleport.
        s = Bot.sweep_move_to(s, s.position)
        pump(%{p | s: s}, 600)
    end
  end

  defp live_unit(p, cid, position, used \\ MapSet.new()) do
    p.s
    |> Bot.sweep_creatures_near(position, 60.0, false)
    |> Enum.filter(&(&1.entity.creature_id == cid and Bot.sweep_alive?(&1) and not MapSet.member?(used, &1.entity.guid)))
    |> Enum.min_by(&Knowledge.distance(&1.entity.position, position), fn -> nil end)
  end

  defp round_pos({x, y, z}), do: {round(x), round(y), round(z)}

  # -- after the objectives -----------------------------------------------------------------------------------

  defp check_achieved(p) do
    case state(p) do
      @achieved -> add(p, "achieved", "pass", "every objective complete: the quest is achieved")
      @completed -> add(p, "achieved", "pass", "quest already complete")
      st -> add(p, "achieved", "fail", "quest still in state #{inspect(st)} after the objectives (progress #{Enum.join(progress_all(p), ", ")})")
    end
  end

  defp progress_all(p) do
    case Map.get(Bot.sweep_quest_log(p.s).quests, p.quest.id) do
      %{objectives: o} -> o
      _ -> []
    end
  end

  defp skip_turn_in(p), do: add(p, "turn_in", "skipped", "quest not achieved")

  defp turn_in(p) do
    q = p.quest
    receivers = Relations.receivers(q.id)
    places = for cid <- receivers, pl <- Scope.places(cid), do: {cid, pl}

    cond do
      places == [] and Info.communicator_received?(q.info) ->
        complete(p, true)

      places == [] ->
        add(p, "turn_in", "skipped", "no live receiver")

      true ->
        {cid, pl} = Enum.find(places, hd(places), fn {_c, pl} -> pl.world == p.s.world end)
        p = go(p, pl.world, pl.position)

        case live_unit(p, cid, pl.position) do
          nil ->
            add(p, "turn_in", "fail", "receiver #{cid} (#{Knowledge.creature_name(cid)}) not live near #{inspect(round_pos(pl.position))}")

          unit ->
            s = Bot.sweep_send(p.s, :client_entity_interact, Wire.interact(unit.entity.guid))
            {s, _} = Bot.sweep_await(s, &match?({:server_dialog_start, _}, &1), 8_000)
            complete(%{p | s: s}, false)
        end
    end
  end

  defp complete(p, communicator) do
    q = p.quest

    reward =
      q.info.rewards
      |> Map.values()
      |> Enum.filter(&(Map.get(&1, :flags, 0) != 0))
      |> Enum.sort_by(& &1.id)
      |> List.first()
      |> then(&if(&1, do: &1.id, else: 0))

    s = Bot.sweep_send(p.s, :client_quest_complete, Wire.quest_complete(q.id, reward, communicator))
    {s, got} = Bot.sweep_await(s, &quest_state?(&1, q.id, [@completed]), 12_000)
    p = %{p | s: s}

    cond do
      got && state(p) == @completed -> add(p, "turn_in", "pass", "quest turned in")
      got -> add(p, "turn_in", "fail", "client told Completed but the stored log says #{inspect(state(p))}")
      true -> add(p, "turn_in", "fail", "no ServerQuestStateChange Completed after ClientQuestComplete")
    end
  end

  # -- quest items ------------------------------------------------------------------------------------------------

  defp item_checks(p) do
    pushed = for {id, _} <- Info.pushed_items(p.quest.info), do: id

    pushed
    |> Enum.uniq()
    |> Enum.reduce(p, fn item_id, p ->
      special = BezgelorData.Store.get_item_special(item_id)

      cond do
        special == nil or Map.get(special, :spell4IdOnActivate, 0) in [0, nil] ->
          p

        true ->
          item_use(p, item_id, special.spell4IdOnActivate)
      end
    end)
  end

  defp item_use(p, item_id, spell) do
    name = "item_use #{item_id}"
    before = bag_items(p) |> Enum.filter(&(&1.item_id == item_id))

    case before do
      [] ->
        add(p, name, "skipped", "item #{item_id} is no longer in the bag (used up by the quest)")

      [item | _] ->
        qty0 = {item.quantity, item.charges}
        since = p.s.pkt_seq
        s = Bot.sweep_send(p.s, :client_item_use, Wire.item_use(p.s.seq, item.slot, p.s.guid))
        p = %{p | s: %{s | seq: s.seq + 1}}
        cast_time = BezgelorData.Store.get(:spells, spell) |> then(fn {:ok, sp} -> sp.cast_time || 0; _ -> 0 end)
        p = pump(p, min(cast_time, 10_000) + 1_800)

        started? = Enum.any?(p.s.recent, fn {n, op, _} -> n > since and op in [:server_spell_start, :server_spell_confirm_cast] end)

        refused = Enum.find_value(p.s.recent, fn {n, op, data} -> if n > since and op == :server_spell_cast_result, do: cast_result(data) end)

        p =
          cond do
            started? -> add(p, name <> " cast", "pass", "ClientItemUse started spell #{spell}")
            refused -> add(p, name <> " cast", "fail", "ClientItemUse refused (cast result 0x#{Integer.to_string(refused, 16)})")
            true -> add(p, name <> " cast", "fail", "ClientItemUse started no cast of spell #{spell}")
          end

        after_items = bag_items(p) |> Enum.filter(&(&1.item_id == item_id))
        qty1 = case after_items do [i | _] -> {i.quantity, i.charges}; [] -> :gone end

        cond do
          qty1 != qty0 ->
            add(p, name <> " consumed", "pass", "#{inspect(qty0)} -> #{inspect(qty1)}")

          true ->
            # A clicky without charges costs nothing: a second press must meet the spell's cooldown.
            since2 = p.s.pkt_seq
            s = Bot.sweep_send(p.s, :client_item_use, Wire.item_use(p.s.seq, item.slot, p.s.guid))
            p = pump(%{p | s: %{s | seq: s.seq + 1}}, 600)
            refused2 = Enum.find_value(p.s.recent, fn {n, op, data} -> if n > since2 and op == :server_spell_cast_result, do: cast_result(data) end)

            if refused2,
              do: add(p, name <> " consumed", "pass", "not used up (no charges), the second press was refused: cast result 0x#{Integer.to_string(refused2, 16)} (cooldown)"),
              else: add(p, name <> " consumed", "fail", "the item was neither used up nor put on cooldown (#{inspect(qty0)}, second press not refused)")
        end
    end
  end

  defp cast_result(data) do
    with <<_::little-32, rest::binary>> <- data,
         {:ok, _spell, r} <- BezgelorProtocol.PacketReader.read_bits(BezgelorProtocol.PacketReader.new(rest), 18),
         {:ok, result, _} <- BezgelorProtocol.PacketReader.read_bits(r, 9) do
      result
    else
      _ -> nil
    end
  end
end
