defmodule BezgelorWorld.BugReport.Br do
  @moduledoc """
  A thin wrapper around the `br` command (beads_rust) for the bug report sync job
  (docs/design/bug-reports.md). Only the sync job and the triage task use it; the game itself
  never does.

  Every call runs `br` with `--json` in the *workspace* directory (the directory that holds
  `.beads/`), with a 30 s limit, and returns `{:ok, term}` or `{:error, reason}` (`:br_not_found`,
  `{:br_failed, exit_status, output}`, `:timeout`, `{:bad_json, output}`).

  Settings, `config :bezgelor_world, :bug_reports`:

  * `:br_path` - the executable (default `"br"` from `PATH`);
  * `:workspace` - the directory with `.beads/` (default: the nearest directory with `.beads/`
    above the current directory).

  Each function also takes `opts` with the same keys, which win over the configuration (tests
  use a temporary workspace).
  """

  @timeout_ms 30_000

  @type opts :: keyword()

  @doc "The workspace directory (holds `.beads/`), or nil."
  @spec workspace(opts()) :: String.t() | nil
  def workspace(opts \\ []) do
    Keyword.get(opts, :workspace) || config(:workspace) || find_up(File.cwd!())
  end

  defp config(key), do: :bezgelor_world |> Application.get_env(:bug_reports, []) |> Keyword.get(key)

  defp find_up(dir) do
    cond do
      File.dir?(Path.join(dir, ".beads")) -> dir
      Path.dirname(dir) == dir -> nil
      true -> find_up(Path.dirname(dir))
    end
  end

  @doc "Whether `br` can be run and a workspace exists."
  @spec available?(opts()) :: boolean()
  def available?(opts \\ []) do
    workspace(opts) != nil and match?({:ok, _}, run(["version"], opts, json: false))
  end

  @doc "Every bead labelled `player-report` (open and closed), as br's JSON maps."
  @spec list_reports(opts()) :: {:ok, [map()]} | {:error, term()}
  def list_reports(opts \\ []) do
    with {:ok, %{"issues" => issues}} <- run(["list", "--all", "--limit", "0", "--label", "player-report"], opts) do
      {:ok, issues}
    else
      {:ok, other} -> {:error, {:unexpected, other}}
      error -> error
    end
  end

  @doc "Every bead with `label` (open and closed), as br's JSON maps (without comments)."
  @spec list_label(String.t(), opts()) :: {:ok, [map()]} | {:error, term()}
  def list_label(label, opts \\ []) do
    case run(["list", "--all", "--limit", "0", "--label", label], opts) do
      {:ok, %{"issues" => issues}} -> {:ok, issues}
      {:ok, other} -> {:error, {:unexpected, other}}
      error -> error
    end
  end

  @doc "Add a comment to a bead."
  @spec comment(String.t(), String.t(), opts()) :: :ok | {:error, term()}
  def comment(id, text, opts \\ []) do
    with {:ok, _} <- run(["comments", "add", id, text], opts), do: :ok
  end

  @doc "Reopen a closed bead; br keeps `reason` as a comment (`Reopened: <reason>`)."
  @spec reopen(String.t(), String.t(), opts()) :: :ok | {:error, term()}
  def reopen(id, reason, opts \\ []) do
    with {:ok, _} <- run(["reopen", id, "--reason", reason], opts), do: :ok
  end

  @doc "Take a label off a bead."
  @spec remove_label(String.t(), String.t(), opts()) :: :ok | {:error, term()}
  def remove_label(id, label, opts \\ []) do
    with {:ok, _} <- run(["update", id, "--remove-label", label], opts), do: :ok
  end

  @doc "A bead with its comments."
  @spec show(String.t(), opts()) :: {:ok, map()} | {:error, term()}
  def show(id, opts \\ []) do
    case run(["show", id], opts) do
      {:ok, [bead | _]} -> {:ok, bead}
      {:ok, %{} = bead} -> {:ok, bead}
      {:ok, other} -> {:error, {:unexpected, other}}
      error -> error
    end
  end

  @doc """
  Create a bead: `%{title, description, labels, priority, external_ref, type}`. Returns its id.
  The description goes through a temporary file (`--description-file`), so quoting is not an issue.
  """
  @spec create(map(), opts()) :: {:ok, String.t()} | {:error, term()}
  def create(bead, opts \\ []) do
    file = Path.join(System.tmp_dir!(), "bezgelor-bead-#{System.unique_integer([:positive])}.txt")
    File.write!(file, bead.description)

    args =
      [
        "create",
        bead.title,
        "--type",
        Map.get(bead, :type, "bug"),
        "--priority",
        to_string(Map.get(bead, :priority, 2)),
        "--labels",
        Enum.join(bead.labels, ","),
        "--external-ref",
        bead.external_ref,
        "--description-file",
        file,
        "--silent"
      ]

    try do
      with {:ok, out} <- run(args, opts, json: false), do: {:ok, String.trim(out)}
    after
      File.rm(file)
    end
  end

  @doc "Run `br` with `args` (JSON output unless `json: false`)."
  @spec run([String.t()], opts(), keyword()) :: {:ok, term()} | {:error, term()}
  def run(args, opts \\ [], run_opts \\ []) do
    json? = Keyword.get(run_opts, :json, true)
    dir = workspace(opts)
    exe = Keyword.get(opts, :br_path) || config(:br_path) || "br"
    args = if json?, do: args ++ ["--json"], else: args

    cond do
      dir == nil ->
        {:error, :no_workspace}

      true ->
        task =
          Task.async(fn ->
            try do
              System.cmd(exe, args, cd: dir, env: [{"RUST_LOG", "error"}, {"NO_COLOR", "1"}], stderr_to_stdout: false)
            rescue
              ErlangError -> :enoent
            end
          end)

        case Task.yield(task, @timeout_ms) || Task.shutdown(task, :brutal_kill) do
          {:ok, :enoent} -> {:error, :br_not_found}
          {:ok, {out, 0}} -> if json?, do: decode(out), else: {:ok, out}
          {:ok, {out, status}} -> {:error, {:br_failed, status, String.slice(out, 0, 500)}}
          nil -> {:error, :timeout}
          {:exit, reason} -> {:error, {:exit, reason}}
        end
    end
  end

  defp decode(out) do
    case Jason.decode(out) do
      {:ok, term} -> {:ok, term}
      {:error, _} -> {:error, {:bad_json, String.slice(out, 0, 200)}}
    end
  end
end
