defmodule Bezgelor.MixProject do
  use Mix.Project

  def project do
    [
      apps_path: "apps",
      version: "0.1.0",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      listeners: [Phoenix.CodeReloader],
      releases: releases()
    ]
  end

  # One release runs the whole server: the portal (website), the auth, realm and world servers
  # and the health API, which pull in the rest of the umbrella. bezgelor_dev (packet capture for
  # development) is left out. Build it with `MIX_ENV=prod mix release` after
  # `mix assets.deploy` in apps/bezgelor_portal; deploy/deploy.sh does both
  # (docs/deploy/README.md). The portal renders docs/community and docs/players at compile
  # time, so build from a checkout that has them.
  defp releases do
    [
      bezgelor: [
        applications: [
          bezgelor_core: :permanent,
          bezgelor_crypto: :permanent,
          bezgelor_data: :permanent,
          bezgelor_db: :permanent,
          bezgelor_events: :permanent,
          bezgelor_protocol: :permanent,
          bezgelor_auth: :permanent,
          bezgelor_realm: :permanent,
          bezgelor_world: :permanent,
          bezgelor_api: :permanent,
          bezgelor_portal: :permanent
        ],
        include_executables_for: [:unix],
        steps: [:assemble, :tar]
      ]
    ]
  end

  # Dependencies listed here are available only for this
  # project and cannot be accessed from applications inside
  # the apps folder.
  #
  # Run "mix help deps" for examples and options.
  defp deps do
    []
  end
end
