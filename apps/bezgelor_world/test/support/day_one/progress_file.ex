defmodule BezgelorWorld.DayOne.ProgressFile do
  @moduledoc """
  The live progress file of a bot (`config[:progress_file]`), read while a run is in progress.

  It is written on events (a level-up, a death, a blocker) and as a heartbeat from the bot's receive loop,
  at most once per `interval_ms/0`. Without the heartbeat a bot that was working quietly (no death, no level,
  no blocker yet) had no file at all, which a reader cannot tell from a bot that never started, and a file
  that last changed minutes ago looked like a stalled bot (`minutes_since_level` is brought forward by the
  file's `updated_at`). The write goes through a temporary file and a rename, so a poller never reads half a file.
  """

  @interval_ms 10_000

  @doc "The least time between two writes."
  def interval_ms, do: @interval_ms

  @doc """
  Is a write due? `previous_ms` is the monotonic time of the last write, or nil for none yet (monotonic time can
  be negative, so there is no default of 0 to compare against).
  """
  @spec due?(integer() | nil, integer()) :: boolean()
  def due?(nil, _now_ms), do: true
  def due?(previous_ms, now_ms), do: now_ms - previous_ms >= @interval_ms

  @max_quests 12

  @doc """
  The quests of the log that are accepted and not complete, for the progress file: at most 12, lowest id
  first. `quests` is the log's `%{id => %{state, objectives}}`; `lookup` gives `{title, [{objective_id, text,
  needed}]}` for a quest id (or nil); `accepted` is the Accepted state value. Each objective carries its
  progress; the ones already at `needed` are left out, so the list shows what is still to do.
  """
  @spec active_quests(map(), term(), (non_neg_integer() -> {String.t() | nil, list()} | nil)) :: [map()]
  def active_quests(quests, accepted, lookup) do
    quests
    |> Map.values()
    |> Enum.filter(&(&1.state == accepted))
    |> Enum.sort_by(& &1.id)
    |> Enum.take(@max_quests)
    |> Enum.map(fn q ->
      {name, objectives} = lookup.(q.id) || {nil, []}

      open =
        objectives
        |> Enum.with_index()
        |> Enum.map(fn {{id, text, needed}, i} ->
          %{id: id, text: text, progress: Enum.at(q.objectives, i, 0), needed: needed}
        end)
        |> Enum.reject(&(&1.progress >= &1.needed))

      %{id: q.id, name: name, objectives: open}
    end)
  end

  @doc """
  The target the bot is walking to: `walk_quest` (a quest id or nil) and `journey` (`{world, {x, y, z}, _}` or nil).
  Nil when neither is known.
  """
  @spec target(non_neg_integer() | nil, term()) :: map() | nil
  def target(nil, nil), do: nil

  def target(quest_id, journey) do
    base = if quest_id, do: %{quest: quest_id}, else: %{}

    case journey do
      {world, {x, y, z}, _} -> Map.put(base, :to, %{world: world, x: round(x), y: round(y), z: round(z)})
      _ -> base
    end
  end

  @doc "A position as `%{world, x, y, z}` (rounded to whole units)."
  @spec position(term(), {number(), number(), number()}) :: map()
  def position(world, {x, y, z}), do: %{world: world, x: round(x), y: round(y), z: round(z)}

  @doc "Write `data` as JSON to `path` (atomically); `:ok`, or `:error` when it cannot be written."
  @spec write(String.t(), map()) :: :ok | :error
  def write(path, data) do
    tmp = path <> ".tmp"
    File.mkdir_p!(Path.dirname(path))
    File.write!(tmp, Jason.encode_to_iodata!(data, pretty: true))
    File.rename!(tmp, path)
    :ok
  rescue
    _ -> :error
  end
end
