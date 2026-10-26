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

  test "the id is cached: a later environment change does not change it" do
    System.put_env("BEZGELOR_BUILD", "build-test-2")
    Build.reset()
    assert Build.id() == "build-test-2"

    System.put_env("BEZGELOR_BUILD", "build-test-3")
    assert Build.id() == "build-test-2"
  end
end
