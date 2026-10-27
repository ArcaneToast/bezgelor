defmodule BezgelorCore.BuildTest do
  # Changes the environment and the cached id: not async.
  use ExUnit.Case, async: false

  alias BezgelorCore.Build

  setup do
    previous = System.get_env("BEZGELOR_BUILD")

    on_exit(fn ->
      if previous,
        do: System.put_env("BEZGELOR_BUILD", previous),
        else: System.delete_env("BEZGELOR_BUILD")

      Build.reset()
    end)

    :ok
  end

  test "BEZGELOR_BUILD overrides the git commit" do
    System.put_env("BEZGELOR_BUILD", "build-test-1")
    Build.reset()
    assert Build.id() == "build-test-1"
  end

  test "an empty BEZGELOR_BUILD is ignored, and the id is always a non-empty string" do
    System.put_env("BEZGELOR_BUILD", "")
    Build.reset()
    id = Build.id()

    assert is_binary(id) and id != ""
    assert id == "unknown" or String.match?(id, ~r/\A[0-9a-f]{10}\z/)
  end

  test "put/1 replaces the id (a hot deploy) and refuses an empty one" do
    System.put_env("BEZGELOR_BUILD", "build-test-4")
    Build.reset()
    assert Build.id() == "build-test-4"

    assert Build.put("0123456789") == :ok
    assert Build.id() == "0123456789"
    assert_raise FunctionClauseError, fn -> Build.put("") end
  end

  @tag :tmp_dir
  test "in a release the commit of its release_info.json is the id", %{tmp_dir: dir} do
    saved = for name <- ~w(RELEASE_ROOT RELEASE_VSN), do: {name, System.get_env(name)}

    on_exit(fn ->
      for {name, value} <- saved,
          do: if(value, do: System.put_env(name, value), else: System.delete_env(name))
    end)

    File.mkdir_p!(Path.join([dir, "releases", "0.1.0"]))

    File.write!(
      Path.join([dir, "releases", "0.1.0", "release_info.json"]),
      ~s({"commit": "4549587737c72840885ccdfaea8102f1b1082682", "commits": []})
    )

    System.delete_env("BEZGELOR_BUILD")
    System.put_env("RELEASE_ROOT", dir)
    System.put_env("RELEASE_VSN", "0.1.0")
    Build.reset()
    assert Build.id() == "4549587737"
  end

  test "the id is cached: a later environment change does not change it" do
    System.put_env("BEZGELOR_BUILD", "build-test-2")
    Build.reset()
    assert Build.id() == "build-test-2"

    System.put_env("BEZGELOR_BUILD", "build-test-3")
    assert Build.id() == "build-test-2"
  end
end
