defmodule BezgelorWorld.EncounterSim.DatascapeSimTest do
  @moduledoc """
  The published encounter-simulator run of the Datascape (Level 3 attempt): twenty bots
  (`EncounterSim.Raid.composition(20, healers: 5)`: 2 tanks, 5 healers, 13 damage dealers) at level 50 in
  dungeon gear fight the bosses of the raid, `SIM_RUNS` times (default 1). Asserts the tuning target: every
  boss dies within its attempts and within ten minutes (designed, docs/design/designed-values.md "Datascape").

  On demand (real time, up to ten minutes a boss). `SIM_PREVIOUS` (comma-separated `.json` paths) merges
  earlier invocations' runs into the document:

      cd apps/bezgelor_world
      SIM_ENCOUNTERS=system_daemons SIM_ATTEMPTS=1 SIM_LIMIT_S=660 SIM_REPORT=/tmp/daemons \\
        ../../scripts/limited.sh mix test test/encounter_sim/datascape_sim_test.exs --include encounter_sim

  `SIM_REPORT` is a path without extension (`.json` and `.md` are written);
  `SIM_ENCOUNTERS` (comma-separated ids) limits the bosses; `SIM_ATTEMPTS`
  (default 2), `SIM_LIMIT_S` (default 720) bound the pulls; `SIM_DAMAGE_SCALE`,
  `SIM_BOSS_HEALTH` and `SIM_HEALTHS` (`boss:health,...`) are what-if tuning; `SIM_NO_ASSERT=1` only measures.
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.EncounterSim
  alias BezgelorWorld.EncounterSim.Report

  @moduletag :encounter_sim
  @moduletag :database
  @moduletag timeout: :infinity

  @all ~w(system_daemons maelstrom_authority gloomclaw volatility_lattice avatus)

  # The tuning target: a kill within this many seconds (the enrages where there is one).
  @targets %{
    "system_daemons" => 600,
    "maelstrom_authority" => 600,
    "gloomclaw" => 600,
    "volatility_lattice" => 600,
    "avatus" => 600
  }

  # Retail evidence for timings (docs/raids/datascape.md).
  @reference %{
    "system_daemons" => "no published kill time",
    "maelstrom_authority" => "no published kill time",
    "gloomclaw" => "no published kill time",
    "volatility_lattice" => "no published kill time",
    "avatus" => "no published kill time"
  }

  setup do
    pid = Ecto.Adapters.SQL.Sandbox.start_owner!(BezgelorDb.Repo, shared: true, ownership_timeout: :infinity)
    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(pid) end)
    :ok
  end

  defp env_float(name), do: (v = System.get_env(name)) && String.to_float(v)
  defp env_int(name), do: (v = System.get_env(name)) && String.to_integer(v)

  # What-if health per boss: SIM_HEALTHS=laveka:9000000,... (SIM_BOSS_HEALTH applies to all).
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

  test "Datascape: twenty bots kill each boss" do
    runs = String.to_integer(System.get_env("SIM_RUNS", "1"))

    reports =
      for encounter <- encounters(), n <- 1..runs do
        report =
          EncounterSim.run(
            world_id: 1333,
            encounter: encounter,
            # 2 tanks, 5 healers, 13 damage dealers in dungeon gear (EncounterSim.Raid)
            group_size: 20,
            healers: 5,
            gear: :dungeon,
            attempts: String.to_integer(System.get_env("SIM_ATTEMPTS", "2")),
            time_limit_ms: String.to_integer(System.get_env("SIM_LIMIT_S", "720")) * 1000,
            seed: n,
            boss_damage_scale: env_float("SIM_DAMAGE_SCALE"),
            boss_health: health_for(encounter)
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
        instance: "Datascape (normal)",
        commit: commit,
        reference: @reference,
        command:
          "cd apps/bezgelor_world && SIM_ENCOUNTERS=<boss> SIM_ATTEMPTS=1 SIM_LIMIT_S=600 SIM_REPORT=<path> ../../scripts/limited.sh mix test test/encounter_sim/datascape_sim_test.exs --include encounter_sim (a boss takes up to ten minutes; SIM_PREVIOUS=<a.json>,<b.json> merges invocations into one document)",
        notes: [
          "Bots: a 20-player raid (EncounterSim.Raid.composition(20, healers: 5)): 2 tanks, 5 healers (Medic, Esper, Spellslinger), 13 damage dealers of every class; level 50 in dungeon gear (attunement runs through the veteran dungeons), unlimited resources.",
          "Each boss is pulled fresh in its own instance (EncounterSim.Strategies.Datascape; Avatus after its sealing pairs are dead). The raid steps out of the channelled beams and stays out.",
          "Gloomclaw and the Maelstrom Authority were tuned by this simulation (datascape.json); the System Daemons, the Volatility Lattice and Avatus were not killed by the bot raid at any health tried, so their health is the formula x 0.45 or the retail value x 0.45, untuned (#331): the System Daemons ran at 5,000,000 each and Avatus at 12,000,000 (SIM_HEALTHS), the Lattice at its formula health. The Limbo Infomatrix and the elemental pairs were not simulated.",
          "Boss numbers are the encounter tuning in datascape.json; cadences are guesses where RaidCore gives none (docs/raids/datascape.md)."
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
