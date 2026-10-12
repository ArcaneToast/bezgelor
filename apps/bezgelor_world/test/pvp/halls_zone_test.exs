defmodule BezgelorWorld.Pvp.HallsZoneTest do
  @moduledoc """
  Halls of the Bloodsworn's map script in a real zone instance (ScriptCase): two
  players on opposite teams, the match's states as the group finder sends them,
  control points held, ejector panels used, rounds won and the sides swapped, the
  LuaEvents and public event objectives the client's tracker reads (every packet
  checked by the client oracle), the win and the time limit.

  The rules are fast here (`:pvp_hold`): a held point gives 600 points a second, so
  a round takes two of the script's one second ticks.
  """
  use BezgelorWorld.ScriptCase, async: false

  import Bitwise

  alias BezgelorWorld.Scripts.HallsOfTheBloodsworn

  defmodule Helper do
    @moduledoc "A test-only map script: do things to players by signal."
    use BezgelorWorld.Script, map: 1

    @impl true
    def on_signal(:hurt, {who, amount, source}, _ctx), do: [{:hurt, who, amount, source}]
    def on_signal(_name, _data, _ctx), do: :ok
  end

  @red_cid 1
  @blue_cid 2
  @panel 73_162
  @control_point 73_161

  # The instance data's points and panels, and the two ends.
  @center {-1136.4, -905.0, 952.5}
  @east {-1057.5, -905.0, 952.5}
  @west {-1215.7, -905.0, 952.5}
  @center_panel {-1136.4, -905.0, 962.5}
  @far {-1136.4, -905.0, 700.0}
  @start_a_z 1305.0
  @start_b_z 600.0

  # `@tag hold: [...]` changes the rules of a test (the script reads them when the zone loads).
  setup context do
    rules =
      Keyword.merge(
        [
          point_rate: 600,
          round_end_ms: 300,
          between_prep_ms: 400,
          ejector_initial_ms: 100,
          ejector_cooldown_ms: 1_500
        ],
        Map.get(context, :hold, [])
      )

    Application.put_env(:bezgelor_world, :pvp_hold, rules)

    on_exit(fn -> Application.delete_env(:bezgelor_world, :pvp_hold) end)

    zone =
      start_zone(scripts: [{:map, :all, HallsOfTheBloodsworn, nil}, {:map, :all, Helper, nil}])

    red =
      enter(zone, connection(),
        id: @red_cid,
        position: @far,
        health: 1000,
        character: [faction_id: 166]
      )

    blue =
      enter(zone, connection(),
        id: @blue_cid,
        position: @far,
        health: 1000,
        character: [faction_id: 167]
      )

    %{zone: zone, red: red, blue: blue}
  end

  defp setup_message(overrides \\ %{}) do
    Map.merge(
      %{
        match_id: 98,
        map_id: 99,
        world_id: 3449,
        teams: %{@red_cid => 0, @blue_cid => 1},
        names: %{@red_cid => "Red", @blue_cid => "Blue"},
        state: :initialized,
        prep_ms: 1_000,
        match_ms: 60_000,
        wave_ms: 500
      },
      overrides
    )
  end

  defp begin_match(zone, overrides \\ %{}) do
    Instance.pvp(zone, {:setup, setup_message(overrides)})
    Instance.pvp(zone, {:state, :preparation})
    Instance.pvp(zone, {:state, :in_progress})
    eventually(fn -> hold(zone).phase == :fight end, 3_000) || flunk("no round")
  end

  defp script_id(zone), do: Enum.find(script_list(zone), &(&1.module == HallsOfTheBloodsworn)).id

  defp hold(zone) do
    {:ok, state} = Instance.scripts(zone, {:state, script_id(zone)})
    state.hold
  end

  defp move(zone, player, position),
    do: Instance.player_moved(zone, player, position, {0.0, 0.0, 0.0})

  defp hurt(zone, who, amount, source),
    do: trigger(zone, "Helper", :on_signal, [:hurt, {who, amount, source}])

  defp activate(zone, player, creature_id, position) do
    [c | _] = creatures_of(zone, creature_id, position, 30.0)
    Instance.activate_unit(zone, player, c.entity.guid)
  end

  defp lua_events(packets) do
    for {:server_quest_lua_event, <<b0, b1, _::binary>> = data} <- packets,
        do: {b0 + ((b1 &&& 0x3F) <<< 8), data}
  end

  defp lua_ids(packets), do: Enum.map(lua_events(packets), &elem(&1, 0))

  defp objective(zone, event, id) do
    public_events(zone)[event].objective_states |> Enum.find(&(&1.id == id))
  end

  # Red holds the centre (the only thing needed to win a round) until the round is won.
  defp red_wins_round(zone, red, round) do
    move(zone, red, @center)

    assert eventually(fn -> Enum.any?(hold(zone).rounds, &match?({^round, 0}, &1)) end, 8_000),
           "round #{round} not won"
  end

  # The pause, the swap and the preparation, up to the next round's fight.
  defp next_round(zone, round) do
    assert eventually(fn -> hold(zone).round == round and hold(zone).phase == :fight end, 8_000),
           "round #{round} did not begin"
  end

  describe "the hall" do
    test "the control points and their ejector panels stand at the places of the instance data",
         %{zone: zone} do
      Instance.pvp(zone, {:setup, setup_message()})
      assert eventually(fn -> creatures_of(zone, @control_point, @center, 5.0) != [] end, 3_000)
      assert creatures_of(zone, @control_point, @east, 5.0) != []
      assert creatures_of(zone, @control_point, @west, 5.0) != []
      assert creatures_of(zone, @panel, @center_panel, 5.0) != []
      assert length(creatures_of(zone, @panel, @center, 20.0)) == 1
      assert length(creatures_of(zone, @panel, @center, 200.0)) == 3
    end

    test "the preparation starts both public events and tells the client's tracker (PrepPhase, event 75)",
         %{zone: zone} do
      Instance.pvp(zone, {:setup, setup_message()})
      Instance.pvp(zone, {:state, :preparation})
      assert eventually(fn -> public_events(zone)[877] && public_events(zone)[876] end, 3_000)
      assert public_events(zone)[877].members == 2

      # Red and Blue team points, 1000 each; the three round winners
      assert %{required: 1000} = objective(zone, 877, 5170)
      assert %{required: 1000} = objective(zone, 877, 5171)
      for id <- [5173, 5174, 5203], do: assert(%{owner: nil} = objective(zone, 876, id))
      # "Prepare for Battle" is under way, "Fight for control!" is not
      assert %{status: :active} = objective(zone, 876, 5157)
      assert %{status: :inactive} = objective(zone, 876, 5158)

      assert 75 in lua_ids(collect_packets(500))
      assert hold(zone).phase == :idle
    end
  end

  describe "a round" do
    test "the match begins: round 1, the fight objective, hostility on, PrepPhase off", %{
      zone: zone
    } do
      Instance.pvp(zone, {:setup, setup_message()})
      Instance.pvp(zone, {:state, :preparation})
      assert eventually(fn -> public_events(zone)[876] end, 3_000)
      refute Instance.pvp_info(zone).truce
      _ = collect_packets(300)
      Instance.pvp(zone, {:state, :in_progress})
      assert eventually(fn -> hold(zone).phase == :fight end, 3_000)
      assert hold(zone).round == 1
      assert eventually(fn -> match?(%{status: :active}, objective(zone, 876, 5158)) end, 3_000)

      assert eventually(
               fn -> match?(%{status: :succeeded}, objective(zone, 876, 5157)) end,
               3_000
             )

      assert 75 in lua_ids(collect_packets(500))
    end

    @tag hold: [point_rate: 1]
    test "standing on a point with more players than the enemy owns it; the points count in the public event",
         %{zone: zone, red: red} do
      begin_match(zone)
      move(zone, red, @east)
      assert eventually(fn -> hold(zone).owners.east == 0 end, 3_000)
      assert eventually(fn -> objective(zone, 877, 5170).count >= 1 end, 5_000)
      assert objective(zone, 877, 5171).count == 0
    end

    test "a capture is credited to the players on the point (the scoreboard's own column)", %{
      zone: zone,
      red: red
    } do
      begin_match(zone)
      move(zone, red, @west)
      assert eventually(fn -> hold(zone).owners.west == 0 end, 3_000)
      assert eventually(fn -> Instance.pvp_info(zone).stats[@red_cid].objectives == 1 end, 3_000)
      assert Instance.pvp_info(zone).stats[@blue_cid].objectives == 0
    end

    @tag hold: [point_rate: 0, ejector_initial_ms: 100_000]
    test "a tie leaves the owner; the dead do not count", %{zone: zone, red: red, blue: blue} do
      begin_match(zone, %{wave_ms: 100_000})
      move(zone, red, @center)
      assert eventually(fn -> hold(zone).owners.center == 0 end, 3_000)
      move(zone, blue, @center)
      Process.sleep(1_300)
      assert hold(zone).owners.center == 0

      hurt(zone, red, 5_000, blue)

      assert eventually(
               fn -> match?({:ok, %{health: 0}}, Instance.get_entity(zone, red)) end,
               3_000
             )

      assert eventually(fn -> hold(zone).owners.center == 1 end, 3_000)
    end

    test "the first team to 1000 wins the round: the winner is the owner of the round's objective, the client is told, nobody can be hurt",
         %{zone: zone, red: red} do
      begin_match(zone)
      _ = collect_packets(200)
      red_wins_round(zone, red, 1)

      assert eventually(fn -> objective(zone, 876, 5173).owner == 6 end, 3_000)
      assert objective(zone, 876, 5174).owner == nil
      # (the pools are full and shown to the end)
      assert objective(zone, 877, 5170).count >= 1000

      packets = collect_packets(1_500)
      # PVP_BG_HALLS_ROUND_WINNER (106): round 1, team 6; a system chat line
      assert 106 in lua_ids(packets)
      assert :server_chat in Enum.map(packets, &elem(&1, 0))
      # the client reads the owner of 5173 from the objective's status data (type 2, the team)
      assert :server_public_event_objective_update in Enum.map(packets, &elem(&1, 0))
    end

    @tag hold: [round_end_ms: 3_000]
    test "between rounds there is a truce, which ends with the next round", %{
      zone: zone,
      red: red
    } do
      begin_match(zone)
      red_wins_round(zone, red, 1)
      assert Instance.pvp_info(zone).truce
      assert hold(zone).phase == :round_over
      next_round(zone, 2)
      refute Instance.pvp_info(zone).truce
    end
  end

  describe "the sides swap" do
    test "after round 1 everybody goes to the other end, the dead are brought back, then round 2 begins",
         %{zone: zone, red: red, blue: blue} do
      begin_match(zone)
      red_wins_round(zone, red, 1)
      next_round(zone, 2)
      refute Instance.pvp_info(zone).truce

      # Red (start A, z 1305, in round 1) is now at start B (z 600); Blue at start A
      starts = receive_teleports(2)
      assert Enum.any?(starts, fn z -> z > @start_a_z - 10.0 end)
      assert Enum.any?(starts, fn z -> z < @start_b_z + 10.0 end)
      assert hold(zone).wins == %{0 => 1, 1 => 0}
      _ = {red, blue}
    end

    test "the wave brings a player back at the new start", %{zone: zone, red: red, blue: blue} do
      begin_match(zone)
      red_wins_round(zone, red, 1)
      next_round(zone, 2)
      _ = receive_teleports(2)

      # Blue started at B (z 600) in round 1 and now starts at A (z 1305); it dies in round 2 and comes back at A
      hurt(zone, blue, 5_000, red)
      assert eventually(fn -> Instance.pvp_info(zone).stats[@blue_cid].deaths == 1 end, 3_000)

      receive do
        {:teleport_to, %{position: {_, _, z}, source: :pvp}} -> assert z > @start_a_z - 10.0
      after
        3_000 -> flunk("no teleport to the new Blue start")
      end
    end

    test "two rounds for Red end the match: the finder hears the winner and the public events end with the scoreboard",
         %{zone: zone, red: red} do
      begin_match(zone)
      red_wins_round(zone, red, 1)
      next_round(zone, 2)
      red_wins_round(zone, red, 2)

      assert eventually(fn -> hold(zone).winner == 0 end, 3_000)
      assert_action(zone, {:match, :finish, {:pvp, 0, :completed}})
      assert hold(zone).wins == %{0 => 2, 1 => 0}

      Instance.pvp(zone, {:finish, 0, :completed})

      assert eventually(
               fn ->
                 public_events(zone)[877].status == :success and
                   public_events(zone)[876].status == :success
               end,
               3_000
             )

      assert :server_public_event_end in Enum.map(collect_packets(500), &elem(&1, 0))
      assert %{owner: 6} = objective(zone, 876, 5174)
    end
  end

  describe "ejector panels" do
    @tag hold: [point_rate: 0, ejector_burst: 20]
    test "the panel is told to be ready; a player's use throws the enemies off the point and gives the team a burst",
         %{zone: zone, red: red, blue: blue} do
      begin_match(zone, %{wave_ms: 100_000})
      move(zone, blue, @center)
      move(zone, red, @center_panel)
      _ = collect_packets(300)
      # ready (the "has initialized" line goes to everyone)
      assert eventually(
               fn -> hold(zone).ready_at.center <= System.monotonic_time(:millisecond) end,
               3_000
             )

      activate(zone, red, @panel, @center_panel)
      assert eventually(fn -> hold(zone).pool[0] == 20 end, 3_000)
      assert :server_chat in Enum.map(collect_packets(500), &elem(&1, 0))

      # Blue is no longer on the point
      {:ok, %{position: {x, _, z}}} = Instance.get_entity(zone, blue)
      {cx, _, cz} = @center
      assert :math.sqrt((x - cx) * (x - cx) + (z - cz) * (z - cz)) > 10.0

      # the panel cools down
      activate(zone, red, @panel, @center_panel)
      Process.sleep(300)
      assert hold(zone).pool[0] == 20
    end

    @tag hold: [point_rate: 0]
    test "a panel too far away does nothing", %{zone: zone, red: red} do
      begin_match(zone)
      Process.sleep(300)
      move(zone, red, @far)
      activate(zone, red, @panel, @center_panel)
      Process.sleep(300)
      assert hold(zone).ready_at.center < System.monotonic_time(:millisecond)
      assert hold(zone).pool == %{0 => 0, 1 => 0}
    end
  end

  describe "the end" do
    test "at the time limit level on everything is a draw", %{zone: zone} do
      begin_match(zone)
      Instance.pvp(zone, {:time_expired})
      assert_action(zone, {:match, :finish, {:pvp, :draw, :time_expired}})
    end

    test "after a round for Blue the clock gives it the match", %{zone: zone, blue: blue} do
      begin_match(zone)
      move(zone, blue, @east)
      assert eventually(fn -> Enum.any?(hold(zone).rounds, &match?({1, 1}, &1)) end, 8_000)
      Instance.pvp(zone, {:time_expired})
      assert_action(zone, {:match, :finish, {:pvp, 1, :time_expired}})
    end

    test "the finish message ends both events and stops the fighting", %{zone: zone} do
      begin_match(zone)
      Instance.pvp(zone, {:finish, 1, :completed})
      assert eventually(fn -> Instance.pvp_info(zone).state == :finished end, 3_000)
      assert eventually(fn -> public_events(zone)[877].status in [:success, :failure] end, 3_000)
      assert Instance.pvp_info(zone).finished == {1, :completed}
      assert Instance.pvp_info(zone).truce
    end
  end

  # The z of the next `n` teleports the connections were sent.
  defp receive_teleports(n) do
    for _ <- 1..n do
      receive do
        {:teleport_to, %{position: {_, _, z}}} -> z
      after
        3_000 -> flunk("a teleport is missing")
      end
    end
  end
end
