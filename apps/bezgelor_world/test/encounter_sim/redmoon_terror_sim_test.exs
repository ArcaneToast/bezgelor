defmodule BezgelorWorld.EncounterSim.RedmoonTerrorSimTest do
  @moduledoc """
  The published encounter-simulator run of the Redmoon Terror (Level 3 attempt): twenty bots
  (`EncounterSim.Raid.composition(20, healers: 5)`: 2 tanks, 5 healers, 13 damage dealers) at level 50 in
  dungeon gear fight Mordechai Redmoon (the only boss with a strategy so far: the bots stand at the
  airlock's anchors). Asserts the tuning target: a kill within the attempt and within 5 minutes (designed,
  docs/design/designed-values.md "Redmoon Terror"; the challenge asks for 4).

  On demand (real time, up to ten minutes):

      cd apps/bezgelor_world
      SIM_ATTEMPTS=1 SIM_LIMIT_S=540 SIM_REPORT=../../docs/community/test-reports/redmoon-terror-sim-2026-10-14 \\
        ../../scripts/limited.sh mix test test/encounter_sim/redmoon_terror_sim_test.exs --include encounter_sim

  `SIM_REPORT` is a path without extension (`.json` and `.md` are written); `SIM_ATTEMPTS` (default 2),
  `SIM_LIMIT_S` (default 720) bound the pulls; `SIM_DAMAGE_SCALE` and `SIM_BOSS_HEALTH` are what-if tuning;
  `SIM_NO_ASSERT=1` only measures.
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.EncounterSim
  alias BezgelorWorld.EncounterSim.Report

  @moduletag :encounter_sim
  @moduletag :database
  @moduletag timeout: :infinity

  @all ~w(mordechai_redmoon)

  # The tuning target: a kill within this many seconds (the challenge asks for 4 minutes: designed).
  @targets %{"mordechai_redmoon" => 300}

  # Retail evidence for timings (docs/raids/redmoon-terror.md).
  @reference %{
    "mordechai_redmoon" => "airlocks at 85/60/35/10 %, Shatter Shock 11 s then 22 s, Vicious Barrage 19 s then 44 s, orbs 22 s then 27 s (RaidCore); the challenge asks for under 4 minutes; no published kill time"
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
      nil -> @all
      list -> String.split(list, ",", trim: true)
    end
  end

  test "Redmoon Terror: twenty bots kill Mordechai Redmoon" do
    runs = String.to_integer(System.get_env("SIM_RUNS", "1"))

    reports =
      for encounter <- encounters(), n <- 1..runs do
        report =
          EncounterSim.run(
            world_id: 3032,
            encounter: encounter,
            # 2 tanks, 5 healers, 13 damage dealers in dungeon gear (EncounterSim.Raid)
            group_size: 20,
            healers: 5,
            gear: :dungeon,
            attempts: String.to_integer(System.get_env("SIM_ATTEMPTS", "2")),
            time_limit_ms: String.to_integer(System.get_env("SIM_LIMIT_S", "720")) * 1000,
            seed: n,
            boss_damage_scale: env_float("SIM_DAMAGE_SCALE"),
            boss_health: env_int("SIM_BOSS_HEALTH")
          )

        last = List.last(report.attempts)

        IO.puts(
          "[sim] #{encounter} run #{n}: #{report.result} ttk=#{inspect(report.time_to_kill_s)} wipes=#{report.wipes} " <>
            "deaths=#{report.attempts |> Enum.map(& &1.deaths) |> Enum.sum()} boss_end=#{last.boss_health_pct_at_end}% " <>
            "raid_dps=#{last.group |> Enum.map(& &1.dps) |> Enum.sum()} taken=#{last.group |> Enum.map(& &1.damage_taken) |> Enum.sum()} " <>
            "healed=#{last.group |> Enum.map(& &1.healing_received) |> Enum.sum()} dur=#{last.duration_s}s"
        )

        report
      end

    commit = System.cmd("git", ["rev-parse", "--short", "HEAD"], stderr_to_stdout: true) |> elem(0) |> String.trim()

    previous = for path <- String.split(System.get_env("SIM_PREVIOUS", ""), ",", trim: true), run <- Report.runs_from_file(path), do: run
    order = Map.new(Enum.with_index(@all))
    all_runs = Enum.sort_by(previous ++ reports, &Map.get(order, &1.encounter, 99))

    doc =
      Report.document(all_runs, %{
        instance: "Redmoon Terror (normal)",
        commit: commit,
        reference: @reference,
        command:
          "cd apps/bezgelor_world && SIM_ATTEMPTS=1 SIM_LIMIT_S=540 SIM_REPORT=<path> ../../scripts/limited.sh mix test test/encounter_sim/redmoon_terror_sim_test.exs --include encounter_sim",
        notes: [
          "Bots: a 20-player raid (EncounterSim.Raid.composition(20, healers: 5)): 2 tanks, 5 healers (Medic, Esper, Spellslinger), 13 damage dealers of every class; level 50 in dungeon gear, unlimited resources.",
          "Mordechai is pulled fresh in its own instance; in an airlock every bot stands at one of the four anchors (EncounterSim.Strategies.RedmoonTerror).",
          "Boss numbers are the encounter tuning in redmoon-terror.json: Mordechai's health (4,500,000) was set by this simulation (a first run at the client-table formula x 0.45, 33,750,000, left him at 65 % after 9 minutes: the bots deal about 22,000 damage a second), damage scale 0.1; cadences are RaidCore's where it gives them (docs/raids/redmoon-terror.md)."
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

    unless System.get_env("SIM_NO_ASSERT") do
      for r <- reports do
        assert r.kill, "#{r.encounter}: no kill in #{length(r.attempts)} pulls"
        assert r.time_to_kill_s <= @targets[r.encounter], "#{r.encounter}: #{r.time_to_kill_s} s"
      end
    end
  end
end
