defmodule BezgelorWorld.BugReport.Deploy do
  @moduledoc """
  Whether a fix is in the server that is running (docs/design/bug-reports.md, "The retest
  queue"): a report counts as fixed for the player only once its bead is closed as fixed *and*
  the running server includes the fix. Nothing is stored for this; it is decided when asked.

  The rule, in order:

  1. **The fixing commit.** When the bead's close reason names a commit (`Fixed: ... 4f2a9c1`,
     mirrored into `bug_reports.fix_commit` by the sync job) and the server knows what it runs
     from, that decides, yes or no:
     * a release carries the commits it contains (`BezgelorWorld.ReleaseInfo`, written at build
       time), so the server needs no git checkout;
     * in development, git decides: `git merge-base --is-ancestor <fix> <running>`, with the
       commit the server runs from read at start (`BezgelorWorld.BugReport.Context.server_commit/0`).
  2. **Closed, then restarted.** Otherwise (no commit named, no release information and no git, a
     commit older than the release's recorded window or one git does not know): the fix counts
     as deployed when the server started after the bead was closed (`fixed_at`).

  Answers of git are cached per commit for the life of the node.

  `opts` (tests): `:boot_at` (a `DateTime`), `:includes` (a function from a commit to
  `true | false | :unknown`).
  """

  alias BezgelorWorld.BugReport.Context

  require Logger

  @boot_key {__MODULE__, :boot_at}

  @doc "Read the running commit and the start time now (called when the bug report processes start)."
  @spec warm() :: :ok
  def warm do
    _ = boot_at()
    _ = Context.server_commit()

    Logger.info(
      "[BugReport] running #{BezgelorWorld.ReleaseInfo.describe(BezgelorWorld.ReleaseInfo.get())}"
    )

    :ok
  end

  @doc """
  The running code was replaced without a restart (a hot deploy of `commit`, short form,
  `BezgelorWorld.HotDeploy`): from now on the server runs `commit`, and `boot_at/0` is now,
  because rule 2 asks whether the code was loaded after the bead was closed, which a hot
  deploy answers as a restart does. The cached answers of git are forgotten.
  """
  @spec code_replaced(String.t() | nil) :: :ok
  def code_replaced(commit) do
    Context.put_server_commit(commit)
    :persistent_term.put(@boot_key, DateTime.utc_now())

    for {{__MODULE__, :includes, _} = key, _} <- :persistent_term.get(),
        do: :persistent_term.erase(key)

    :ok
  end

  @doc "When the running code was loaded: the VM's start, or the last hot deploy (`code_replaced/1`)."
  @spec boot_at() :: DateTime.t()
  def boot_at do
    case :persistent_term.get(@boot_key, nil) do
      nil ->
        up_ms =
          System.convert_time_unit(
            System.monotonic_time() - :erlang.system_info(:start_time),
            :native,
            :millisecond
          )

        at = DateTime.add(DateTime.utc_now(), -up_ms, :millisecond)
        :persistent_term.put(@boot_key, at)
        at

      at ->
        at
    end
  end

  @doc """
  Is the fix of `report` (`fixed_at`, `fix_commit`) in the running server? False when the report
  has no `fixed_at`.
  """
  @spec deployed?(map(), keyword()) :: boolean()
  def deployed?(report, opts \\ [])
  def deployed?(%{fixed_at: nil}, _opts), do: false

  def deployed?(%{fixed_at: %DateTime{} = fixed_at} = report, opts) do
    includes = Keyword.get(opts, :includes, &includes?/1)

    case Map.get(report, :fix_commit) do
      commit when is_binary(commit) and commit != "" ->
        case includes.(commit) do
          answer when is_boolean(answer) -> answer
          :unknown -> restarted_since?(fixed_at, opts)
        end

      _ ->
        restarted_since?(fixed_at, opts)
    end
  end

  defp restarted_since?(fixed_at, opts) do
    boot = Keyword.get_lazy(opts, :boot_at, &boot_at/0)
    DateTime.compare(boot, fixed_at) == :gt
  end

  @doc """
  Does the running commit contain `commit`? `true`, `false`, or `:unknown` (no running commit
  known, no git, or git does not know the commit).
  """
  @spec includes?(String.t()) :: boolean() | :unknown
  def includes?(commit) do
    case BezgelorWorld.ReleaseInfo.includes?(commit) do
      :unavailable -> includes_by_git?(commit)
      answer -> answer
    end
  end

  defp includes_by_git?(commit) do
    with running when is_binary(running) <- Context.server_commit(),
         true <- Regex.match?(~r/^[0-9a-f]{7,40}$/, commit) do
      key = {__MODULE__, :includes, commit}

      case :persistent_term.get(key, nil) do
        nil ->
          answer = ask_git(commit, running)
          :persistent_term.put(key, answer)
          answer

        answer ->
          answer
      end
    else
      _ -> :unknown
    end
  end

  defp ask_git(commit, running) do
    case System.cmd("git", ["merge-base", "--is-ancestor", commit, running],
           stderr_to_stdout: true
         ) do
      {_, 0} ->
        true

      {_, 1} ->
        false

      {out, status} ->
        Logger.debug(
          "[BugReport] git could not compare #{commit} with #{running} (#{status}): #{String.trim(out)}"
        )

        :unknown
    end
  rescue
    _ -> :unknown
  end
end
