defmodule Bezgelor.Events.Rollups do
  @moduledoc """
  Tier 2: high-frequency activity summed per minute (user decisions 1 and 2).

  A `:rollup` event (`combat.damage_dealt`, `zone.population`, ...) never
  becomes a row of its own. Its taxonomy entry names the `scopes` it is
  summed over and the `fields` measured:

  - scope `:character` keys on `character_id`, `:zone` on
    `"world_id/instance_id"`, `:global` on `""`;
  - a `:counter` (combat) is updated by the emitting process with one
    `:ets.update_counter/4` per scope and field (count and integer sum): no
    message, no lock, nothing that waits;
  - a `:gauge` (performance samples, every 10 s) is a cast to this process,
    which keeps count, sum, min and max (floats).

  Every `flush_ms` (10 s) the minutes that have ended are taken out of the
  table, merged into one row per (minute, type, scope, key, field) and written
  through the sink, which upserts (adds counts and sums, keeps min and max),
  so a late straggler or a second node only adds to the minute.

  Row: `minute`, `type`, `scope`, `scope_key`, `field` (`"count"` for a pure
  occurrence count), `count`, `sum`, `min`, `max`.
  """

  use GenServer

  alias Bezgelor.Events.Buffer

  require Logger

  @table :bezgelor_events_rollups
  @default_flush_ms 10_000

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: __MODULE__)

  @doc """
  Record a rollup event (`Bezgelor.Events.emit/2` calls this). `entry` is
  the taxonomy entry, `attrs` the filled attributes, `at_s` the unix second.
  """
  @spec record(map(), map(), integer()) :: :ok
  def record(%{rollup: %{kind: kind, scopes: scopes, fields: fields}, type: type}, attrs, at_s) do
    minute = at_s - rem(at_s, 60)

    for scope <- scopes, key = scope_key(scope, attrs), key != nil do
      case kind do
        :counter -> count(minute, type, scope, key, fields, attrs)
        :gauge -> gauge(minute, type, scope, key, fields, attrs)
      end
    end

    :ok
  end

  def record(_entry, _attrs, _at), do: :ok

  defp scope_key(:global, _), do: ""
  defp scope_key(:character, %{character_id: id}) when is_integer(id), do: Integer.to_string(id)

  defp scope_key(:zone, %{world_id: w} = attrs) when is_integer(w),
    do: "#{w}/#{Map.get(attrs, :instance_id) || 0}"

  defp scope_key(_, _), do: nil

  defp count(minute, type, scope, key, [], _attrs), do: bump({minute, type, scope, key, "count"}, 0)

  defp count(minute, type, scope, key, fields, attrs) do
    for field <- fields do
      amount =
        case Map.get(attrs, field) do
          n when is_integer(n) -> n
          n when is_float(n) -> round(n)
          _ -> 0
        end

      bump({minute, type, scope, key, Atom.to_string(field)}, amount)
    end
  end

  defp bump(key, amount) do
    :ets.update_counter(@table, key, [{2, 1}, {3, amount}], {key, 0, 0})
  rescue
    ArgumentError -> :ok
  end

  defp gauge(minute, type, scope, key, fields, attrs) do
    values = for f <- fields, v = Map.get(attrs, f), is_number(v), do: {Atom.to_string(f), v * 1.0}
    if values != [] and Process.whereis(__MODULE__), do: GenServer.cast(__MODULE__, {:gauge, minute, type, scope, key, values})
  end

  @doc """
  Write the ended minutes now (`:ended`), or everything including the current
  minute (`:all`, at shutdown and in tests). Returns the number of rows.
  """
  @spec flush(:ended | :all) :: non_neg_integer()
  def flush(which \\ :ended) do
    if Process.whereis(__MODULE__), do: GenServer.call(__MODULE__, {:flush, which}, 30_000), else: 0
  end

  @doc """
  The rows a set of ETS entries become (pure; tests): one per key, counter
  entries `{key, count, sum}`, gauge entries `{key, count, sum, min, max}`.
  """
  @spec rows([tuple()]) :: [map()]
  def rows(entries) do
    entries
    |> Enum.map(fn
      {{minute, type, scope, key, field}, count, sum} ->
        {{minute, type, scope, key, field}, {count, sum * 1.0, nil, nil}}

      {{minute, type, scope, key, field}, count, sum, min, max} ->
        {{minute, type, scope, key, field}, {count, sum, min, max}}
    end)
    |> Enum.reduce(%{}, fn {k, v}, acc -> Map.update(acc, k, v, &merge(&1, v)) end)
    |> Enum.map(fn {{minute, type, scope, key, field}, {count, sum, min, max}} ->
      %{
        minute: DateTime.from_unix!(minute),
        type: type,
        scope: Atom.to_string(scope),
        scope_key: key,
        field: field,
        count: count,
        sum: sum,
        min: min,
        max: max
      }
    end)
  end

  defp merge({c1, s1, min1, max1}, {c2, s2, min2, max2}),
    do: {c1 + c2, s1 + s2, opt(&min/2, min1, min2), opt(&max/2, max1, max2)}

  defp opt(_f, nil, b), do: b
  defp opt(_f, a, nil), do: a
  defp opt(f, a, b), do: f.(a, b)

  # -- server -------------------------------------------------------------------------

  @impl true
  def init(opts) do
    Process.flag(:trap_exit, true)
    Logger.metadata(service: :events)

    if :ets.whereis(@table) == :undefined,
      do: :ets.new(@table, [:set, :public, :named_table, write_concurrency: true])

    interval = Keyword.get(opts, :flush_ms) || Application.get_env(:bezgelor_events, :rollup_flush_ms, @default_flush_ms)
    Process.send_after(self(), :flush, interval)
    {:ok, %{interval: interval}}
  end

  @impl true
  def handle_cast({:gauge, minute, type, scope, key, values}, state) do
    for {field, v} <- values do
      k = {minute, type, scope, key, field}

      case :ets.lookup(@table, k) do
        [{^k, c, s, mn, mx}] -> :ets.insert(@table, {k, c + 1, s + v, min(mn, v), max(mx, v)})
        _ -> :ets.insert(@table, {k, 1, v, v, v})
      end
    end

    {:noreply, state}
  end

  @impl true
  def handle_call({:flush, which}, _from, state), do: {:reply, do_flush(which), state}

  @impl true
  def handle_info(:flush, state) do
    Process.send_after(self(), :flush, state.interval)
    do_flush(:ended)
    {:noreply, state}
  end

  def handle_info(_msg, state), do: {:noreply, state}

  @impl true
  def terminate(_reason, _state) do
    do_flush(:all)
    :ok
  end

  defp do_flush(which) do
    now = System.os_time(:second)
    current = now - rem(now, 60)

    keys =
      for entry <- :ets.tab2list(@table),
          {minute, _, _, _, _} = key = elem(entry, 0),
          which == :all or minute < current,
          do: key

    entries = Enum.flat_map(keys, &:ets.take(@table, &1))

    case rows(entries) do
      [] ->
        0

      rows ->
        sink = Buffer.sink()

        case safe(fn -> sink.write_rollups(rows) end) do
          :ok ->
            Buffer.count_rollups(length(rows))

          {:error, reason} ->
            Logger.warning("[Events] sink #{inspect(sink)}.write_rollups lost #{length(rows)} rows: #{inspect(reason, limit: 5)}")
        end

        length(rows)
    end
  end

  defp safe(fun) do
    case fun.() do
      :ok -> :ok
      {:error, r} -> {:error, r}
      other -> {:error, {:unexpected, other}}
    end
  rescue
    e -> {:error, Exception.message(e)}
  catch
    :exit, r -> {:error, {:exit, r}}
  end
end
