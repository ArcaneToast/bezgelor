defmodule BezgelorWorld.E2E.BotHoloCryptSessionTest do
  @moduledoc """
  The day-one bot finishes a Holo-Crypt wake before it uses the next unit (bot revision 14).

  The Holo-Crypt wake is a full world change, also within the same world (`Zone.DeathHooks`): the
  player leaves its zone and comes back only with ClientEnteredWorld. A levelling-gear drill of
  "Shellshock!" (3487) died by the Dominion cannons, woke at the Holo-Crypt 430 m away and pressed
  the cannon it had died beside, from there and out of the world, every 4.8 s until the objective's
  budget ran out (`use :activate 11251 guid 1073741914 ...: progress 0 -> 0`, fifteen times): the
  server never saw the presses (ClientActivateUnitCast is dropped without a world), the bot's
  position was still the cannon's, and its unit, in no zone, did not read as dead.

  A fresh Exile character is created through the real listener by the bot, 3487 is accepted in the
  database with only the cannons open (objective 4489), the character enters the world beside a
  cannon, is killed and woken at the Holo-Crypt, and once the guards have let it go the bot works on
  the quest once, as its run does.
  """
  use ExUnit.Case, async: false
  import BezgelorDb.DataCase, only: [ensure_realm: 0]

  alias BezgelorDb.{Accounts, Characters, Repo}
  alias BezgelorProtocol.TcpListener
  alias BezgelorWorld.DayOne.{Bot, Knowledge, Wire}
  alias BezgelorWorld.Quest.DbStore
  alias BezgelorWorld.Zone.Instance

  @moduletag :database
  @moduletag timeout: 600_000

  @quest 3487
  # Objective 0: "Overload $m(creature=11251)" (four cannons, a checklist).
  @cannons 0
  # Northern Wilds, the Exile veteran start world, and the cannon guid 1073741914 stood at.
  @world 426
  @beside_cannon {4463.0, -714.0, -5296.0}
  # Exile Human Warrior, veteran start.
  @class 1
  @faction 167
  @race 1
  # ClientResurrectAccept's Holo-Crypt option (BezgelorWorld.Death).
  @holocrypt 0x02

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_bot_holocrypt_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_bot_holocrypt_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_bot_holocrypt_listener)}
  end

  setup do
    owner =
      Ecto.Adapters.SQL.Sandbox.start_owner!(Repo, shared: true, ownership_timeout: :infinity)

    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(owner) end)

    keys = [
      :quest_store,
      :ability_store,
      :innate_passives,
      :death_overrides
    ]

    saved = for key <- keys, do: {key, Application.fetch_env(:bezgelor_world, key)}

    # As a live server (and the day-one test), with no countdown before a wake.
    Application.put_env(:bezgelor_world, :quest_store, DbStore)
    Application.put_env(:bezgelor_world, :ability_store, :db)
    Application.put_env(:bezgelor_world, :innate_passives, true)
    Application.put_env(:bezgelor_world, :death_overrides, %{countdown_ms: 0})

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

  defp new_bot(port) do
    email = "holo#{System.unique_integer([:positive])}@test.com"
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
      path: 0,
      mode: :strict,
      # The guards by the cannons must not decide the test: the bot cannot be stopped.
      gear: :overkill,
      target_level: 15,
      time_budget_s: 600,
      worlds: [@world],
      oracle: false,
      bot: :v2,
      name: "Ho" <> Integer.to_string(rem(System.unique_integer([:positive]), 10_000_000_000))
    }

    Bot.sweep_new(config) |> Bot.sweep_connect()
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

  # 3487 accepted with the Dominion forces killed (4825, a 0-1000 objective): the cannons are the
  # objective open (4535 waits on them).
  defp accepted(character_id),
    do:
      DbStore.save_quest(character_id, %{
        id: @quest,
        state: 1,
        flags: 0,
        objectives: [0, 1000, 0],
        reset: nil
      })

  # The character enters the world beside the cannon.
  defp beside_cannon(character_id) do
    {x, y, z} = @beside_cannon
    character = Characters.get_character(character_id)

    {:ok, _} =
      Characters.update_position(character, %{
        world_id: @world,
        world_zone_id: Knowledge.area_at(@world, @beside_cannon) || 0,
        location_x: x,
        location_y: y,
        location_z: z
      })
  end

  defp cannons(s) do
    case Map.get(Bot.sweep_quest_log(s).quests, @quest) do
      %{state: state} when state in [2, 3] -> 4
      %{objectives: objectives} -> Enum.at(objectives, @cannons, 0)
      nil -> 0
    end
  end

  defp distance({ax, ay, az}, {bx, by, bz}),
    do: :math.sqrt((ax - bx) * (ax - bx) + (ay - by) * (ay - by) + (az - bz) * (az - bz))

  # A live creature within 30 m of where the bot died fights it (the bot's `attacker_of_mine/1`).
  defp held?(s) do
    s
    |> Bot.sweep_creatures_near(s.position, 30.0)
    |> Enum.any?(fn c ->
      Bot.sweep_alive?(c) and BezgelorCore.AI.in_combat?(c.ai) and c.ai.target_guid == s.guid
    end)
  end

  defp pump_until(s, pred, ms) when ms <= 0, do: {s, pred.(s)}

  defp pump_until(s, pred, ms) do
    if pred.(s) do
      {s, true}
    else
      {s, _} = Bot.sweep_pump(s, 250)
      pump_until(s, pred, ms - 250)
    end
  end

  test "woken at the Holo-Crypt beside the cannons, the bot enters the world again and overloads a cannon",
       ctx do
    s = new_bot(ctx.port)
    accepted(s.character_id)
    beside_cannon(s.character_id)
    s = Bot.sweep_enter(s)
    assert s.world == @world
    assert {:ok, %{position: body}} = Instance.get_entity({s.world, s.instance}, s.guid)
    assert distance(body, @beside_cannon) < 10.0, "not beside the cannon: #{inspect(body)}"

    # (Entering the world left the bot's world-change mark behind.)
    Process.delete(:day_one_change_world)
    assert {:ok, :killed} = Instance.death_admin({s.world, s.instance}, s.guid, :kill)
    s = Bot.sweep_send(s, :client_resurrect_accept, Wire.resurrect_accept(s.guid, @holocrypt))

    # The wake is a full world change: the bot is out of its zone until it enters again.
    {s, changed?} = pump_until(s, fn _ -> Process.get(:day_one_change_world) == true end, 15_000)
    assert changed?, "no ServerChangeWorld after the Holo-Crypt wake"
    refute match?({:ok, _}, Instance.get_entity({s.world, s.instance}, s.guid))
    assert cannons(s) == 0

    # As in the drill, where the bot waited 40 s at the body: the guards have let it go, so no
    # fight (whose loop would finish the world change) comes before the cannon.
    {s, calm?} = pump_until(s, &(not held?(&1)), 60_000)
    assert calm?, "a creature by the cannon still holds the woken bot as its target"

    s = Bot.sweep_work_on(s, @quest)
    Bot.sweep_close(s)

    assert {:ok, _} = Instance.get_entity({s.world, s.instance}, s.guid)

    assert cannons(s) > 0,
           "no cannon overloaded after the Holo-Crypt wake; notes: #{inspect(Enum.take(s.report.notes, -15))}, blockers: #{inspect(s.report.blockers)}"
  end
end
