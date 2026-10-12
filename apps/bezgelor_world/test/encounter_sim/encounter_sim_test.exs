defmodule BezgelorWorld.EncounterSimTest do
  @moduledoc """
  The encounter simulator's own tests: the bots' kits and gear, their pure
  decisions (dodge, interrupt, heal, wait for the tank), the report format,
  and a short real fight (Arcanist Breeze-Binder of Stormtalon's Lair with a
  small health pool) that must end in a kill with numbers in the report.
  """
  use BezgelorDb.DataCase, async: false

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.EncounterSim
  alias BezgelorWorld.EncounterSim.{Bot, Kit, Report}
  alias BezgelorWorld.EncounterSim.Strategies.Default

  @moduletag timeout: 300_000

  describe "kits and gear" do
    test "a level-20 Warrior can deal damage and interrupt (Kick); a Medic can heal" do
      warrior = Kit.abilities(1, 20)
      assert warrior.damage != []
      assert 38_017 in warrior.interrupt
      assert Kit.abilities(4, 20).heal != []
      assert map_size(warrior.spell4) == length(warrior.all)
    end

    test "gear: six armor pieces of the class's armor type and a weapon in the primary slot, level 18-20" do
      gear = Kit.gear(1, 20)
      assert length(gear) == 7
      assert Enum.any?(gear, &(&1.slot == 16))
      props = BezgelorWorld.ItemProperties.sum(Enum.map(gear, & &1.item_id))
      assert props[7] > 4_000, "the armor adds health"
      assert props[35] > 500, "the weapon adds assault rating"
    end
  end

  describe "bot decisions" do
    defp snap(overrides) do
      boss = %{guid: 100, creature_id: 1, position: {0.0, 0.0, 0.0}, alive?: true, in_combat?: true, health_pct: 80.0, invulnerable?: false,
               casting: nil, interruptible?: false, target: 1, script_state: nil, max_health: 1000}

      players = %{
        1 => %{guid: 1, position: {3.0, 0.0, 0.0}, health: 1000, max_health: 1000, alive?: true, cooldowns: %{}, role: :tank, index: 0},
        2 => %{guid: 2, position: {-3.0, 0.0, 0.0}, health: 1000, max_health: 1000, alive?: true, cooldowns: %{}, role: :dps, index: 2}
      }

      Map.merge(
        %{now: 10_000, tick: 0, engaged_at: 1_000, encounter: "x", anchor: {0.0, 0.0, 0.0}, starts: %{}, boss: boss, players: players,
          enemies: [], telegraphs: []},
        overrides
      )
    end

    defp bot(role, guid, kit), do: %{guid: guid, role: role, class: 1, index: if(role == :tank, do: 0, else: 2), kit: kit, range: 3.5}

    @kit %{damage: [10], heal: [20], interrupt: [30], all: [10, 20, 30], spell4: %{10 => 110, 20 => 120, 30 => 130}}

    test "a damage dealer standing in a circle that will land steps out" do
      td = %{id: 1, damageShapeEnum: 0, param00: 5.0, param01: 0.0, param02: 0.0, xPositionOffset: 0.0, yPositionOffset: 0.0, zPositionOffset: 0.0,
             rotationDegrees: 0.0}

      t = Telegraph.new(td, {-3.0, 0.0, 0.0}, 0.0)
      s = snap(%{telegraphs: [%{cast_id: {100, 1}, spell4_id: 5, caster: 100, telegraph: t}]})
      # (A 2 s tick: the whole way out in one step.)
      assert [{:move, p}] = Bot.decide(bot(:dps, 2, @kit), s, Default, %{dodge: 1.0, tick_ms: 2_000})
      refute Telegraph.inside?(t, p, 0.5)
      # With no chance to dodge it stays and attacks.
      assert [{:cast, 10, 100}] = Bot.decide(bot(:dps, 2, @kit), s, Default, %{dodge: 0.0})
    end

    test "the tank interrupts an interruptible cast; an interrupt on cooldown isn't used" do
      s = snap(%{boss: %{snap(%{}).boss | casting: 999, interruptible?: true}})
      assert [{:cast, 30, 100}] = Bot.decide(bot(:tank, 1, @kit), s, Default, %{})

      s = put_in(s.players[1].cooldowns, %{130 => 20_000})
      assert [{:cast, 10, 100}] = Bot.decide(bot(:tank, 1, @kit), s, Default, %{})
    end

    test "the healer heals the most hurt ally, else attacks" do
      s = snap(%{})
      s = put_in(s.players[2].health, 300)
      healer = %{bot(:healer, 3, @kit) | index: 1}
      s = put_in(s.players[3], %{guid: 3, position: {-3.0, 0.0, 2.0}, health: 1000, max_health: 1000, alive?: true, cooldowns: %{}, role: :healer, index: 1})
      assert [{:cast, 20, 2}] = Bot.decide(healer, s, Default, %{})

      s = put_in(s.players[2].health, 1000)
      assert [{:cast, 10, 100}] = Bot.decide(healer, s, Default, %{})
    end

    test "damage dealers wait for the tank to engage" do
      s = snap(%{engaged_at: nil, starts: %{2 => {30.0, 0.0, 0.0}}})
      assert [{:move, _}] = Bot.decide(bot(:dps, 2, @kit), s, Default, %{})
      assert Bot.decide(bot(:tank, 1, @kit), s, Default, %{}) != []
    end

    test "a dead bot does nothing" do
      s = snap(%{})
      s = put_in(s.players[2].alive?, false)
      assert Bot.decide(bot(:dps, 2, @kit), s, Default, %{}) == []
    end
  end

  test "a short real fight: five bots kill Arcanist Breeze-Binder (8,000 health) in a Stormtalon's Lair instance" do
    report =
      EncounterSim.run(
        world_id: 382,
        encounter: "breeze_binder",
        map_args: %{miniboss: :breeze_binder},
        boss_health: 8_000,
        attempts: 1,
        time_limit_ms: 40_000
      )

    assert report.kill, "no kill: #{inspect(report.attempts |> hd() |> Map.drop([:group]), pretty: true, limit: :infinity)}"
    assert report.time_to_kill_s > 0
    [attempt] = report.attempts
    assert Enum.sum(Enum.map(attempt.group, & &1.damage_dealt)) >= 8_000 * 0.9
    assert Enum.any?(attempt.group, &(&1.dps > 0))

    doc = Report.document([report], %{instance: "Stormtalon's Lair", command: "mix test", commit: "test"})
    assert [%{kills: 1}] = doc.summary
    assert %{"schema" => "bezgelor.encounter_sim.v1"} = Jason.decode!(Report.to_json(doc))
    assert Report.markdown(doc) =~ "Arcanist Breeze-Binder"
  end
end
