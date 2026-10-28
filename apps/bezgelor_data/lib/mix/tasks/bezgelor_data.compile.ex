defmodule Mix.Tasks.BezgelorData.Compile do
  @shortdoc "Compiles the game data tables into priv/compiled for a release"
  @moduledoc """
  Writes the compiled game data (`BezgelorData.Compiler`) into this app's `priv/compiled`, from the
  committed data in `priv/data`. `mix release` then ships it, and the server reads it without writing.

      cd apps/bezgelor_data && MIX_ENV=prod mix bezgelor_data.compile

  `deploy/build-release.sh` runs this before `mix release`. It always rebuilds; the server's start
  (`BezgelorData.Compiler.ensure!/2`) compiles only when the data is absent or stale.
  """
  use Mix.Task

  @impl true
  def run(_args) do
    Mix.Task.run("compile")

    dir = Path.join(Mix.Project.app_path(), "priv/compiled")

    case BezgelorData.Compiler.build!(dir, &BezgelorData.Compiler.designed_source/1) do
      [] ->
        Mix.shell().info("No game data in priv/data: nothing compiled into #{dir}")

      files ->
        Mix.shell().info(
          "Compiled #{length(files)} game data file(s) into #{dir}: #{Enum.join(files, ", ")}"
        )
    end
  end
end
