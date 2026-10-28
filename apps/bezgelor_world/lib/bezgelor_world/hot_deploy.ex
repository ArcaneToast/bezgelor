defmodule BezgelorWorld.HotDeploy do
  # Production release builds record their id through release_info.json (readable by the service user).
  @moduledoc """
  The server end of a hot deploy (docs/deploy/hot-deploy.md): load the modules a newer build
  changed into the running node, without a restart, then record the new build so `/health`,
  the test cases page and the retest queue name the code that now runs. Nothing here changes
  game behaviour; it is called by the deploy tools over Erlang distribution, after
  `tools/deploy/hot_check.py` classified the change as safe to load.

  Two entries, one per way the server runs:

  * `dev/2`, for a server started with `mix phx.server` (the testing server): `mix compile`
    has rebuilt the changed modules in place, and the modules whose `.beam` on disk differs from
    the loaded code are loaded (`BezgelorCore.HotLoad.modified_on_disk/0`);
  * `release/2`, for a release (production): a newer release is installed next to the running
    one, and the modules of its `bezgelor_*` applications whose code differs are loaded from
    it. The code path of those applications then points at the newer release, so its `priv`
    files are the ones read from then on. `release/2` with the older release's root undoes it.

  `rpc_dev/2` and `rpc_release/2` are the same for `--rpc-eval` (the release's `bin/bezgelor
  rpc`): they print a summary and raise when nothing was loaded because of a failure, so the
  calling command exits with an error.
  """

  alias BezgelorCore.HotLoad
  alias BezgelorWorld.BugReport
  alias BezgelorWorld.ReleaseInfo

  require Logger

  @doc """
  Load the modules `mix compile` changed on disk and record `commit` (short or full hash) as
  the running build. Options are those of `BezgelorCore.HotLoad.apply/2`, and `:modules` (default:
  what `mix compile` rebuilt, `BezgelorCore.HotLoad.modified_on_disk/0`).

  Nothing to load is a success: a change that rebuilt no module (or none whose code differs) still
  moves the recorded build, so the deploy tool's health check finds the new commit. A module that
  already has an old version from an earlier hot load is loaded again once that old version is
  purged (`BezgelorCore.HotLoad`); only a process still running the old code refuses, and the
  report names it.
  """
  @spec dev(String.t(), keyword()) :: {:ok, HotLoad.report()} | {:error, HotLoad.report()}
  def dev(commit, opts \\ []) when is_binary(commit) do
    {modules, opts} = Keyword.pop_lazy(opts, :modules, &HotLoad.modified_on_disk/0)

    with {:ok, report} <- HotLoad.apply(modules, opts) do
      drop_pending_reloads()
      record(short(commit), nil)
      {:ok, report}
    end
  end

  @doc """
  Load the changed modules of the `bezgelor_*` applications of the release at `root` (a
  release directory: `lib/`, `releases/`) and point their code paths at it. Records the
  commit of its `release_info.json` as the running build. Options are those of
  `BezgelorCore.HotLoad.apply/2`.
  """
  @spec release(Path.t(), keyword()) :: {:ok, HotLoad.report()} | {:error, HotLoad.report()}
  def release(root, opts \\ []) when is_binary(root) do
    apps = release_apps(root)
    sources = HotLoad.changed_in(Enum.map(apps, fn {_app, ebin} -> ebin end))

    with {:ok, report} <- HotLoad.apply(sources, opts),
         :ok <- switch_paths(apps) do
      record_release(release_info(root))
      {:ok, report}
    else
      {:error, %{} = report} ->
        {:error, report}

      {:error, {:paths, errors}} ->
        {:error, %{empty_report() | errors: errors}}
    end
  end

  @doc "`dev/2` for `--rpc-eval`: prints the summary, raises on failure."
  @spec rpc_dev(String.t(), keyword()) :: :ok
  def rpc_dev(commit, opts \\ []), do: rpc(dev(commit, opts))

  @doc "`release/2` for `bin/bezgelor rpc`: prints the summary, raises on failure."
  @spec rpc_release(Path.t(), keyword()) :: :ok
  def rpc_release(root, opts \\ []), do: rpc(release(root, opts))

  @doc false
  def rpc({:ok, report}) do
    IO.puts(HotLoad.format(report))
    IO.puts("build: #{BezgelorCore.Build.id()}")
    :ok
  end

  def rpc({:error, report}) do
    IO.puts(HotLoad.format(report))
    raise "hot load failed (see above)"
  end

  # The build is now `commit`: the health report and the test cases page (BezgelorCore.Build),
  # the release's record (ReleaseInfo) and the retest queue (BugReport.Deploy).
  defp record(commit, info) do
    known? = is_binary(commit) and commit != ""
    if known?, do: BezgelorCore.Build.put(commit)
    if info, do: ReleaseInfo.put(info)
    if known?, do: BugReport.Deploy.code_replaced(commit)
    Logger.info("[HotDeploy] running #{commit || "an unknown commit"}")
  end

  # A release's build is the commit of its release_info.json. When the file is missing or
  # unreadable the build becomes "unknown" (never the previous build's id), so the deploy tool's
  # health check against the new commit fails and the safety net takes over.
  defp record_release(info) do
    commit = info && String.slice(info.commit, 0, 10)
    BezgelorCore.Build.put(commit || "unknown")
    ReleaseInfo.put(info)
    if commit, do: BugReport.Deploy.code_replaced(commit)
    Logger.info("[HotDeploy] running #{commit || "a release with no commit recorded"}")
  end

  # Under `mix phx.server` Phoenix's code reloader is told of every outside `mix compile` and
  # would purge (killing processes on old code) and drop the same modules again on the next
  # portal request. They are loaded now, so its list is emptied.
  defp drop_pending_reloads do
    case Process.whereis(Phoenix.CodeReloader.MixListener) do
      nil ->
        :ok

      pid ->
        :sys.replace_state(pid, fn
          %{to_purge: _} = state -> %{state | to_purge: %{}}
          state -> state
        end)

        :ok
    end
  catch
    _, _ -> :ok
  end

  # {app, ebin} of each bezgelor_* application in the release at `root`.
  defp release_apps(root) do
    for dir <- Path.wildcard(Path.join([root, "lib", "bezgelor_*"])),
        ebin = Path.join(dir, "ebin"),
        File.dir?(ebin),
        [name | _] = String.split(Path.basename(dir), "-"),
        app = known_app(name),
        app != nil do
      {app, ebin}
    end
  end

  # Only applications this node already has: a new application needs a restart.
  defp known_app(name) do
    app = String.to_existing_atom(name)
    if is_list(:code.lib_dir(app)), do: app
  rescue
    ArgumentError -> nil
  end

  defp switch_paths(apps) do
    errors =
      for {app, ebin} <- apps,
          result = :code.replace_path(app, String.to_charlist(ebin)),
          result != true,
          do: {app, result}

    if errors == [], do: :ok, else: {:error, {:paths, errors}}
  end

  defp release_info(root) do
    case Path.wildcard(Path.join([root, "releases", "*", "release_info.json"])) do
      [path | _] ->
        case ReleaseInfo.load(path) do
          {:ok, info} ->
            info

          :error ->
            Logger.warning("[HotDeploy] #{path} is unreadable or names no commit")
            nil
        end

      [] ->
        Logger.warning("[HotDeploy] no release_info.json under #{root}/releases")
        nil
    end
  end

  defp short(commit), do: String.slice(commit, 0, 10)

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
end
