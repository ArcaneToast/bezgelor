defmodule BezgelorWorld.E2E.WotwGroupSessionTest do
  @moduledoc """
  War of the Wilds (adventure, world 1393, finder map 55, type 2) with five headless Exile clients
  (level 25: Warrior, Medic, Esper, Stalker, Spellslinger): they group up, enter the group's instance
  (by the group finder, and by `!instance enter`), and win the war:

    * the adventure's event 158 and the intro 170 run; the intro is skipped by the GM signal
      (`!script signal skip_intro`; the 14-step chain is the zone test's), the war begins with its 13
      control points, the Moodies' guards and five Dominion champions;
    * the group walks to the Frozen Corrupter at Icefury Canyon (ClientEntityCommand) and kills it:
      its Ancient Shrine stands (the capture, promotion and army mechanics are the zone tests');
    * the Giant Moodie Totem is struck down with the GM damage command on the selected unit: the
      adventure is won, event 158 ends in success, every client gets ServerPublicEventEnd and
      ServerExperienceGained (and MatchFinished from the finder), five medals, no lockout.

  The level gate: a level 24 character queueing for map 55 gets the finder's Level result.
  """
  use BezgelorDb.DataCase

  alias BezgelorWorld.{GroupRun, Instances, TestClient}
  alias BezgelorWorld.Zone.Instance

  import GroupRun, only: [chat: 2, damage: 3, move: 2, until: 2, until: 3]

  @moduletag timeout: 900_000

  @world 1393
  @map 55
  @event 158
  @corrupter 25_970
  @corrupter_at {4561.97, -724.62, -5318.52}

  setup_all do
    {:ok, _} =
      BezgelorProtocol.TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_wotw_group_listener
      )

    on_exit(fn -> BezgelorProtocol.TcpListener.stop(:e2e_wotw_group_listener) end)
    {:ok, port: BezgelorProtocol.TcpListener.get_port(:e2e_wotw_group_listener)}
  end

  setup do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)

    Application.put_env(:bezgelor_world, :wotw_team, [
      "warrior",
      "medic",
      "esper_cc",
      "slinger_dps",
      "stalker_ganker"
    ])

    on_exit(fn ->
      Application.delete_env(:bezgelor_world, :gm_commands_for_all)
      Application.delete_env(:bezgelor_world, :wotw_team)
      :sys.replace_state(BezgelorWorld.Matching.Manager, fn s -> %{s | core: BezgelorWorld.Matching.Core.new()} end)
      for i <- Instances.list(), do: Instances.force_reset(i.key)
    end)

    {:ok, players: GroupRun.players("Wilds", 25)}
  end

  defp map_state(zone) do
    id = Enum.find(Instance.scripts(zone, :list), &(&1.name == "WarOfTheWilds")).id
    {:ok, state} = Instance.scripts(zone, {:state, id})
    state
  end

  defp play(zone, [leader | members]) do
    until(fn -> GroupRun.public_event(zone, @event) end, "event 158")
    until(fn -> map_state(zone).phase == :intro end, "the intro")

    # The war: the intro skipped, 13 control points, five champions.
    leader = chat(leader, "!script signal skip_intro")

    until(
      fn ->
        map_state(zone).phase == :war and
          Enum.all?(map_state(zone).champions, fn {_k, c} -> c.guid end)
      end,
      "the war",
      200
    )

    assert map_size(map_state(zone).nodes) == 13

    # The Frozen Corrupter at Icefury Canyon: the group walks there and kills it; its shrine stands.
    [boss | _] =
      until(
        fn ->
          zone
          |> Instance.creatures_in_range(@corrupter_at, 25.0, true)
          |> Enum.filter(&(&1.entity.creature_id == @corrupter))
          |> then(&(&1 != [] && &1))
        end,
        "the Frozen Corrupter"
      )

    boss_guid = boss.entity.guid

    [leader | members] =
      Enum.map([leader | members], &move(&1, elem_plus(boss.entity.position, 10.0)))

    leader = damage(leader, boss_guid, 5)
    until(fn -> state_of(zone, boss_guid, "Corrupter").phase == 1 end, "the Corrupter's phase 1")
    leader = damage(leader, boss_guid, 100)

    until(
      fn -> map_state(zone).st.shrines["corrupter"].state == :open end,
      "the Corrupter's shrine"
    )

    # The Giant Moodie Totem is struck down: the adventure is won.
    giant = map_state(zone).st.giant_moodie

    [leader | members] =
      Enum.map([leader | members], &move(&1, elem_plus(zone_position(zone, giant), 10.0)))

    leader = damage(leader, giant, 100)
    until(fn -> map_state(zone).phase == :won end, "the adventure won")
    [leader | members]
  end

  defp elem_plus({x, y, z}, d), do: {x + d, y, z}

  defp zone_position(zone, guid), do: Instance.get_creature(zone, guid).entity.position

  defp state_of(zone, guid, name) do
    id = Enum.find(Instance.scripts(zone, :list), &(&1.owner == guid and &1.name =~ name)).id
    {:ok, state} = Instance.scripts(zone, {:state, id})
    state
  end

  defp run(ctx, enter) do
    {leader, members} = GroupRun.logged_in_group(ctx.port, ctx.players)
    clients = enter.([leader | members])
    zone = GroupRun.instance_zone(@world, ctx.players, @event)
    {zone, play(zone, clients)}
  end

  test "a group of five of mixed classes queues for War of the Wilds as a party, is matched into it and wins the war",
       ctx do
    {zone, clients} = run(ctx, &GroupRun.enter_by_finder(&1, ctx.players, 2, @map, @world))
    clients = GroupRun.assert_paid(zone, @event, clients, ctx.players, finder: true)
    clients = GroupRun.leave_by_finder(clients)
    Enum.each(clients, &TestClient.close/1)
  end

  test "five clients group up, enter War of the Wilds by command and win the war", ctx do
    {zone, clients} = run(ctx, &GroupRun.enter_by_command(&1, @world))
    clients = GroupRun.assert_paid(zone, @event, clients, ctx.players)
    clients = GroupRun.leave_by_command(clients)
    Enum.each(clients, &TestClient.close/1)
  end

  test "a level 24 character is refused the finder's War of the Wilds (the adventure is for 25 and up)",
       ctx do
    low = GroupRun.player("Lowwotw", 9, 1, 24)
    client = GroupRun.enter(ctx.port, low)
    {client, result} = GroupRun.queue_result(client, 2, @map)
    assert result == BezgelorWorld.Matching.Result.code(:level)
    TestClient.close(client)
  end
end
