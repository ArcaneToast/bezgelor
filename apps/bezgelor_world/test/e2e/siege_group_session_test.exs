defmodule BezgelorWorld.E2E.SiegeGroupSessionTest do
  @moduledoc """
  The Siege of Tempest Refuge (adventure, world 1233, finder map 52, type 2) with five headless clients
  (level 30: Warrior, Medic, Esper, Stalker, Spellslinger): they group up, enter the group's instance (by the
  group finder, and by `!instance enter`) and defend the refuge to the debriefing. Exile clients defend against
  the Dominion (event 173, divisions 57 to 61), Dominion clients against the Exile (event 174, divisions 67 to 71):

    * the adventure's main event and Position Your Troops (204) begin; each client activates one of the five
      Grunts and one of the three flags over the wire (ClientActivateUnit): five deployed starts round one;
    * five rounds (the divisions fixed for the run): in each, the waves of attackers are killed (creature
      damage), the two timed windows (the barrage, the mines) run out, the boss falls. The first round's boss is
      pulled and brought down by a client with the GM damage command on the selected unit. Between rounds the
      regroup (event 78) is answered by a client activating each Grunt (it levels up); the fifth round's end
      begins the finale;
    * the finale: fall back to the generator, hold out against the airstrike (both advanced through the GM
      interface), the debriefing (the scout, the commander, the listening window);
    * the adventure is won: the main event ends in success with the generator never under 90 percent (gold); every
      client gets ServerPublicEventEnd and ServerExperienceGained (and MatchFinished from the finder); five
      medals; no lockout.

  The level gate: a level 29 character queueing for map 52 gets the finder's Level result (the game type admits 30
  and up). The waves are put down by creature damage, not fought; the mechanics of the defence (tanks, saboteurs,
  bunker busters, the bridge to Skywatch, the loss) are zone tests (`script/siege_zone_test.exs`).
  """
  use BezgelorDb.DataCase

  alias BezgelorWorld.{GroupRun, Instances, TestClient}
  alias BezgelorWorld.PublicEvent.Definitions
  alias BezgelorWorld.Zone.Instance

  import GroupRun, only: [damage: 3, until: 2, until: 3]

  @moduletag timeout: 900_000

  @world 1233
  @map 52
  @pace 300

  # The two runs: the defenders' faction and the divisions of the attackers' side that the run is fixed to.
  @exile %{faction: 167, attackers: "dominion", rounds: [57, 58, 59, 60, 61]}
  @dominion %{faction: 166, attackers: "exile", rounds: [67, 68, 69, 70, 71]}

  setup_all do
    {:ok, _} =
      BezgelorProtocol.TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_siege_group_listener
      )

    on_exit(fn -> BezgelorProtocol.TcpListener.stop(:e2e_siege_group_listener) end)
    {:ok, port: BezgelorProtocol.TcpListener.get_port(:e2e_siege_group_listener)}
  end

  setup do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)

    on_exit(fn ->
      Application.delete_env(:bezgelor_world, :gm_commands_for_all)
      Application.delete_env(:bezgelor_world, :siege_rounds)
      :sys.replace_state(BezgelorWorld.Matching.Manager, fn s -> %{s | core: BezgelorWorld.Matching.Core.new()} end)
      for i <- Instances.list(), do: Instances.force_reset(i.key)
    end)

    :ok
  end

  # What the run needs from the instance data: the side's events and objectives, the defenders' Grunt and flag.
  defp cfg(side) do
    adv = BezgelorData.Instances.for_world(@world)["adventure"]
    spec = adv["sides"][side.attackers]
    defenders = spec["defenders"]

    Map.merge(side, %{
      event: spec["main_event"],
      fall_back: spec["fall_back_objective"],
      hold_out: spec["hold_out_objective"],
      debrief_event: spec["debrief_event"],
      debrief: adv["debrief"][defenders],
      grunt: hd(adv["troops"]["grunts"][defenders]),
      rally: adv["troops"]["rally"][defenders],
      events: adv["events"]
    })
  end

  defp map_state(zone) do
    id = Enum.find(Instance.scripts(zone, :list), &(&1.name == "SiegeOfTempestRefuge")).id
    {:ok, state} = Instance.scripts(zone, {:state, id})
    state
  end

  defp status(zone, event, id, wanted, tries),
    do:
      until(
        fn -> GroupRun.objective_status(zone, event, id) == wanted end,
        "objective #{id} of #{event} #{wanted}: #{inspect(GroupRun.objective_status(zone, event, id))}",
        tries
      )

  defp advance(zone, event, id),
    do: assert(:ok = Instance.activity(zone, {:advance, event, id, 1}))

  defp activate(client, guid),
    do: client |> TestClient.send_packet(:client_activate_unit, <<guid::little-32>>) |> tap(fn _ -> Process.sleep(@pace) end)

  defp grunts(zone, cfg), do: zone |> GroupRun.alive(cfg.grunt) |> Enum.sort_by(& &1.entity.guid)

  defp kill_all(zone, killer, ids) do
    for c <- GroupRun.alive(zone, ids), do: Instance.damage_creature(zone, c.entity.guid, killer, 100_000_000)
    Process.sleep(200)
    # (a wave arrives all at once; escorts that come with the next batch are killed when they appear)
    for c <- GroupRun.alive(zone, ids), do: Instance.damage_creature(zone, c.entity.guid, killer, 100_000_000)
  end

  # Each client activates a Grunt, then a flag: the five are deployed.
  defp deploy(zone, clients, cfg) do
    until(fn -> length(grunts(zone, cfg)) == 5 and length(GroupRun.alive(zone, cfg.rally)) == 3 end, "five Grunts and three flags")
    flags = zone |> GroupRun.alive(cfg.rally) |> Enum.sort_by(& &1.entity.guid)

    for {{c, g}, i} <- Enum.with_index(Enum.zip(clients, grunts(zone, cfg))) do
      activate(c, g.entity.guid)
      activate(c, Enum.at(flags, rem(i, 3)).entity.guid)
    end

    until(fn -> map_state(zone).deployed == 5 end, "five deployed")
    until(fn -> map_state(zone).current == hd(cfg.rounds) end, "round one begins")
  end

  # One division, step by step: each step's credited creatures are killed, the others (the timed windows) advanced.
  # `boss_fun` gets the boss's creature ids and does the last step.
  defp play_division(zone, killer, cfg, event, boss_fun) do
    defn = Definitions.get(event)
    chain = hd(cfg.events[to_string(event)]["variants"])["chain"]
    last = chain |> List.flatten() |> List.last()

    for step <- chain do
      until(fn -> Enum.all?(step, &(GroupRun.objective_status(zone, event, &1) in [:active, :succeeded])) end, "event #{event} step #{inspect(step)} active", 200)

      for o <- step, GroupRun.objective_status(zone, event, o) == :active do
        case defn.credit[o] do
          nil ->
            advance(zone, event, o)

          %{kill: ids} ->
            until(fn -> GroupRun.alive(zone, ids) != [] end, "creatures of #{o}", 200)
            if o == last, do: boss_fun.(ids), else: kill_all(zone, killer, ids)
        end
      end

      until(
        fn -> Enum.all?(step, &(GroupRun.objective_status(zone, event, &1) == :succeeded)) or GroupRun.public_event(zone, event) == nil end,
        "event #{event} step #{inspect(step)} done",
        300
      )
    end
  end

  # The regroup (78): each client activates a Grunt (it levels up); five ready and the next round begins.
  defp regroup(zone, clients, cfg) do
    status(zone, 78, 173, :active, 200)
    until(fn -> length(grunts(zone, cfg)) == 5 end, "five Grunts for the regroup", 200)
    for {c, g} <- Enum.zip(clients, grunts(zone, cfg)), do: activate(c, g.entity.guid)
  end

  defp play(zone, [leader | _] = clients, killer, cfg) do
    assert %{status: :active} = GroupRun.public_event(zone, cfg.event)
    until(fn -> GroupRun.public_event(zone, 204) end, "Position Your Troops")
    assert map_state(zone).side == cfg.attackers
    deploy(zone, clients, cfg)

    for {event, round} <- Enum.with_index(cfg.rounds, 1) do
      until(fn -> map_state(zone).current == event end, "division #{event}", 300)

      boss_fun =
        if round == 1 do
          # The first boss is pulled by a client and brought down with the GM damage command on the selected unit.
          fn ids ->
            [boss] = GroupRun.wait_alive(zone, ids)
            leader = damage(leader, boss.entity.guid, 5)
            leader = damage(leader, boss.entity.guid, 100)
            Process.sleep(200)
            kill_all(zone, killer, ids)
            leader
          end
        else
          fn ids -> kill_all(zone, killer, ids) end
        end

      play_division(zone, killer, cfg, event, boss_fun)
      until(fn -> map_state(zone).rounds_done == round end, "round #{round} done", 300)
      if round < length(cfg.rounds), do: regroup(zone, clients, cfg)
    end

    # The finale: fall back to the generator, hold out (timed objectives, advanced), the debriefing.
    status(zone, cfg.event, cfg.fall_back, :active, 300)
    advance(zone, cfg.event, cfg.fall_back)
    status(zone, cfg.event, cfg.hold_out, :active, 200)
    advance(zone, cfg.event, cfg.hold_out)
    until(fn -> GroupRun.public_event(zone, cfg.debrief_event) end, "the debriefing", 200)

    for o <- [cfg.debrief["scout_objective"], cfg.debrief["talk_objective"], cfg.debrief["listen_objective"]] do
      status(zone, cfg.debrief_event, o, :active, 200)
      advance(zone, cfg.debrief_event, o)
    end

    clients
  end

  defp run(ctx, side, enter) do
    cfg = cfg(side)
    Application.put_env(:bezgelor_world, :siege_rounds, cfg.rounds)
    players = GroupRun.players("Siege", 30, cfg.faction)
    {leader, members} = GroupRun.logged_in_group(ctx.port, players)
    clients = enter.([leader | members], players)
    zone = GroupRun.instance_zone(@world, players, cfg.event)
    killer = BezgelorCore.EntityId.player(hd(players).character.id)
    {zone, play(zone, clients, killer, cfg), players, cfg}
  end

  defp assert_won(zone, cfg) do
    assert %{status: :success} = GroupRun.public_event(zone, cfg.event)
    assert map_state(zone).complete and map_state(zone).rounds_done == 5
    assert Enum.all?(Map.values(GroupRun.public_event(zone, cfg.event).medals), &(&1 == 3)), "gold for all five"
  end

  test "a group of five Exile of mixed classes queues for the Siege of Tempest Refuge as a party and defends it to the debriefing",
       ctx do
    {zone, clients, players, cfg} = run(ctx, @exile, &GroupRun.enter_by_finder(&1, &2, 2, @map, @world))
    clients = GroupRun.assert_paid(zone, cfg.event, clients, players, finder: true)
    assert_won(zone, cfg)

    clients = GroupRun.leave_by_finder(clients)
    Enum.each(clients, &TestClient.close/1)
  end

  test "five Exile clients group up, enter the Siege of Tempest Refuge by command and defend it to the debriefing", ctx do
    {zone, clients, players, cfg} = run(ctx, @exile, fn clients, _players -> GroupRun.enter_by_command(clients, @world) end)
    clients = GroupRun.assert_paid(zone, cfg.event, clients, players)
    assert_won(zone, cfg)

    clients = GroupRun.leave_by_command(clients)
    Enum.each(clients, &TestClient.close/1)
  end

  test "five Dominion clients queue for the Siege of Tempest Refuge and defend it against the Exile (event 174) to the debriefing",
       ctx do
    {zone, clients, players, cfg} = run(ctx, @dominion, &GroupRun.enter_by_finder(&1, &2, 2, @map, @world))
    assert cfg.event == 174
    clients = GroupRun.assert_paid(zone, cfg.event, clients, players, finder: true)
    assert_won(zone, cfg)

    clients = GroupRun.leave_by_finder(clients)
    Enum.each(clients, &TestClient.close/1)
  end

  test "a level 29 character is refused the finder's Siege of Tempest Refuge (the adventure is for 30 and up)", ctx do
    low = GroupRun.player("Lowsiege", 9, 1, 29)
    client = GroupRun.enter(ctx.port, low)
    {client, result} = GroupRun.queue_result(client, 2, @map)
    assert result == BezgelorWorld.Matching.Result.code(:level)

    assert BezgelorWorld.Matching.Core.queued_types(BezgelorWorld.Matching.Manager.state(), low.character.id) == []

    TestClient.close(client)
  end
end
