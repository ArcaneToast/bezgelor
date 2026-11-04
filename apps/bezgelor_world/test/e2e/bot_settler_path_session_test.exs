defmodule BezgelorWorld.E2E.BotSettlerPathSessionTest do
  @moduledoc """
  The day-one bot plays Settler path missions of the types the path interleave used to give up as
  "unsupported" (`Bot.path_mission/2`): a real Settler character is created through the listener and
  the bot walks, activates and builds in a real world, then the stored mission progress is read.

    * Cache (Scout 27): mission 2117, Galeras (episode 36), one node.
  """
  use ExUnit.Case, async: false
  import BezgelorDb.DataCase, only: [ensure_realm: 0]

  alias BezgelorDb.{Accounts, Repo}
  alias BezgelorProtocol.TcpListener
  alias BezgelorWorld.DayOne.Bot

  @moduletag :database
  @moduletag timeout: 600_000

  # Exile Human Warrior, veteran start; path 1 is the Settler.
  @class 1
  @faction 167
  @race 1
  @settler 1

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_bot_settler_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_bot_settler_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_bot_settler_listener)}
  end

  setup do
    owner = Ecto.Adapters.SQL.Sandbox.start_owner!(Repo, shared: true)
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
    email = "settler#{System.unique_integer([:positive])}@test.com"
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
      path: @settler,
      mode: :strict,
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

  test "Cache: the bot walks to the cache node and the mission completes", ctx do
    # Mission 2117 (CACHE: Tremor Ridge): one node at {3159.6, -987.5, -4201.6} in world 51.
    # The bot stands 80 m away, so the walk is part of the test.
    s = bot_at(ctx.port, 51, {3159.6, -987.5, -4121.6})
    refute Bot.sweep_path_completed?(s, 2117)

    s = Bot.sweep_path_mission(s, 2117)

    assert Bot.sweep_path_completed?(s, 2117)
    assert Bot.sweep_path_flags(s, 2117) == 1
    Bot.sweep_close(s)
  end
end
