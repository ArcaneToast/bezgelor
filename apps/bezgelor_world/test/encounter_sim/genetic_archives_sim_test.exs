defmodule BezgelorWorld.EncounterSim.GeneticArchivesSimTest do
  @moduledoc """
  The published encounter-simulator run of the Genetic Archives (Level 3):
  twenty bots (`EncounterSim.Raid.composition(20, healers: 5)`: 2 tanks, 5
  healers, 13 damage dealers) at level 50 in dungeon gear fight each of the six bosses, `SIM_RUNS`
  times (default 1). Asserts the tuning target: every boss dies within its
  attempts and within its enrage where the guides give one (designed,
  docs/design/designed-values.md "Encounter simulator").

  On demand (real time, about an hour for the six). One boss per invocation keeps
  each under 10 minutes; `SIM_PREVIOUS` (comma-separated `.json` paths) merges
  earlier invocations' runs into the document:

      cd apps/bezgelor_world
      SIM_ENCOUNTERS=experiment_x89 SIM_ATTEMPTS=1 SIM_LIMIT_S=540 SIM_REPORT=/tmp/x89 \\
        ../../scripts/limited.sh mix test test/encounter_sim/genetic_archives_sim_test.exs --include encounter_sim
      # ... one per boss, then the last with
      # SIM_PREVIOUS=/tmp/x89.json,... SIM_REPORT=../../docs/community/test-reports/genetic-archives-sim-2026-10-12

  `SIM_REPORT` is a path without extension (`.json` and `.md` are written);
  `SIM_ENCOUNTERS` (comma-separated ids) limits the bosses; `SIM_ATTEMPTS`
  (default 2), `SIM_LIMIT_S` (default 720) bound the pulls; `SIM_DAMAGE_SCALE`
  and `SIM_BOSS_HEALTH` are what-if tuning; `SIM_NO_ASSERT=1` only measures.
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.EncounterSim
  alias BezgelorWorld.EncounterSim.Report

  @moduletag :encounter_sim
  @moduletag :database
  @moduletag timeout: :infinity

  @all ~w(experiment_x89 kuralak phagetech_prototypes phage_maw phageborn_convergence dreadphage_ohmna)

  # The tuning target: a kill within this many seconds (the enrages where there is one).
  @targets %{
    "experiment_x89" => 600,
    "kuralak" => 600,
    "phagetech_prototypes" => 585,
    "phage_maw" => 600,
    "phageborn_convergence" => 600,
    "dreadphage_ohmna" => 720
  }

  # Retail evidence for timings (docs/raids/genetic-archives.md).
  @reference %{
    "experiment_x89" => "no enrage (running out of floor); no published kill time",
    "kuralak" => "16-egg enrage: the fifth Cultivate, 73 + 4 x 66 = 337 s into phase 2 (RaidCore)",
    "phagetech_prototypes" => "berserk at 585 s (RaidCore)",
    "phage_maw" => "bomb waves 20/49/78 s, timeout 104 s, air phase 45 s (RaidCore)",
    "phageborn_convergence" => "midphase at 87 s then every 60 s, 29.5 s each; Equalize 31.5 s then 37 s (RaidCore)",
    "dreadphage_ohmna" => "Torrent every 60 s (40 s with the Maws); leech every ~25 s (RaidCore)"
  }

  setup do
    pid = Ecto.Adapters.SQL.Sandbox.start_owner!(BezgelorDb.Repo, shared: true, ownership_timeout: :infinity)
    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(pid) end)
    :ok
  end

  defp env_float(name), do: (v = System.get_env(name)) && String.to_float(v)
  defp env_int(name), do: (v = System.get_env(name)) && String.to_integer(v)

  # What-if health per boss: SIM_HEALTHS=laveka:9000000,... (SIM_BOSS_HEALTH applies to all).
  # The Convergence's five bosses (the encounter's own unit is an invisible controller): SIM_MEMBER_HEALTH for each.
  defp units_for("phageborn_convergence") do
    case env_int("SIM_MEMBER_HEALTH") do
      nil -> nil
      h -> Map.new([52_963, 52_964, 52_968, 52_970, 52_971], &{&1, h})
    end
  end

  defp units_for(_encounter), do: nil

  defp health_for(encounter) do
    per = for pair <- String.split(System.get_env("SIM_HEALTHS", ""), ",", trim: true), [k, v] = String.split(pair, ":"), into: %{}, do: {k, String.to_integer(v)}
    Map.get(per, encounter) || env_int("SIM_BOSS_HEALTH")
  end

  defp encounters do
    case System.get_env("SIM_ENCOUNTERS") do
      nil -> @all
      list -> String.split(list, ",", trim: true)
    end
  end

  test "Genetic Archives: twenty bots kill every boss within its enrage" do
    runs = String.to_integer(System.get_env("SIM_RUNS", "1"))

    reports =
      for encounter <- encounters(), n <- 1..runs do
        report =
          EncounterSim.run(
            world_id: 1462,
            encounter: encounter,
            # 2 tanks, 5 healers, 13 damage dealers in dungeon gear (EncounterSim.Raid)
            group_size: 20,
            healers: 5,
            gear: :dungeon,
            attempts: String.to_integer(System.get_env("SIM_ATTEMPTS", "2")),
            time_limit_ms: String.to_integer(System.get_env("SIM_LIMIT_S", "720")) * 1000,
            seed: n,
            boss_damage_scale: env_float("SIM_DAMAGE_SCALE"),
            boss_health: health_for(encounter),
            unit_health: units_for(encounter)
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
        instance: "Genetic Archives (normal)",
        commit: commit,
        reference: @reference,
        command:
          "cd apps/bezgelor_world && SIM_ENCOUNTERS=<boss> SIM_ATTEMPTS=1 SIM_LIMIT_S=540 SIM_REPORT=<path> ../../scripts/limited.sh mix test test/encounter_sim/genetic_archives_sim_test.exs --include encounter_sim (one invocation per boss, each under 10 minutes; SIM_PREVIOUS=<a.json>,<b.json> merges them into one document)",
        notes: [
          "Bots: a 20-player raid (EncounterSim.Raid.composition(20, healers: 5)): 2 tanks, 5 healers (Medic, Esper, Spellslinger), 13 damage dealers of every class; level 50 in dungeon gear (attunement runs through the veteran dungeons), unlimited resources.",
          "Each boss is pulled fresh in its own instance (for Ohmna the four Malfunctioning minibosses are killed first: the seal).",
          "Boss numbers are the encounter tuning in genetic-archives.json; cadences are guesses where RaidCore gives none (docs/raids/genetic-archives.md).",
          "The Phageborn Convergence ran with its four bosses at 2,500,000 each (SIM_MEMBER_HEALTH; the data has it now) and the raid stepping out of the Leader's channelled cones; Dreadphage Ohmna at 5,000,000 and 3,000,000 (SIM_HEALTHS) and was not killed at either (nor at 7,000,000); the other four bosses' runs are those of the 2026-10-12 report (commits 6408e7cc and cb28f428)."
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
