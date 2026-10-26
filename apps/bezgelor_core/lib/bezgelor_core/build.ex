defmodule BezgelorCore.Build do
  @moduledoc """
  The build this server runs from, so a tester or a release check can see that a page matches the
  deployed build. `id/0` is served in the health report (`build`) and shown on the test cases page.

  The id is, in order:

  1. the `BEZGELOR_BUILD` environment variable, when set and not empty;
  2. the short git commit (10 characters) of the checkout the server runs from, from
     `git rev-parse --short=10 HEAD` in the application's directory (or the working directory
     when the application directory is not known);
  3. `"unknown"`.

  The id is found once and kept in `:persistent_term`. Nothing here raises or blocks startup: git
  gets a short time limit, and any failure gives `"unknown"`.
  """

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

  @doc false
  @spec reset() :: :ok
  def reset do
    _ = :persistent_term.erase(@key)
    :ok
  end

  defp find do
    env_build() || git_build() || "unknown"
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
