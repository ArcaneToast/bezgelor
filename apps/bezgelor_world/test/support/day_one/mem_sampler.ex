defmodule BezgelorWorld.DayOne.MemSampler do
  @moduledoc """
  Memory breakdown for a day-one run, one JSON line per sample (opt-in: the
  run starts it only when `DAY_ONE_MEMLOG` names a file).

  Each line has:

    * `t` - seconds since the sampler started
    * `host_used_mb`, `host_avail_mb` - from `/proc/meminfo` (the figure the
      sb suite's `peak-used-mb` takes its peak from)
    * `rss_mb` - summed VmRSS of the processes by command name: `beam.smp`
      (this VM), `postgres` (the sandbox database server, shared by the run)
    * `beam_mb` - `:erlang.memory/0` by kind (`total`, `processes`, `system`,
      `atom`, `binary`, `ets`, `code`)
    * `procs` - number of Erlang processes
    * `by_module` - the eight largest groups of processes by the module of
      their initial call (zone instances, player connections, ...): `{count, mb}`
    * `ets` - the eight largest ETS tables by memory (static game data is in
      these: `BezgelorData` stores, the knowledge caches)
    * `db` - when `BezgelorWorld.DayOne.DbStats` is attached: queries so far, their total time
      and the time they waited for the (shared) sandbox connection, in milliseconds
  """

  @interval_ms 10_000

  @doc "Start sampling into `path` (truncated). Returns the sampler pid; kill it when the run ends."
  def start(path, interval_ms \\ @interval_ms) do
    File.mkdir_p!(Path.dirname(path))
    File.write!(path, "")
    t0 = System.monotonic_time(:millisecond)
    spawn(fn -> loop(path, t0, interval_ms) end)
  end

  defp loop(path, t0, interval_ms) do
    line = sample((System.monotonic_time(:millisecond) - t0) / 1000)
    File.write!(path, [line, "\n"], [:append])
    Process.sleep(interval_ms)
    loop(path, t0, interval_ms)
  end

  @doc "One sample as an iodata-free JSON string."
  def sample(t) do
    meminfo = read_meminfo()
    mem = :erlang.memory()
    procs = Process.list()
    {groups, total_procs} = group_processes(procs)

    Jason.encode!(%{
      t: Float.round(t, 1),
      host_used_mb: meminfo.used_mb,
      host_avail_mb: meminfo.avail_mb,
      rss_mb: %{beam: rss_by_name("beam.smp"), postgres: rss_by_name("postgres")},
      beam_mb: Map.new(mem, fn {k, v} -> {k, mb(v)} end),
      procs: total_procs,
      by_module: groups,
      ets: ets_top(),
      db: BezgelorWorld.DayOne.DbStats.snapshot()
    })
  end

  defp mb(bytes), do: Float.round(bytes / 1_048_576, 1)

  defp read_meminfo do
    kb =
      case File.read("/proc/meminfo") do
        {:ok, text} ->
          for line <- String.split(text, "\n"), into: %{} do
            case String.split(line, ~r/:\s+/, parts: 2) do
              [k, v] -> {k, v |> String.split() |> hd() |> String.to_integer()}
              _ -> {"", 0}
            end
          end

        _ ->
          %{}
      end

    total = Map.get(kb, "MemTotal", 0)
    avail = Map.get(kb, "MemAvailable", 0)
    %{used_mb: Float.round((total - avail) / 1024, 1), avail_mb: Float.round(avail / 1024, 1)}
  end

  # Summed VmRSS (MB) of the processes whose command name is `name`.
  defp rss_by_name(name) do
    case File.ls("/proc") do
      {:ok, entries} ->
        kb =
          for e <- entries, Regex.match?(~r/^\d+$/, e), reduce: 0 do
            acc ->
              with {:ok, comm} <- File.read("/proc/#{e}/comm"),
                   true <- String.trim(comm) == name,
                   {:ok, status} <- File.read("/proc/#{e}/status"),
                   [_, v] <- Regex.run(~r/VmRSS:\s+(\d+)/, status) do
                acc + String.to_integer(v)
              else
                _ -> acc
              end
          end

        Float.round(kb / 1024, 1)

      _ ->
        0.0
    end
  end

  defp group_processes(pids) do
    groups =
      Enum.reduce(pids, %{}, fn pid, acc ->
        case Process.info(pid, [:memory, :dictionary]) do
          [{:memory, words}, {:dictionary, dict}] ->
            key = dict_module(pid, dict)
            {n, bytes} = Map.get(acc, key, {0, 0})
            Map.put(acc, key, {n + 1, bytes + words * :erlang.system_info(:wordsize)})

          _ ->
            acc
        end
      end)

    top =
      groups
      |> Enum.sort_by(fn {_, {_, bytes}} -> -bytes end)
      |> Enum.take(8)
      |> Map.new(fn {k, {n, bytes}} -> {inspect(k), %{count: n, mb: mb(bytes)}} end)

    {top, length(pids)}
  end

  # The initial call of a process started by proc_lib (every GenServer, Task and the
  # supervisors), else the module of its current function.
  defp dict_module(pid, dict) do
    case :proc_lib.translate_initial_call(pid) do
      {mod, _, _} -> mod
      _ -> if(dict_has_callers?(dict), do: :task, else: :other)
    end
  rescue
    _ -> :other
  end

  defp dict_has_callers?(dict), do: Keyword.has_key?(dict, :"$callers")

  defp ets_top do
    wordsize = :erlang.system_info(:wordsize)

    :ets.all()
    |> Enum.map(fn t -> {t, :ets.info(t, :memory), :ets.info(t, :name)} end)
    |> Enum.filter(fn {_, mem, _} -> is_integer(mem) end)
    |> Enum.sort_by(fn {_, mem, _} -> -mem end)
    |> Enum.take(8)
    |> Map.new(fn {_, mem, name} -> {inspect(name), mb(mem * wordsize)} end)
  end
end
