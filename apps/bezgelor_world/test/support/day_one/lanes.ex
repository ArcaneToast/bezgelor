defmodule BezgelorWorld.DayOne.Lanes do
  @moduledoc """
  The lanes of a parallel day-one run (`DAY_ONE_PARALLEL=1`, `DAY_ONE_LANES`): reading the list,
  picking each lane's CharacterCreation row, and running the bots so that no lane can stop another.

  Each lane is prepared one after the other in the calling process (`prepare`: its creation row, its
  account, its config; fast), then played as its own Task under a `Task.Supervisor` with
  `Task.Supervisor.async_nolink/2`, so a bot that raises or exits ends that task only, never the test
  process or the other bots. The playing tasks start `stagger_s` seconds apart (the n-th lane that was
  prepared waits n times that), so the bots of one pack do not walk into the same first fights.

  A lane that cannot be prepared (no veteran creation row for its class and race, say) or whose bot
  crashes gets a failure report and progress file of its own, `<dir>/<name>.json`, `.md` and
  `.progress.json`, with the reason; the launcher splits those files per lane.
  """

  alias BezgelorWorld.DayOne.Report

  @paths %{"soldier" => 0, "settler" => 1, "scientist" => 2, "explorer" => 3}

  @doc """
  The character path of a name (`soldier`, `settler`, `scientist`, `explorer`) or number (`0`..`3`) as
  `{:ok, 0..3}`, or `:error`.
  """
  def parse_path(text) when is_binary(text) do
    text = text |> String.trim() |> String.downcase()

    case Map.fetch(@paths, text) do
      {:ok, n} ->
        {:ok, n}

      :error ->
        case Integer.parse(text) do
          {n, ""} when n in 0..3 -> {:ok, n}
          _ -> :error
        end
    end
  end

  @doc "The name of a path number (0 `soldier`, 1 `settler`, 2 `scientist`, 3 `explorer`)."
  def path_name(n), do: Enum.find_value(@paths, fn {name, i} -> if i == n, do: name end)

  @doc """
  `faction/class/race[/mode],...` into lane maps (`:faction_name`, `:class_name`, `:race_name`, `:mode`).
  A lane without a mode takes `default_mode`. `{:error, message}` for an empty list or a malformed entry.

  An entry may carry a segment of its own, `faction/class/race/mode/FROM-TO/world:x,y,z:level`: the bot starts
  at that world, position and level (`:start_at`, as `parse_start_at/1` reads it), plays to level TO (`:target`)
  and names its files with the segment (`name/1`: `...-6-9`), so segments of one lane do not share a file. The start
  has commas in it, so a list with a segment is separated by `|` instead of `,` (a single segment entry too).

  Any entry may end with `/path=settler` (`path=` and a name or number 0..3, see `parse_path/1`): the lane's
  character path (`:path`, 0 Soldier .. 3 Explorer). A lane without it has no `:path` key and the bot plays Soldier;
  a lane with a non-Soldier path adds the path name to its file base (`name/1`: `...-strict-settler`).
  """
  def parse(nil, _default_mode), do: {:error, "DAY_ONE_LANES (faction/class/race[/mode],...) is needed"}

  def parse(text, default_mode) do
    separator = if String.contains?(text, "|") or text =~ ~r{/\d+-\d+/}, do: "|", else: ","
    specs = text |> String.split(separator, trim: true) |> Enum.map(&String.trim/1)

    parsed =
      Enum.map(specs, fn spec ->
        {fields, path} = split_path(String.split(spec, "/"))

        lane =
          case fields do
            [f, c, r] -> {:ok, %{faction_name: f, class_name: c, race_name: r, mode: default_mode}}
            [f, c, r, m] -> {:ok, %{faction_name: f, class_name: c, race_name: r, mode: m}}
            [f, c, r, m, segment, start_at] -> segment_lane(f, c, r, m, segment, start_at, spec)
            _ -> {:error, "bad DAY_ONE_LANES entry #{inspect(spec)}"}
          end

        with_path(lane, path, spec)
      end)

    cond do
      parsed == [] -> {:error, "DAY_ONE_LANES has no lane"}
      err = Enum.find(parsed, &match?({:error, _}, &1)) -> err
      true -> {:ok, Enum.map(parsed, fn {:ok, lane} -> lane end)}
    end
  end

  # A trailing `path=NAME` field is taken off the entry before the positional fields are read.
  defp split_path(fields) do
    case List.last(fields) do
      "path=" <> path -> {Enum.drop(fields, -1), path}
      _ -> {fields, nil}
    end
  end

  defp with_path(lane, nil, _spec), do: lane
  defp with_path({:error, _} = err, _path, _spec), do: err

  defp with_path({:ok, lane}, path, spec) do
    case parse_path(path) do
      {:ok, n} -> {:ok, Map.put(lane, :path, n)}
      :error -> {:error, "bad DAY_ONE_LANES entry #{inspect(spec)} (path must be soldier, settler, scientist or explorer)"}
    end
  end

  defp segment_lane(f, c, r, m, segment, start_at, spec) do
    with [from, to] <- String.split(segment, "-"),
         {_, ""} <- Integer.parse(from),
         {target, ""} <- Integer.parse(to),
         {:ok, parsed} <- parse_start_at(start_at) do
      {:ok, %{faction_name: f, class_name: c, race_name: r, mode: m, segment: segment, target: target, start_at: parsed}}
    else
      _ -> {:error, "bad DAY_ONE_LANES entry #{inspect(spec)}"}
    end
  end

  @doc """
  `world:x,y,z:level` (the DAY_ONE_START_AT form) into `{:ok, {world, {x, y, z}, level}}`, or `:error`.
  """
  def parse_start_at(text) do
    with [world, xyz, level] <- String.split(text, ":"),
         {world, ""} <- Integer.parse(world),
         {level, ""} <- Integer.parse(level),
         [_, _, _] = parts <- String.split(xyz, ","),
         [{x, ""}, {y, ""}, {z, ""}] <- Enum.map(parts, &Float.parse(String.trim(&1))) do
      {:ok, {world, {x, y, z}, level}}
    else
      _ -> :error
    end
  end

  @doc """
  `DAY_ONE_KILL` (`name@seconds[,name@seconds]`, a lane's file base and the seconds after its bot started):
  the seconds after which that lane's bot is killed, or nil. An isolation drill: the lane then fails alone
  and the other bots go on.
  """
  def kill_after(nil, _name), do: nil

  def kill_after(spec, name) do
    spec
    |> String.split(",", trim: true)
    |> Enum.find_value(fn entry ->
      with [lane, secs] <- entry |> String.trim() |> String.split("@"),
           true <- lane == name,
           {seconds, ""} <- Float.parse(secs) do
        seconds
      else
        _ -> nil
      end
    end)
  end

  @doc "Kill the calling process after `seconds` (from another process), as the DAY_ONE_KILL drill does."
  def kill_me_after(seconds) do
    victim = self()

    spawn(fn ->
      Process.sleep(round(seconds * 1000))
      IO.puts("[day one] DAY_ONE_KILL: killing the bot of this lane now")
      Process.exit(victim, :kill)
    end)

    :ok
  end

  @doc """
  The file base of a parallel lane: `<faction>-<race>-<class>-<mode>`, with `-<path>` for a path other than
  Soldier and `-<from>-<to>` for a segment.
  """
  def name(lane) do
    base = "#{lane.faction_name}-#{lane.race_name}-#{lane.class_name}-#{lane.mode}"
    base = if lane[:path] in [nil, 0], do: base, else: base <> "-" <> path_name(lane.path)
    if lane[:segment], do: base <> "-" <> lane.segment, else: base
  end

  @doc """
  The CharacterCreation row for a class, faction and start (sex 0, enabled) of the wanted race, from the
  table rows (maps with string or atom keys). `{:ok, {creation_id, race_id}}`, or `{:error, message}` when
  the combination has no row (a Granok stalker has none, for example).
  """
  def pick_creation(rows, class, faction, start, wanted_race) do
    field = fn r, key -> Map.get(r, key) || Map.get(r, String.to_atom(to_string(key))) end

    matching =
      rows
      |> Enum.filter(fn r ->
        field.(r, :classId) == class and field.(r, :factionId) == faction and
          field.(r, :characterCreationStartEnum) == start and field.(r, :sex) == 0 and field.(r, :enabled) != false
      end)
      |> Enum.sort_by(&{field.(&1, :raceId) != wanted_race, field.(&1, :id) || field.(&1, :ID)})

    case matching do
      [r | _] ->
        if field.(r, :raceId) == wanted_race do
          {:ok, {field.(r, :id) || field.(r, :ID), field.(r, :raceId)}}
        else
          {:error, "no CharacterCreation row of race #{wanted_race} for class #{class}, faction #{faction}, start #{start}"}
        end

      [] ->
        {:error, "no CharacterCreation row for class #{class}, faction #{faction}, start #{start}"}
    end
  end

  @doc """
  Run the lanes. `prepare.(lane)` returns the lane's bot config (or raises, or returns `{:error, message}`);
  `play.(lane, config)` plays the bot and returns its report. Options: `:dir` (where failure files go),
  `:stagger_s` (default 20). Returns one map per lane, in order: `%{lane, name, status: :ok | :error,
  report, error}`.
  """
  def run_all(lanes, prepare, play, opts) do
    dir = Keyword.fetch!(opts, :dir)
    stagger_ms = round(Keyword.get(opts, :stagger_s, 20) * 1000)

    prepared =
      for lane <- lanes do
        case safely(fn -> prepare.(lane) end) do
          {:error, message} -> {lane, {:error, message}}
          config when is_map(config) -> {lane, {:ok, config}}
          other -> {lane, {:error, "prepare returned #{inspect(other)}"}}
        end
      end

    {:ok, sup} = Task.Supervisor.start_link()

    {started, _rank} =
      Enum.map_reduce(prepared, 0, fn
        {lane, {:ok, config}}, rank ->
          task =
            Task.Supervisor.async_nolink(sup, fn ->
              if rank > 0, do: Process.sleep(rank * stagger_ms)
              play.(lane, config)
            end)

          {{lane, config, task}, rank + 1}

        {lane, {:error, message}}, rank ->
          {{lane, {:error, message}, nil}, rank}
      end)

    # A lane that could not be prepared is on record at once, not when the others are done.
    failed_early =
      for {lane, {:error, message}, nil} <- started, into: %{}, do: {lane, fail(lane, name(lane), dir, message)}

    # The others are collected as they end, so a crashed or killed bot has its failure files while the rest play.
    pending = for {lane, _, %Task{} = t} <- started, into: %{}, do: {t, lane}
    finished = collect(pending, dir, %{})

    results =
      for {lane, _, task} <- started do
        if task, do: Map.fetch!(finished, lane), else: Map.fetch!(failed_early, lane)
      end

    Supervisor.stop(sup)
    results
  end

  defp collect(pending, _dir, acc) when map_size(pending) == 0, do: acc

  defp collect(pending, dir, acc) do
    ended =
      pending
      |> Map.keys()
      |> Task.yield_many(500)
      |> Enum.filter(fn {_task, res} -> res != nil end)

    acc =
      Enum.reduce(ended, acc, fn {task, res}, acc ->
        lane = Map.fetch!(pending, task)
        name = name(lane)

        result =
          case res do
            {:ok, report} -> %{lane: lane, name: name, status: :ok, report: report, error: nil}
            {:exit, reason} -> fail(lane, name, dir, "the bot crashed: " <> Exception.format_exit(reason))
          end

        Map.put(acc, lane, result)
      end)

    collect(Map.drop(pending, Enum.map(ended, &elem(&1, 0))), dir, acc)
  end

  defp fail(lane, name, dir, message) do
    write_failure(lane, Path.join(dir, name), message)
    %{lane: lane, name: name, status: :error, report: nil, error: message}
  end

  defp safely(fun) do
    fun.()
  rescue
    e -> {:error, Exception.message(e)}
  catch
    kind, reason -> {:error, "#{kind}: #{inspect(reason)}"}
  end

  @doc """
  Write the failure files of a lane that could not run: `<base>.json` and `.md` (a report with result
  `error` and one `lane_failed` blocker) and `<base>.progress.json` (state `error`, the message).
  """
  def write_failure(lane, base, message) do
    config = %{
      class_name: lane.class_name,
      faction_name: String.capitalize(lane.faction_name),
      race_name: lane.race_name,
      mode: lane.mode,
      target_level: nil
    }

    report =
      Report.new(config)
      |> Report.blocker(:lane_failed, detail: String.slice(message, 0, 500), logs: [])
      |> Report.note("lane #{Path.basename(base)} did not run: #{String.slice(message, 0, 500)}")
      |> Report.finish(:error, 0)

    Report.write(report, base)

    progress = %{
      class: lane.class_name,
      faction: config.faction_name,
      state: "error",
      error: message,
      level: nil,
      elapsed_s: 0,
      minutes_since_level: 0,
      deaths: 0,
      blockers: [%{kind: "lane_failed", quest: nil, objective: nil, count: 1, at_s: 0, detail: String.slice(message, 0, 500)}],
      notes: [],
      updated_at: DateTime.utc_now() |> DateTime.to_iso8601()
    }

    # A bot that crashed after it had written progress keeps its level and deaths; the failure is added to them.
    path = base <> ".progress.json"

    progress =
      with {:ok, text} <- File.read(path),
           {:ok, %{} = old} <- Jason.decode(text) do
        old
        |> Map.merge(%{"state" => "error", "error" => message, "updated_at" => progress.updated_at})
        |> Map.update("blockers", progress.blockers, &(&1 ++ progress.blockers))
      else
        _ -> progress
      end

    File.write!(path, Jason.encode_to_iodata!(progress, pretty: true))
    :ok
  end
end
