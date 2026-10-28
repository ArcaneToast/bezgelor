defmodule Mix.Tasks.Compile.CommunityDocs do
  @moduledoc false
  # The `community_docs` compiler (mix.exs): after the Elixir compiler, renders the changed files of
  # docs/community into priv/community_docs/ (BezgelorPortalWeb.CommunityDocs.Build). The site reads
  # them from there at runtime, so editing one page renders one file and rebuilds no module.
  use Mix.Task.Compiler

  alias BezgelorPortalWeb.CommunityDocs.Build

  @impl true
  def run(_args) do
    case Build.build() do
      %{rendered: 0, removed: 0} ->
        {:noop, []}

      %{rendered: n, removed: r} ->
        Mix.shell().info("Rendered #{n} community docs file(s), removed #{r}")
        {:ok, []}
    end
  end

  @impl true
  def clean, do: File.rm_rf!(Build.default_out())
end
