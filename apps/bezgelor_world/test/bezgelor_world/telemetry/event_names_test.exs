defmodule BezgelorWorld.Telemetry.EventNamesTest do
  @moduledoc """
  The telemetry naming convention (docs/observability.md): every event a
  feature emits is `[:bezgelor, :<feature>, <event> | ...]`, all atoms, the
  feature in the singular, and counts are `%{count: n}`. This scans the source
  of every app for literal `:telemetry.execute/3` and `:telemetry.span/3`
  calls, so a new feature that strays fails here rather than showing up
  as a metric nobody charts.
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  @apps_glob Path.expand("../*/lib/**/*.ex", File.cwd!())

  defp literal_events do
    for file <- Path.wildcard(@apps_glob),
        source = File.read!(file),
        [_, call, events] <-
          Regex.scan(~r/:telemetry\.(execute|span)\(\s*(\[[^\]]*\])/s, source),
        do: {Path.relative_to(file, Path.expand("..", File.cwd!())), call, events}
  end

  test "there are literal events to check" do
    assert length(literal_events()) > 40
  end

  test "every literal event is [:bezgelor, :feature, ...] of plain atoms" do
    bad =
      for {file, _call, events} <- literal_events(),
          # The event (and any later element) may be a variable: Mail.telemetry/3 and friends.
          # The database app's own events use its prefix, as Ecto's do ([:bezgelor_db, :repo,
          # :query]): [:bezgelor_db, :write_behind, ...].
          not Regex.match?(~r/^\[:bezgelor(_db)?, :[a-z_]+(, (:[a-z_]+|[a-z_]+))+\]$/, events),
          do: {file, events}

    assert bad == [], "events outside the [:bezgelor, :feature, :event] convention: #{inspect(bad)}"
  end

  test "feature names are singular (no :pets, :mails, :quests, ...)" do
    plural =
      for {file, _call, events} <- literal_events(),
          [_, feature] <- [Regex.run(~r/^\[:bezgelor, :([a-z_]+)/, events)],
          String.ends_with?(feature, "s") and feature not in ~w(progress process status),
          do: {file, feature}

    assert plural == [], "plural feature names: #{inspect(plural)}"
  end
end
