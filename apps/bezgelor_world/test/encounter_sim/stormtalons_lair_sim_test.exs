defmodule BezgelorWorld.EncounterSim.StormtalonsLairSimTest do
  @moduledoc """
  The published encounter-simulator run of Stormtalon's Lair (normal): each
  boss and both minibosses, `SIM_RUNS` times (default 1), five bots at level
  20 in quest gear. Asserts the tuning target: every boss dies within its
  attempts, in a sensible time (designed, docs/design/designed-values.md
  "Encounter simulator").

  On demand (real time, about 15 minutes per run of the five encounters):

      cd apps/bezgelor_world
      SIM_RUNS=3 SIM_REPORT=../../docs/community/test-reports/stormtalons-lair-sim-2026-10-13 \\
        LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/encounter_sim/stormtalons_lair_sim_test.exs --include encounter_sim

  `SIM_REPORT` is a path without extension: `.json` and `.md` are written.
  `SIM_ENCOUNTERS` (comma-separated ids) limits the encounters; `SIM_ATTEMPTS`
  (default 3) and `SIM_LIMIT_S` (default 600) bound the pulls.
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.EncounterSim
  alias BezgelorWorld.EncounterSim.Report

  @moduletag :encounter_sim
  @moduletag :database
  @moduletag timeout: :infinity

  # The tuning target: a kill within this many seconds (retail reference in the report).
  @targets %{"blade_wind" => 300, "aethros" => 360, "stormtalon" => 360, "breeze_binder" => 240, "drift_catcher" => 240}

  # Retail reference times (normal, level 20): see docs/dungeons/stormtalons-lair.md "Timings".
  @reference %{
    "blade_wind" => "2-3 min (guess: estimate from normal-mode video lengths and descriptions)",
    "aethros" => "2.5-3.5 min, two Tempests (guess: estimate from normal-mode video lengths and descriptions)",
    "stormtalon" => "3-4 min, two Static Waves (guess: estimate from normal-mode video lengths and descriptions)",
    "breeze_binder" => "about 1.5 min (guess: estimate from normal-mode video lengths and descriptions)",
    "drift_catcher" => "about 1.5 min (guess: estimate from normal-mode video lengths and descriptions)"
  }

  setup do
    pid = Ecto.Adapters.SQL.Sandbox.start_owner!(BezgelorDb.Repo, shared: true, ownership_timeout: :infinity)
    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(pid) end)
    :ok
  end

  defp env_float(name), do: (v = System.get_env(name)) && String.to_float(v)
  defp env_int(name), do: (v = System.get_env(name)) && String.to_integer(v)

  defp encounters do
    case System.get_env("SIM_ENCOUNTERS") do
      nil -> ["blade_wind", "aethros", "stormtalon", "breeze_binder", "drift_catcher"]
      list -> String.split(list, ",", trim: true)
    end
  end

  test "Stormtalon's Lair: five bots clear every boss in a sensible time" do
    runs = String.to_integer(System.get_env("SIM_RUNS", "1"))

    reports =
      for encounter <- encounters(), n <- 1..runs do
        miniboss = if encounter == "drift_catcher", do: :drift_catcher, else: :breeze_binder

        report =
          EncounterSim.run(
            world_id: 382,
            encounter: encounter,
            map_args: %{miniboss: miniboss},
            attempts: String.to_integer(System.get_env("SIM_ATTEMPTS", "3")),
            time_limit_ms: String.to_integer(System.get_env("SIM_LIMIT_S", "600")) * 1000,
            seed: n,
            # What-if tuning on top of the JSON's (SIM_DAMAGE_SCALE, SIM_BOSS_HEALTH).
            boss_damage_scale: env_float("SIM_DAMAGE_SCALE"),
            boss_health: env_int("SIM_BOSS_HEALTH")
          )

        IO.puts(
          "[sim] #{encounter} run #{n}: #{report.result} ttk=#{inspect(report.time_to_kill_s)} wipes=#{report.wipes} " <>
            "deaths=#{report.attempts |> Enum.map(& &1.deaths) |> Enum.sum()}"
        )

        report
      end

    commit = System.cmd("git", ["rev-parse", "--short", "HEAD"], stderr_to_stdout: true) |> elem(0) |> String.trim()

    doc =
      Report.document(reports, %{
        instance: "Stormtalon's Lair (normal)",
        commit: commit,
        reference: @reference,
        command:
          "cd apps/bezgelor_world && SIM_RUNS=#{runs} SIM_REPORT=<path> LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/encounter_sim/stormtalons_lair_sim_test.exs --include encounter_sim",
        notes: [
          "Bots: Warrior tank, Medic healer, Stalker, Spellslinger and Engineer, level 20, level 18-20 green quest gear, unlimited resources, 0.7 chance to step out of a telegraph whose cast gives 0.5 s or more.",
          "Each boss is pulled fresh in its own instance (the bosses before it are killed first when the fight needs it, e.g. Aethros before Stormtalon).",
          "Boss numbers are the encounter tuning in stormtalons-lair.json; cadences are guesses (docs/dungeons/stormtalons-lair.md)."
        ]
      })

    case System.get_env("SIM_REPORT") do
      nil ->
        :ok

      path ->
        File.write!(path <> ".json", Report.to_json(doc))
        File.write!(path <> ".md", Report.markdown(doc))
    end

    IO.puts(Report.markdown(doc) |> String.split("## Runs") |> hd())

    for r <- reports do
      assert r.kill, "#{r.encounter}: no kill in #{length(r.attempts)} pulls"
      assert r.time_to_kill_s <= @targets[r.encounter], "#{r.encounter}: #{r.time_to_kill_s} s"
    end
  end
end
