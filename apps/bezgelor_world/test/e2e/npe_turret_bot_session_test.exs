defmodule BezgelorWorld.E2E.NpeTurretBotSessionTest do
  @moduledoc """
  The day-one bot (`BezgelorWorld.DayOne.Bot`) clears the Sim-Turrets of The Face of the Enemy
  (10524, Dominion lane, objective 21316: KillCreature 74862, two) as a client does (bez-h1e7).

  A turret carries Turret Immune (85474: "This turret is protected from damage unless it is
  interrupted while charging") and casts Charging (86978, 8 s) at the player; an interrupt lands
  its Moment of Opportunity (85472) and for 15 s it can be hurt. A Dominion Novice day-one run
  fought the first turret with its damage rotation, did nothing to it for ten seconds, wrote it
  off as a target that can't be hurt and left the NPE stuck on 21316.

  A fresh Novice of each class is created through the real listener by the bot, the chain before
  the turrets is done in the database (as `BezgelorWorld.Tutorial.NpeTurretTest` sets it) and the
  character is placed by the mines, 40 m from the first turret; then the bot works on the quest
  as its run does (`work_on`: the first open objective, 21316).
  """
  use ExUnit.Case, async: false
  import BezgelorDb.DataCase, only: [ensure_realm: 0]

  alias BezgelorDb.{Accounts, Characters, Repo}
  alias BezgelorProtocol.TcpListener
  alias BezgelorWorld.DayOne.Bot
  alias BezgelorWorld.Quest.DbStore

  @moduletag :database
  @moduletag timeout: 900_000

  @quest 10_524
  # The Sim-Turrets' objective index in 10524 (21316, after the Daguns and the three mines).
  @turrets 4
  @dominion 166
  # By the last sim-mine (Combat Simulation, zone 5967), on the way to the turrets.
  @start {60.0, -872.1, 400.0}

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_npe_turret_bot_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_npe_turret_bot_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_npe_turret_bot_listener)}
  end

  setup do
    owner =
      Ecto.Adapters.SQL.Sandbox.start_owner!(Repo, shared: true, ownership_timeout: :infinity)

    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(owner) end)

    saved =
      for key <- [:quest_store, :ability_store, :innate_passives],
          do: {key, Application.fetch_env(:bezgelor_world, key)}

    # As a live server (and the day-one test): quests and abilities in the database, class passives.
    Application.put_env(:bezgelor_world, :quest_store, DbStore)
    Application.put_env(:bezgelor_world, :ability_store, :db)
    Application.put_env(:bezgelor_world, :innate_passives, true)

    realm = ensure_realm()
    saved_realm = Application.fetch_env(:bezgelor_realm, :realm_id)
    Application.put_env(:bezgelor_realm, :realm_id, realm.id)

    on_exit(fn ->
      case saved_realm do
        {:ok, v} -> Application.put_env(:bezgelor_realm, :realm_id, v)
        :error -> Application.delete_env(:bezgelor_realm, :realm_id)
      end

      for {key, value} <- saved do
        case value do
          {:ok, v} -> Application.put_env(:bezgelor_world, key, v)
          :error -> Application.delete_env(:bezgelor_world, key)
        end
      end
    end)

    :ok
  end

  defp novice(port, class, class_name) do
    email = "turret#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(key))
    {creation, race} = creation(class)

    config = %{
      port: port,
      account: account,
      email: email,
      session_key: key,
      creation_id: creation,
      class: class,
      class_name: class_name,
      race: race,
      race_name: "any",
      faction: @dominion,
      faction_name: "Dominion",
      start: 4,
      path: 0,
      mode: :strict,
      target_level: 15,
      time_budget_s: 600,
      worlds: [3460],
      oracle: false,
      bot: :v2,
      name: "Tu" <> Integer.to_string(rem(System.unique_integer([:positive]), 10_000_000_000))
    }

    Bot.sweep_new(config) |> Bot.sweep_connect()
  end

  # A Novice (PreTutorial) CharacterCreation row of the class for the Dominion.
  defp creation(class) do
    BezgelorData.Store.list(:character_creations)
    |> Enum.filter(fn r ->
      g = &(Map.get(r, &1) || Map.get(r, String.to_atom(to_string(&1))))

      g.(:classId) == class and g.(:factionId) == @dominion and
        g.(:characterCreationStartEnum) == 4 and
        g.(:sex) == 0 and g.(:enabled) != false
    end)
    |> Enum.map(&{Map.get(&1, :id) || Map.get(&1, :ID), Map.get(&1, :raceId)})
    |> Enum.min()
  end

  # The chain before the turrets done; The Face of the Enemy at the turrets (the Daguns and mines done).
  defp at_the_turrets(character_id) do
    for q <- [10_521, 10_532, 10_533],
        do:
          DbStore.save_quest(character_id, %{
            id: q,
            state: 3,
            flags: 0,
            objectives: [],
            reset: nil
          })

    DbStore.save_quest(character_id, %{
      id: @quest,
      state: 1,
      flags: 0,
      objectives: [5, 1, 1, 1, 0, 0],
      reset: nil
    })

    {x, y, z} = @start
    character = Characters.get_character(character_id)

    {:ok, _} =
      Characters.update_position(character, %{
        world_id: 3460,
        world_zone_id: 5967,
        location_x: x,
        location_y: y,
        location_z: z
      })
  end

  defp turrets_destroyed(s) do
    case Map.get(Bot.sweep_quest_log(s).quests, @quest) do
      %{state: state} when state in [2, 3] -> 2
      %{objectives: objectives} -> Enum.at(objectives, @turrets, 0)
      nil -> 0
    end
  end

  for {class, name} <- [
        {4, "medic"},
        {1, "warrior"},
        {2, "engineer"},
        {3, "esper"},
        {5, "stalker"},
        {7, "spellslinger"}
      ] do
    @class class
    @name name
    test "a Dominion Novice #{name} interrupts both Sim-Turrets and destroys them (21316)", ctx do
      s = novice(ctx.port, @class, @name)
      at_the_turrets(s.character_id)
      s = Bot.sweep_enter(s)

      # As many tries as the run gives an objective before it gives up on it.
      s =
        Enum.reduce_while(1..3, s, fn _, s ->
          if turrets_destroyed(s) >= 2,
            do: {:halt, s},
            else: {:cont, Bot.sweep_work_on(s, @quest)}
        end)

      Bot.sweep_close(s)

      assert turrets_destroyed(s) == 2,
             "21316 at #{turrets_destroyed(s)}/2; notes: #{inspect(Enum.take(s.report.notes, -12))}, blockers: #{inspect(s.report.blockers)}"

      refute Enum.any?(s.report.blockers, &(&1.kind == :objective_stuck))
    end
  end
end
