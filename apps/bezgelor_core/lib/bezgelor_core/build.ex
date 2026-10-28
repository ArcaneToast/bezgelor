defmodule BezgelorCore.Build do
  @moduledoc """
  The build this server runs from, so a tester or a release check can see that a page matches the
  deployed build. `id/0` is served in the health report (`build`) and shown on the test cases page.

  The id is, in order:

  1. the `BEZGELOR_BUILD` environment variable, when set and not empty;
  2. in a release, the short commit (10 characters) recorded in its `release_info.json`
     (`$RELEASE_ROOT/releases/$RELEASE_VSN/`, written at build time, `BezgelorWorld.ReleaseInfo`).
     The file must be readable by the service's user. When it is not, or names no commit, the
     reason is logged with the path and the id falls through to the next step;
  3. the short git commit (10 characters) of the checkout the server runs from, from
     `git rev-parse --short=10 HEAD` in the application's directory (or the working directory
     when the application directory is not known);
  4. `"unknown"`.

  The id is found once and kept in `:persistent_term`. Nothing here raises or blocks startup: git
  gets a short time limit, and any failure gives `"unknown"`. A hot deploy, which loads the code
  of another commit without a restart, sets it with `put/1` (`BezgelorWorld.HotDeploy`); a release
  that records no commit sets `"unknown"`, never the previous build.
  """

  require Logger

  @key {__MODULE__, :id}
  @git_timeout 2_000

  @doc "The build id (see the moduledoc). Found on the first call, then cached."
  @spec id() :: String.t()
  def id do
    case :persistent_term.get(@key, nil) do
      nil ->
        value = find()
        :persistent_term.put(@key, value)
        value

      value ->
        value
    end
  end

  @doc """
  Set the build id: the running code is now that of another build (a hot deploy,
  `BezgelorWorld.HotDeploy`). An empty id is refused.
  """
  @spec put(String.t()) :: :ok
  def put(id) when is_binary(id) and id != "" do
    :persistent_term.put(@key, id)
    :ok
  end

  @doc false
  @spec reset() :: :ok
  def reset do
    _ = :persistent_term.erase(@key)
    :ok
  end

  defp find do
    env_build() || release_build() || git_build() || "unknown"
  rescue
    _ -> "unknown"
  catch
    _, _ -> "unknown"
  end

  defp env_build do
    case System.get_env("BEZGELOR_BUILD") do
      nil -> nil
      value -> blank_nil(String.trim(value))
    end
  end

  # release_info.json of the release the VM was started from (deploy/release-info.sh). Read once
  # (the id is cached); a later hot load records its own build with put/1.
  defp release_build do
    with root when root not in [nil, ""] <- System.get_env("RELEASE_ROOT"),
         vsn when vsn not in [nil, ""] <- System.get_env("RELEASE_VSN") do
      path = Path.join([root, "releases", vsn, "release_info.json"])

      case release_commit(path) do
        {:ok, commit} ->
          hex_commit(commit)

        {:error, reason} ->
          Logger.warning("[Build] no build id from #{path}: #{reason}; trying git")
          nil
      end
    else
      _ -> nil
    end
  end

  @doc false
  # The commit recorded in the release_info.json at `path`, or why there is none (for the log).
  @spec release_commit(Path.t()) :: {:ok, String.t()} | {:error, String.t()}
  def release_commit(path) do
    case File.read(path) do
      {:error, reason} ->
        {:error, "cannot read it (#{:file.format_error(reason)})"}

      {:ok, text} ->
        case Jason.decode(text) do
          {:ok, %{"commit" => commit}} when is_binary(commit) -> {:ok, commit}
          {:ok, _} -> {:error, "it names no commit"}
          {:error, _} -> {:error, "it is not valid JSON"}
        end
    end
  end

  defp git_build do
    dir = source_dir()

    task =
      Task.async(fn ->
        try do
          System.cmd("git", ["rev-parse", "--short=10", "HEAD"], cd: dir, stderr_to_stdout: true)
        rescue
          _ -> {"", 1}
        end
      end)

    case Task.yield(task, @git_timeout) || Task.shutdown(task, :brutal_kill) do
      {:ok, {out, 0}} -> hex_commit(String.trim(out))
      _ -> nil
    end
  end

  defp source_dir do
    Application.app_dir(:bezgelor_core)
  rescue
    _ -> File.cwd!()
  end

  defp hex_commit(value) do
    if String.match?(value, ~r/\A[0-9a-f]{10,40}\z/), do: String.slice(value, 0, 10), else: nil
  end

  defp blank_nil(""), do: nil
  defp blank_nil(value), do: value
end
