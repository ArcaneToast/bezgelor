defmodule BezgelorWorld.EncounterSim.Report do
  @moduledoc """
  Publishing encounter-simulator runs (`docs/community/test-reports/`): one
  JSON document (schema `bezgelor.encounter_sim.v1`) and its Markdown summary.

  `bezgelor.encounter_sim.v1`: `schema`, `date`, `commit`, `instance`,
  `command` (reproduces the run), `notes`, `runs` (every
  `BezgelorWorld.EncounterSim.run/1` report: `encounter`, `name`,
  `difficulty`, `boss_creature_id`, `boss_max_health`, `result`, `kill`,
  `time_to_kill_s`, `wipes`, `attempts` [per pull: `result`, `duration_s`,
  `boss_health_pct_at_end`, `deaths`, `phases`, `mechanic_events`,
  `moments_of_opportunity`, `group` (per bot: damage dealt, DPS, damage
  taken, healing received, deaths), `mechanics` (per Spell4: hits on the
  group, players hit, casts), `damage_taken_by_source`], `group`, `settings`),
  and `summary` (per encounter: runs, kills, median time to kill, wipes,
  deaths, retail reference times).
  """

  @doc "The publishable document."
  def document(runs, meta) do
    %{
      schema: "bezgelor.encounter_sim.v1",
      date: Map.get(meta, :date, Date.to_iso8601(Date.utc_today())),
      commit: Map.get(meta, :commit),
      instance: Map.get(meta, :instance),
      command: Map.get(meta, :command),
      notes: Map.get(meta, :notes, []),
      summary: summary(runs, Map.get(meta, :reference, %{})),
      runs: runs
    }
  end

  @doc "The document as JSON (atoms, tuples and sets made plain)."
  def to_json(doc), do: doc |> jsonable() |> Jason.encode!(pretty: true)

  @doc "Per encounter: runs, kills, median and range of time to kill, wipes, deaths."
  def summary(runs, reference \\ %{}) do
    runs
    |> Enum.group_by(& &1.encounter)
    |> Enum.map(fn {encounter, rs} ->
      times = rs |> Enum.map(& &1.time_to_kill_s) |> Enum.reject(&is_nil/1) |> Enum.sort()
      deaths = rs |> Enum.flat_map(& &1.attempts) |> Enum.map(& &1.deaths) |> Enum.sum()

      %{
        encounter: encounter,
        name: hd(rs).name,
        boss_max_health: hd(rs).boss_max_health,
        runs: length(rs),
        kills: Enum.count(rs, & &1.kill),
        median_time_to_kill_s: median(times),
        min_time_to_kill_s: List.first(times),
        max_time_to_kill_s: List.last(times),
        wipes: rs |> Enum.map(& &1.wipes) |> Enum.sum(),
        deaths: deaths,
        reference: Map.get(reference, encounter)
      }
    end)
    |> Enum.sort_by(& &1.encounter)
  end

  defp median([]), do: nil

  defp median(list) do
    n = length(list)
    if rem(n, 2) == 1, do: Enum.at(list, div(n, 2)), else: Float.round((Enum.at(list, div(n, 2) - 1) + Enum.at(list, div(n, 2))) / 2, 1)
  end

  @doc "The document's Markdown summary."
  def markdown(doc) do
    """
    # Encounter simulator: #{doc.instance} (#{doc.date})

    The raw numbers are in the JSON file of the same name (schema
    `#{doc.schema}`). All data is synthetic: five in-process bot players
    (tank, healer, three damage dealers) fighting each boss in a real zone
    instance on a test server. Commit `#{doc.commit}`.

    Reproduce:

    ```bash
    #{doc.command}
    ```

    ## Summary

    | Encounter | Boss health | Runs | Kills | Time to kill (median, range) | Wipes | Deaths | Retail reference |
    |---|---|---|---|---|---|---|---|
    #{Enum.map_join(doc.summary, "\n", &summary_row/1)}

    #{Enum.map_join(doc.notes, "\n", &"- #{&1}")}

    ## Runs

    #{Enum.map_join(doc.runs, "\n\n", &run_section/1)}
    """
  end

  defp summary_row(s) do
    ttk =
      case s.median_time_to_kill_s do
        nil -> "no kill"
        m -> "#{fmt_s(m)} (#{fmt_s(s.min_time_to_kill_s)}-#{fmt_s(s.max_time_to_kill_s)})"
      end

    "| #{s.name} | #{s.boss_max_health} | #{s.runs} | #{s.kills} | #{ttk} | #{s.wipes} | #{s.deaths} | #{s.reference || ""} |"
  end

  defp run_section(run) do
    attempts =
      Enum.map_join(run.attempts, "\n", fn a ->
        "| #{a.attempt} | #{a.result} | #{fmt_s(a.duration_s)} | #{a.boss_health_pct_at_end}% | #{a.deaths} | #{a.moments_of_opportunity} | " <>
          Enum.map_join(a.mechanic_events, ", ", &"#{&1.mechanic} #{&1.outcome} @#{&1.at_s}s") <> " |"
      end)

    last = List.last(run.attempts)

    group =
      Enum.map_join(last.group, "\n", fn g ->
        "| #{g.role} | #{g.class} | #{g.dps} | #{g.damage_dealt} | #{g.damage_taken} | #{g.healing_received} | #{g.deaths} |"
      end)

    mechanics =
      last.mechanics
      |> Enum.take(12)
      |> Enum.map_join("\n", &"| #{&1.spell4_id} | #{&1.name} | #{&1.casts} | #{&1.hits} | #{&1.players_hit} |")

    """
    ### #{run.name} (#{run.difficulty}): #{run.result}#{if run.time_to_kill_s, do: " in #{fmt_s(run.time_to_kill_s)}", else: ""}, #{run.wipes} wipe(s)

    | Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
    |---|---|---|---|---|---|---|
    #{attempts}

    Last pull, per bot:

    | Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
    |---|---|---|---|---|---|---|
    #{group}

    Mechanics that hit the group (last pull):

    | Spell4 | Name | Casts | Hits | Players hit |
    |---|---|---|---|---|
    #{mechanics}
    """
  end

  defp fmt_s(nil), do: "-"
  defp fmt_s(s) when is_number(s), do: "#{div(trunc(s), 60)}:#{String.pad_leading(Integer.to_string(rem(trunc(s), 60)), 2, "0")}"

  # Atoms and tuples into JSON-friendly values.
  defp jsonable(%MapSet{} = s), do: s |> MapSet.to_list() |> jsonable()
  defp jsonable(%{__struct__: _} = s), do: s |> Map.from_struct() |> jsonable()
  defp jsonable(m) when is_map(m), do: Map.new(m, fn {k, v} -> {to_string(k), jsonable(v)} end)
  defp jsonable(l) when is_list(l), do: Enum.map(l, &jsonable/1)
  defp jsonable(t) when is_tuple(t), do: t |> Tuple.to_list() |> jsonable()
  defp jsonable(a) when is_atom(a) and a not in [nil, true, false], do: to_string(a)
  defp jsonable(v), do: v
end
