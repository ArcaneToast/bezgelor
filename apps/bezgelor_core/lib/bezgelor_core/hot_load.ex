defmodule BezgelorCore.HotLoad do
  @moduledoc """
  Loads new versions of compiled modules into the running VM without a restart
  (docs/deploy/hot-deploy.md). It changes no game behaviour by itself: it is called by the
  deploy tools, through `BezgelorWorld.HotDeploy`, after `tools/deploy/hot_check.py` has
  classified a change as safe to load.

  ## How a module is replaced

  The VM keeps at most two versions of a module: *current* and *old*. Loading a new version
  makes the current one old; a module that already has an old version cannot be loaded again
  until that old version is purged, and purging it kills every process still running it.
  `apply/2` therefore:

  1. reads each `.beam` and compares its code checksum with the loaded module's
     (`module_info(:md5)`); a module whose code did not change is left alone;
  2. prepares all of them (`:code.prepare_loading/1`), so a bad file stops the load before
     anything is touched;
  3. removes the old versions with `:code.soft_purge/1`, which refuses (rather than kills)
     while a process still runs old code, and retries for `:purge_wait_ms`; when a process
     still holds old code after that, the load stops and names the processes, unless
     `force: true` (then `:code.purge/1` kills them: a player's connection would drop);
  4. loads every module at once (`:code.finish_loading/1`): a caller sees all the old
     versions or all the new ones;
  5. clears the lazy `:persistent_term` caches of the loaded modules (see below).

  After the load, the version that was current becomes old. A process running it (a call in
  progress, a process blocked in a `receive` inside the module) finishes on the old code and
  moves to the new one at its next fully-qualified call (`Module.fun()`, which includes every
  GenServer callback, because the `gen_server` loop calls `Module.handle_*` by name). Local
  calls stay in the version they started in, and a `fn` made by the old code keeps pointing
  at it; such a process blocks the *next* load's purge until it moves on, which step 3 waits
  for and reports.

  ## Caches

  Many modules compute a table on first use and keep it in `:persistent_term` under a key
  `{Module, ...}`. When such a module is replaced the cache was made by the old code, so it
  is erased and the new code computes it again on its next call. Only modules that read
  their keys with a default (`:persistent_term.get/2`, read from the module's imports) are
  cleared this way; a module that reads with `get/1` filled its cache at start and would
  fail without it, so its cache is kept (`tools/deploy/hot_check.py` classifies a change to
  such a module as needing a restart).

  The process state of GenServers is not migrated (`code_change/3` is not called): a change
  of a process's state shape needs a restart, which is what the classifier checks for.
  """

  require Logger

  @type source :: module() | {module(), Path.t()}
  @type report :: %{
          loaded: [module()],
          added: [module()],
          unchanged: [module()],
          caches_reset: [module()],
          blocked: [{module(), [pid()]}],
          errors: [{module(), term()}],
          lingering: [{module(), non_neg_integer()}]
        }

  @default_purge_wait_ms 5_000
  @purge_retry_ms 100

  @doc """
  Load new versions of `sources`: module names (their `.beam` is found on the code path, as a
  development build writes it) or `{module, path}` pairs (a `.beam` file elsewhere, as in a
  newer release). Returns `{:ok, report}` when every changed module was loaded, else
  `{:error, report}` and nothing was loaded.

  Options: `:purge_wait_ms` (default #{@default_purge_wait_ms}), `:force` (default false),
  `:reset_caches` (default true).
  """
  @spec apply([source()], keyword()) :: {:ok, report()} | {:error, report()}
  def apply(sources, opts \\ []) do
    report = empty_report()

    case read_all(sources) do
      {:error, errors} ->
        {:error, %{report | errors: errors}}

      {:ok, entries} ->
        {changed, unchanged} = Enum.split_with(entries, &changed?/1)
        report = %{report | unchanged: Enum.map(unchanged, & &1.module)}
        load(changed, report, opts)
    end
  end

  @doc """
  Modules whose `.beam` on disk differs from the loaded code (`:code.modified_modules/0`): in
  development, what `mix compile` rebuilt under a running server.
  """
  @spec modified_on_disk() :: [module()]
  def modified_on_disk, do: Enum.sort(:code.modified_modules())

  @doc """
  The `.beam` files in `dirs` whose module is not loaded or whose code differs from the loaded
  one, as `{module, path}` pairs for `apply/2`: the modules a newer build changes.
  """
  @spec changed_in([Path.t()]) :: [{module(), Path.t()}]
  def changed_in(dirs) do
    for dir <- dirs,
        path <- Path.wildcard(Path.join(dir, "*.beam")),
        {:ok, {module, md5}} <- [:beam_lib.md5(String.to_charlist(path))],
        loaded_md5(module) != md5 do
      {module, path}
    end
    |> Enum.sort()
  end

  @doc "A short text summary of a report, for the deploy tools' output."
  @spec format(report()) :: String.t()
  def format(report) do
    [
      line("loaded", report.loaded),
      line("new", report.added),
      line("unchanged", report.unchanged, count_only: true),
      line("caches cleared", report.caches_reset),
      if(report.blocked != [],
        do:
          "still running old code (not loaded): " <>
            Enum.map_join(report.blocked, "; ", fn {m, pids} ->
              "#{inspect(m)} #{inspect(pids)}"
            end)
      ),
      if(report.errors != [],
        do:
          "errors: " <>
            Enum.map_join(report.errors, "; ", fn {m, r} -> "#{inspect(m)} #{inspect(r)}" end)
      ),
      if(report.lingering != [],
        do:
          "processes finishing on the previous version: " <>
            Enum.map_join(report.lingering, ", ", fn {m, n} -> "#{inspect(m)} (#{n})" end)
      )
    ]
    |> Enum.reject(&is_nil/1)
    |> Enum.join("\n")
  end

  # -- loading -------------------------------------------------------------------------

  defp load([], report, _opts), do: {:ok, report}

  defp load(entries, report, opts) do
    modules = Enum.map(entries, & &1.module)
    tuples = Enum.map(entries, &{&1.module, String.to_charlist(&1.path), &1.binary})

    with {:ok, prepared} <- prepare(tuples),
         :ok <- purge_old(modules, opts),
         :ok <- finish(prepared) do
      added = for e <- entries, not e.loaded?, do: e.module
      caches = if Keyword.get(opts, :reset_caches, true), do: reset_caches(entries), else: []
      Logger.info("[HotLoad] loaded #{length(modules)} module(s): #{inspect(modules)}")

      {:ok,
       %{
         report
         | loaded: modules,
           added: added,
           caches_reset: caches,
           lingering: lingering(modules)
       }}
    else
      {:blocked, blocked} -> {:error, %{report | blocked: blocked}}
      {:error, errors} -> {:error, %{report | errors: errors}}
    end
  end

  defp prepare(tuples) do
    case :code.prepare_loading(tuples) do
      {:ok, prepared} -> {:ok, prepared}
      {:error, errors} -> {:error, errors}
    end
  end

  defp finish(prepared) do
    case :code.finish_loading(prepared) do
      :ok -> :ok
      {:error, errors} -> {:error, errors}
    end
  end

  # Remove the old version of every module (soft: never kill), retrying while processes leave
  # old code. A module with no old version purges at once.
  defp purge_old(modules, opts) do
    deadline = now_ms() + Keyword.get(opts, :purge_wait_ms, @default_purge_wait_ms)
    purge_until(modules, deadline, Keyword.get(opts, :force, false))
  end

  defp purge_until(modules, deadline, force) do
    case Enum.reject(modules, &:code.soft_purge/1) do
      [] ->
        :ok

      left ->
        cond do
          now_ms() < deadline ->
            Process.sleep(@purge_retry_ms)
            purge_until(left, deadline, force)

          force ->
            Logger.warning("[HotLoad] killing processes on old code of #{inspect(left)}")
            Enum.each(left, &:code.purge/1)
            :ok

          true ->
            {:blocked, Enum.map(left, &{&1, old_code_holders(&1)})}
        end
    end
  end

  defp old_code_holders(module) do
    for pid <- Process.list(), check_process_code(pid, module), do: pid
  end

  defp check_process_code(pid, module) do
    :erlang.check_process_code(pid, module)
  rescue
    _ -> false
  end

  # After the load the previous version is old: processes still in it, per module.
  defp lingering(modules) do
    for module <- modules,
        :erlang.check_old_code(module),
        n = length(old_code_holders(module)),
        n > 0,
        do: {module, n}
  end

  # -- caches --------------------------------------------------------------------------

  # Erase `{module, ...}` (and `module`) persistent_term keys of the loaded modules that read
  # their keys with a default and so fill them again on demand.
  defp reset_caches(entries) do
    lazy = for e <- entries, lazy_cache?(e.binary), into: MapSet.new(), do: e.module

    if MapSet.size(lazy) == 0 do
      []
    else
      cleared =
        for {key, _value} <- :persistent_term.get(),
            owner = key_owner(key),
            MapSet.member?(lazy, owner) do
          :persistent_term.erase(key)
          owner
        end

      cleared |> Enum.uniq() |> Enum.sort()
    end
  end

  defp key_owner(key) when is_atom(key), do: key

  defp key_owner(key) when is_tuple(key) and tuple_size(key) > 0 and is_atom(elem(key, 0)),
    do: elem(key, 0)

  defp key_owner(_key), do: nil

  defp lazy_cache?(binary) do
    case :beam_lib.chunks(binary, [:imports]) do
      {:ok, {_module, [imports: imports]}} ->
        {:persistent_term, :put, 2} in imports and {:persistent_term, :get, 1} not in imports

      _ ->
        false
    end
  end

  # -- reading -------------------------------------------------------------------------

  defp read_all(sources) do
    {entries, errors} =
      sources
      |> Enum.uniq()
      |> Enum.map(&read/1)
      |> Enum.split_with(&match?({:ok, _}, &1))

    case errors do
      [] -> {:ok, Enum.map(entries, fn {:ok, e} -> e end)}
      _ -> {:error, Enum.map(errors, fn {:error, e} -> e end)}
    end
  end

  defp read(module) when is_atom(module) do
    case :code.where_is_file(~c"#{module}.beam") do
      :non_existing -> {:error, {module, :no_beam_on_code_path}}
      path -> read({module, List.to_string(path)})
    end
  end

  defp read({module, path}) do
    with {:ok, binary} <- File.read(path),
         {:ok, {^module, md5}} <- :beam_lib.md5(binary) do
      {:ok,
       %{
         module: module,
         path: path,
         binary: binary,
         md5: md5,
         loaded?: :code.is_loaded(module) != false
       }}
    else
      {:ok, {other, _}} -> {:error, {module, {:beam_holds, other}}}
      {:error, reason} -> {:error, {module, {path, reason}}}
      {:error, :beam_lib, reason} -> {:error, {module, {path, reason}}}
    end
  end

  defp changed?(%{module: module, md5: md5}), do: loaded_md5(module) != md5

  defp loaded_md5(module) do
    if :code.is_loaded(module), do: module.module_info(:md5), else: nil
  end

  defp empty_report do
    %{
      loaded: [],
      added: [],
      unchanged: [],
      caches_reset: [],
      blocked: [],
      errors: [],
      lingering: []
    }
  end

  defp line(label, modules, opts \\ [])
  defp line(_label, [], _opts), do: nil
  defp line(label, modules, count_only: true), do: "#{label}: #{length(modules)} module(s)"
  defp line(label, modules, _opts), do: "#{label}: " <> Enum.map_join(modules, ", ", &inspect/1)

  defp now_ms, do: System.monotonic_time(:millisecond)
end
