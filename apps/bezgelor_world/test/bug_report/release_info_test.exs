defmodule BezgelorWorld.ReleaseInfoTest do
  @moduledoc """
  A release knows the commits it contains (`release_info.json`, written at build time), so the
  retest queue's "is the fix deployed" check works with no git checkout on the server; in
  development, with no such file, git is still asked.
  """
  use ExUnit.Case, async: false
  @moduletag :no_client_data

  alias BezgelorWorld.BugReport.{Deploy, Retest}
  alias BezgelorWorld.ReleaseInfo

  @fixtures Path.expand("../fixtures/release", __DIR__)
  @boot ~U[2026-10-22 12:00:00.000000Z]
  @before ~U[2026-10-22 09:00:00.000000Z]
  @after_boot ~U[2026-10-22 15:00:00.000000Z]

  defp fixture(name), do: Path.join(@fixtures, name)

  defp info!(name) do
    {:ok, info} = ReleaseInfo.load(fixture(name))
    info
  end

  setup do
    previous = Application.get_env(:bezgelor_world, :release_info_path)
    ReleaseInfo.reset()

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_world, :release_info_path, previous),
        else: Application.delete_env(:bezgelor_world, :release_info_path)

      ReleaseInfo.reset()
    end)
  end

  defp use_file(name) do
    Application.put_env(:bezgelor_world, :release_info_path, fixture(name))
    ReleaseInfo.reset()
  end

  defp report(extra) do
    Map.merge(
      %{
        status: "fixed",
        fixed_at: @before,
        fix_commit: nil,
        player_verdict: nil,
        verdict_at: nil
      },
      extra
    )
  end

  describe "reading the file" do
    test "parses the fields of a release built from a tag" do
      info = info!("release_info.json")
      assert info.tag == "v1.0.1"
      assert info.previous_tag == "v1.0.0"
      assert info.commits_since_previous_tag == 3
      assert info.truncated == false
      assert length(info.commits) == 4
      assert ReleaseInfo.describe(info) =~ "v1.0.1 (a1b2c3d4e5)"
    end

    test "a file written outside a git checkout, or a broken one, is no information" do
      assert ReleaseInfo.load(fixture("release_info_no_git.json")) == :error
      assert ReleaseInfo.load(fixture("missing.json")) == :error
      assert ReleaseInfo.parse("not json") == :error
      assert ReleaseInfo.parse(~s({"commit": "xyz", "commits": []})) == :error
      assert ReleaseInfo.parse(~s({"commit": "abcdef1", "commits": ["nope"]})) == :error
    end

    test "is found through the setting, and absent without one" do
      assert ReleaseInfo.get() == nil
      assert ReleaseInfo.commit() == nil
      assert ReleaseInfo.short_commit() == nil
      assert ReleaseInfo.includes?("a1b2c3d") == :unavailable

      use_file("release_info.json")
      assert ReleaseInfo.commit() == "a1b2c3d4e5f60718293a4b5c6d7e8f9012345678"
      assert ReleaseInfo.short_commit() == "a1b2c3d4e5"
    end
  end

  test "is found where the release's start script says: releases/<version>/release_info.json" do
    root = Path.join(System.tmp_dir!(), "release_info_#{System.unique_integer([:positive])}")
    File.mkdir_p!(Path.join(root, "releases/0.1.0"))
    File.cp!(fixture("release_info.json"), Path.join(root, "releases/0.1.0/release_info.json"))

    saved = {System.get_env("RELEASE_ROOT"), System.get_env("RELEASE_VSN")}

    on_exit(fn ->
      {r, v} = saved
      if r, do: System.put_env("RELEASE_ROOT", r), else: System.delete_env("RELEASE_ROOT")
      if v, do: System.put_env("RELEASE_VSN", v), else: System.delete_env("RELEASE_VSN")
      File.rm_rf!(root)
    end)

    System.put_env("RELEASE_ROOT", root)
    System.put_env("RELEASE_VSN", "0.1.0")
    ReleaseInfo.reset()
    assert ReleaseInfo.short_commit() == "a1b2c3d4e5"
    assert ReleaseInfo.includes?("0f9e8d7") == true
  end

  describe "does the release contain a commit" do
    test "full and abbreviated hashes of listed commits" do
      info = info!("release_info.json")
      assert ReleaseInfo.includes?("a1b2c3d4e5f60718293a4b5c6d7e8f9012345678", info)
      assert ReleaseInfo.includes?("0f9e8d7", info)
      assert ReleaseInfo.includes?("7777777888", info)
    end

    test "a commit not listed in a complete list is not in the release" do
      info = info!("release_info.json")
      assert ReleaseInfo.includes?("deadbeef", info) == false
      # A prefix that is too short to mean anything is not a commit.
      assert ReleaseInfo.includes?("a1b2c", info) == :unknown
      assert ReleaseInfo.includes?("not a commit", info) == :unknown
    end

    test "a commit not listed in a cut-short list is unknown, not no" do
      info = info!("release_info_truncated.json")
      assert ReleaseInfo.includes?("0f9e8d7", info) == true
      assert ReleaseInfo.includes?("deadbeef", info) == :unknown
    end
  end

  describe "the retest queue from the release alone" do
    @opts [deploy: [boot_at: @boot]]

    test "a fix in the release is ready to check, whatever the restart says" do
      use_file("release_info.json")
      r = report(%{fixed_at: @after_boot, fix_commit: "0f9e8d7"})
      assert Deploy.includes?("0f9e8d7") == true
      assert Retest.state(r, @opts) == :check
    end

    test "a fix the release lacks waits for the next update, even if closed before the start" do
      use_file("release_info.json")
      r = report(%{fixed_at: @before, fix_commit: "deadbeef"})
      assert Deploy.includes?("deadbeef") == false
      assert Retest.state(r, @opts) == :awaiting_deploy
    end

    test "a commit older than a cut-short list falls back to closed-then-restarted" do
      use_file("release_info_truncated.json")
      old = report(%{fixed_at: @before, fix_commit: "deadbeef"})
      assert Retest.state(old, @opts) == :check
      new = report(%{fixed_at: @after_boot, fix_commit: "deadbeef"})
      assert Retest.state(new, @opts) == :awaiting_deploy
    end

    test "a report with no commit still uses closed-then-restarted" do
      use_file("release_info.json")
      assert Retest.state(report(%{fixed_at: @before}), @opts) == :check
      assert Retest.state(report(%{fixed_at: @after_boot}), @opts) == :awaiting_deploy
    end

    test "the server's commit comes from the release" do
      use_file("release_info.json")
      :persistent_term.erase({BezgelorWorld.BugReport.Context, :commit})
      on_exit(fn -> :persistent_term.erase({BezgelorWorld.BugReport.Context, :commit}) end)
      assert BezgelorWorld.BugReport.Context.server_commit() == "a1b2c3d4e5"
    end
  end

  test "without a release file, a made-up commit is still unknown to git (development)" do
    assert ReleaseInfo.get() == nil
    assert Deploy.includes?("not a commit") == :unknown
  end
end
