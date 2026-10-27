defmodule BezgelorWorld.ReleaseInfo do
  @moduledoc """
  What the running release was built from, read from `release_info.json` in the release
  (written at build time by `deploy/release-info.sh`, copied into the release by the `mix release`
  step in the root `mix.exs`; docs/deploy/README.md).

  A release has no git checkout, so "does this server contain commit X?" (the retest queue,
  `BezgelorWorld.BugReport.Deploy`) is answered from the commit list recorded here. In
  development there is no such file and the callers ask git instead.

  The file holds `version`, `tag`, `commit` (full hash), `build_time`, `previous_tag`,
  `commits_since_previous_tag`, `truncated` and `commits` (full hashes, newest first: the commit
  and its ancestors within a window). When `truncated` is true, a commit that is not listed may
  still be older than the window, so the answer for it is `:unknown`.

  The file is looked for, in order, at the `:release_info_path` setting of `:bezgelor_world`
  (tests), the `BEZGELOR_RELEASE_INFO` environment variable, and
  `$RELEASE_ROOT/releases/$RELEASE_VSN/release_info.json` (both set by the release's start
  script). It is read once and kept.
  """

  @key {__MODULE__, :info}
  @file_name "release_info.json"

  @type t :: %{
          version: String.t() | nil,
          tag: String.t() | nil,
          commit: String.t(),
          build_time: String.t() | nil,
          previous_tag: String.t() | nil,
          commits_since_previous_tag: non_neg_integer() | nil,
          truncated: boolean(),
          commits: [String.t()]
        }

  @doc "The release's recorded information, or nil when there is none (development, an old release)."
  @spec get() :: t() | nil
  def get do
    case :persistent_term.get(@key, :unset) do
      :unset ->
        info = load_default()
        :persistent_term.put(@key, info)
        info

      info ->
        info
    end
  end

  @doc """
  Replace the recorded information: the running code is now that of another release, loaded
  without a restart (`BezgelorWorld.HotDeploy`).
  """
  @spec put(t() | nil) :: :ok
  def put(info) when is_map(info) or is_nil(info) do
    :persistent_term.put(@key, info)
    :ok
  end

  @doc "Forget the cached file (tests)."
  @spec reset() :: :ok
  def reset do
    :persistent_term.erase(@key)
    :ok
  end

  @doc "The full commit the release was built from, or nil."
  @spec commit() :: String.t() | nil
  def commit, do: with(%{commit: c} <- get(), do: c)

  @doc "The release's commit in short form (ten characters), or nil."
  @spec short_commit() :: String.t() | nil
  def short_commit, do: with(c when is_binary(c) <- commit(), do: String.slice(c, 0, 10))

  @doc """
  Does the release contain `commit` (a full or abbreviated hash of at least seven characters)?
  `true`, `false`, `:unknown` (the commit is not listed and the list was cut short, or `commit`
  is not a hash) or `:unavailable` when the release carries no information; the caller then
  asks git.
  """
  @spec includes?(String.t(), t() | nil) :: boolean() | :unknown | :unavailable
  def includes?(commit, info \\ nil) do
    case info || get() do
      nil -> :unavailable
      info -> contains(info, commit)
    end
  end

  defp contains(%{commits: commits, truncated: truncated}, commit) do
    cond do
      not (is_binary(commit) and Regex.match?(~r/^[0-9a-f]{7,40}$/, commit)) -> :unknown
      Enum.any?(commits, &String.starts_with?(&1, commit)) -> true
      truncated -> :unknown
      true -> false
    end
  end

  @doc """
  Parse the text of a `release_info.json`. `{:ok, info}`, or `:error` for text that is not valid
  or names no commit (a file written outside a git checkout).
  """
  @spec parse(String.t()) :: {:ok, t()} | :error
  def parse(text) do
    with {:ok, %{"commit" => commit, "commits" => commits} = raw} <- Jason.decode(text),
         true <- hash?(commit),
         true <- is_list(commits) and Enum.all?(commits, &hash?/1) do
      {:ok,
       %{
         version: string_or_nil(raw["version"]),
         tag: string_or_nil(raw["tag"]),
         commit: commit,
         build_time: string_or_nil(raw["build_time"]),
         previous_tag: string_or_nil(raw["previous_tag"]),
         commits_since_previous_tag: non_neg_integer_or_nil(raw["commits_since_previous_tag"]),
         truncated: raw["truncated"] == true,
         commits: commits
       }}
    else
      _ -> :error
    end
  end

  @doc "Read and parse the file at `path`."
  @spec load(Path.t()) :: {:ok, t()} | :error
  def load(path) do
    case File.read(path) do
      {:ok, text} -> parse(text)
      {:error, _} -> :error
    end
  end

  @doc "A one-line description for logs and the health report."
  @spec describe(t() | nil) :: String.t()
  def describe(nil), do: "no release information"

  def describe(info) do
    label = info.tag || info.version || "untagged"

    "#{label} (#{String.slice(info.commit, 0, 10)}), built #{info.build_time || "at an unknown time"}"
  end

  defp load_default do
    case path() do
      nil ->
        nil

      path ->
        case load(path) do
          {:ok, info} -> info
          :error -> nil
        end
    end
  end

  defp path do
    cond do
      path = Application.get_env(:bezgelor_world, :release_info_path) -> path
      (path = System.get_env("BEZGELOR_RELEASE_INFO")) not in [nil, ""] -> path
      (root = System.get_env("RELEASE_ROOT")) not in [nil, ""] -> in_release(root)
      true -> nil
    end
  end

  # releases/<RELEASE_VSN>/release_info.json (the release's start script sets both variables).
  defp in_release(root) do
    case System.get_env("RELEASE_VSN") do
      vsn when vsn not in [nil, ""] -> Path.join([root, "releases", vsn, @file_name])
      _ -> Path.join(root, @file_name)
    end
  end

  defp hash?(value), do: is_binary(value) and Regex.match?(~r/^[0-9a-f]{7,40}$/, value)
  defp string_or_nil(value) when is_binary(value) and value != "", do: value
  defp string_or_nil(_), do: nil
  defp non_neg_integer_or_nil(n) when is_integer(n) and n >= 0, do: n
  defp non_neg_integer_or_nil(_), do: nil
end
