defmodule BezgelorWorld.E2E.BotSoldierPathSessionTest do
  @moduledoc """
  The day-one bot plays Soldier path missions of the types the path interleave left stuck
  (`Bot.path_mission/2`): a real Soldier character is created through the listener and the bot walks to
  the mission's beacon, uses it, and fights or activates the targets in a real world, then the stored
  mission progress is read. Galeras (world 51, episode 51), Exile.

    * Assassinate (4): mission 669, one target.
    * Rescue (6): mission 664, six units to activate.
    * Demolition (5): mission 665, four units to activate.
    * SWAT (7): mission 667, four kills.
  """
  use ExUnit.Case, async: false
  import BezgelorDb.DataCase, only: [ensure_realm: 0]

  alias BezgelorDb.{Accounts, Repo}
  alias BezgelorProtocol.TcpListener
  alias BezgelorWorld.DayOne.Bot

  @moduletag :database
  @moduletag timeout: 600_000

  # Exile Human Warrior, veteran start; path 0 is the Soldier.
  @class 1
  @faction 167
  @race 1
  @soldier 0

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_bot_soldier_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_bot_soldier_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_bot_soldier_listener)}
  end

  setup do
    owner = Ecto.Adapters.SQL.Sandbox.start_owner!(Repo, shared: true, ownership_timeout: 900_000)
    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(owner) end)

    saved_gm = Application.fetch_env(:bezgelor_world, :gm_commands_for_all)
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)

    realm = ensure_realm()
    saved_realm = Application.fetch_env(:bezgelor_realm, :realm_id)
    Application.put_env(:bezgelor_realm, :realm_id, realm.id)

    on_exit(fn ->
      restore(:bezgelor_realm, :realm_id, saved_realm)
      restore(:bezgelor_world, :gm_commands_for_all, saved_gm)
    end)

    :ok
  end

  defp restore(app, key, {:ok, v}), do: Application.put_env(app, key, v)
  defp restore(app, key, :error), do: Application.delete_env(app, key)

  defp entered_bot(port) do
    email = "soldier#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(key))

    config = %{
      port: port,
      account: account,
      email: email,
      session_key: key,
      creation_id: creation_id(),
      class: @class,
      class_name: "warrior",
      race: @race,
      race_name: "human",
      faction: @faction,
      faction_name: "Exile",
      start: 3,
      path: @soldier,
      mode: :fast,
      target_level: 15,
      time_budget_s: 900,
      worlds: [],
      oracle: false,
      name: "St" <> Integer.to_string(rem(System.unique_integer([:positive]), 10_000_000_000))
    }

    Bot.sweep_new(config) |> Bot.sweep_connect() |> Bot.sweep_enter()
  end

  defp creation_id do
    BezgelorData.Store.list(:character_creations)
    |> Enum.find_value(fn r ->
      g = &(Map.get(r, &1) || Map.get(r, String.to_atom(to_string(&1))))

      if g.(:classId) == @class and g.(:factionId) == @faction and g.(:raceId) == @race and
           g.(:characterCreationStartEnum) == 3 and g.(:sex) == 0 and g.(:enabled) != false,
         do: Map.get(r, :id) || Map.get(r, :ID)
    end)
  end

  # The bot, at a place of a world a little way from `at`, the way a run arrives before its mission.
  defp bot_at(port, world, {x, y, z}) do
    s = entered_bot(port)
    {s, _} = Bot.sweep_pump(s, 500)
    s = Bot.sweep_teleport(s, world, {x, y, z})
    {s, _} = Bot.sweep_pump(s, 1_500)
    s
  end

  # What a failed assertion shows: the mission's flags, the bot's notes and blockers.
  defp diagnosis(s, mission) do
    "mission #{mission}: flags #{Bot.sweep_path_flags(s, mission)}, level #{Bot.sweep_level(s)}\n" <>
      Enum.join(Enum.take(s.report.notes, -25), "\n") <>
      "\nblockers: " <> inspect(s.report.blockers, limit: 6, printable_limit: 300)
  end

  defp level_up(s, level \\ 20) do
    # A run reaches these zones at their level; a level 3 character dies to the first creature.
    s = Bot.sweep_chat(s, "character level #{level}")
    {s, _} = Bot.sweep_pump(s, 1_500)
    s
  end

  test "Assassinate: the bot uses the beacon, kills the target and the mission completes", ctx do
    # Mission 669: the beacon 18988 at {5100.5, -872.2, -3255.4}, target 19234.
    s = bot_at(ctx.port, 51, {5100.5, -872.2, -3175.4}) |> level_up()
    refute Bot.sweep_path_started?(s, 669)

    s = Bot.sweep_path_mission(s, 669)

    assert Bot.sweep_path_started?(s, 669)
    assert Bot.sweep_path_completed?(s, 669), diagnosis(s, 669)
    Bot.sweep_close(s)
  end

  test "Rescue: the bot uses the beacon, activates the six units and the mission completes", ctx do
    # Mission 664: the beacon 18983 at {4830.6, -855.2, -2639.1}, six units of 19544 (a checklist).
    s = bot_at(ctx.port, 51, {4830.6, -855.2, -2559.1}) |> level_up()
    refute Bot.sweep_path_started?(s, 664)

    s = Bot.sweep_path_mission(s, 664)

    assert Bot.sweep_path_started?(s, 664)
    assert Bot.sweep_path_completed?(s, 664), diagnosis(s, 664)
    Bot.sweep_close(s)
  end

  test "Demolition: the bot uses the beacon, activates the four units and the mission completes", ctx do
    # Mission 665: the beacon 18984 at {5138.1, -888.7, -2543.1}, four units of 19161 (a checklist).
    s = bot_at(ctx.port, 51, {5138.1, -888.7, -2463.1}) |> level_up()
    refute Bot.sweep_path_started?(s, 665)

    s = Bot.sweep_path_mission(s, 665)

    assert Bot.sweep_path_started?(s, 665)
    assert Bot.sweep_path_completed?(s, 665), diagnosis(s, 665)
    Bot.sweep_close(s)
  end

  test "SWAT: the bot uses the beacon, kills four of the mission's creatures and the mission completes", ctx do
    # Mission 667: the beacon 18986 at {5091.3, -873.3, -2909.2}, four kills of any of ninety creatures.
    s = bot_at(ctx.port, 51, {5091.3, -873.3, -2829.2}) |> level_up(35)
    refute Bot.sweep_path_started?(s, 667)

    # A 60 s slice, as an interleave would give (300 s there): four kills take longer, and the mission,
    # already gaining when the slice ends, goes on to its end.
    s = Bot.sweep_path_mission(s, 667, 60)

    assert Enum.any?(s.report.notes, &String.contains?(&1, "path mission 667: past its slice")), diagnosis(s, 667)
    assert Bot.sweep_path_started?(s, 667)
    assert Bot.sweep_path_completed?(s, 667), diagnosis(s, 667)
    Bot.sweep_close(s)
  end
end
