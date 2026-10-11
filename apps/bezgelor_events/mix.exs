defmodule BezgelorEvents.MixProject do
  use Mix.Project

  # The game event stream (master plan foundation F12): `Bezgelor.Events.emit/2`,
  # the taxonomy, the per-node buffer, per-minute rollups, the debug tier, the
  # sink behaviour with its Postgres sink, partitions and retention.
  #
  # Its own app because every server (auth, realm, protocol, world, portal)
  # emits, and the buffer must start after `BezgelorDb.Repo` and before any of
  # them: an app between bezgelor_db and the servers gives exactly that order
  # and a failure domain of its own. Design: docs/plans/2026-10-11-event-stream.md.
  def project do
    [
      app: :bezgelor_events,
      version: "0.1.0",
      build_path: "../../_build",
      config_path: "../../config/config.exs",
      deps_path: "../../deps",
      lockfile: "../../mix.lock",
      elixir: "~> 1.16",
      elixirc_paths: elixirc_paths(Mix.env()),
      test_ignore_filters: [~r{^test/support/}],
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases()
    ]
  end

  def application do
    [
      extra_applications: [:logger, :crypto],
      mod: {Bezgelor.Events.Application, []}
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp deps do
    [
      {:telemetry, "~> 1.0"},
      {:jason, "~> 1.4"},
      {:ecto_sql, "~> 3.11"},
      {:postgrex, "~> 0.18"},
      {:bezgelor_core, in_umbrella: true},
      {:bezgelor_db, in_umbrella: true}
    ]
  end

  defp aliases do
    [
      test: ["ecto.create -r BezgelorDb.Repo --quiet", "ecto.migrate -r BezgelorDb.Repo --quiet", "test"]
    ]
  end
end
