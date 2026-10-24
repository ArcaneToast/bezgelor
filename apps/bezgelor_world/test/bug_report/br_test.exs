defmodule BezgelorWorld.BugReport.BrTest do
  @moduledoc """
  `BezgelorWorld.BugReport.Br.create/2` hands the bead's description to `br` through a file: in a
  directory of its own (mode 0700, a random name) under the temporary directory, removed afterwards.
  A stand-in `br` records what it was given.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorWorld.BugReport.Br

  setup do
    dir = Path.join(System.tmp_dir!(), "br-test-#{System.unique_integer([:positive])}")
    File.mkdir_p!(dir)
    on_exit(fn -> File.rm_rf(dir) end)

    log = Path.join(dir, "seen.txt")
    br = Path.join(dir, "br")

    File.write!(br, """
    #!/bin/sh
    while [ $# -gt 0 ]; do
      if [ "$1" = "--description-file" ]; then f="$2"; fi
      shift
    done
    d=$(dirname "$f")
    { stat -c '%a' "$d"; echo "$f"; cat "$f"; } > "#{log}"
    echo bz-test1
    """)

    File.chmod!(br, 0o755)
    {:ok, opts: [workspace: dir, br_path: br], log: log}
  end

  defp bead(description),
    do: %{title: "t", description: description, labels: ["player-report"], external_ref: "test:1"}

  test "the description goes through a private directory that is gone afterwards", ctx do
    assert {:ok, "bz-test1"} = Br.create(bead("line one\nline two"), ctx.opts)

    [mode, file | text] = ctx.log |> File.read!() |> String.split("\n", trim: true)
    assert mode == "700"
    assert text == ["line one", "line two"]

    dir = Path.dirname(file)
    assert Path.dirname(dir) == System.tmp_dir!()
    assert "bezgelor-bead-" <> random = Path.basename(dir)
    assert random =~ ~r/^[0-9a-f]{32}$/
    refute File.exists?(dir)

    # Another bead, another directory.
    assert {:ok, _} = Br.create(bead("again"), ctx.opts)
    [_, other | _] = ctx.log |> File.read!() |> String.split("\n", trim: true)
    assert Path.dirname(other) != dir
    refute File.exists?(Path.dirname(other))
  end

  test "the directory is removed when br fails too", ctx do
    File.write!(Path.join(ctx.opts[:workspace], "br"), """
    #!/bin/sh
    while [ $# -gt 0 ]; do
      if [ "$1" = "--description-file" ]; then f="$2"; fi
      shift
    done
    echo "$f" > "#{ctx.log}"
    exit 3
    """)

    assert {:error, {:br_failed, 3, _}} = Br.create(bead("x"), ctx.opts)
    file = ctx.log |> File.read!() |> String.trim()
    refute File.exists?(Path.dirname(file))
  end
end
