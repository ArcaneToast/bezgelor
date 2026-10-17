defmodule BezgelorData.DataDir do
  @moduledoc """
  Where the data files live.

  Two sets of files are read at runtime:

    * **extracted** - tables pulled out of a WildStar client by the extractors
      (`tools/extract/README.md`). They are not part of this repository; each
      player runs the extractors on their own client. The directory is
      `config :bezgelor_data, :extracted_dir`, else `BEZGELOR_DATA_DIR`, else
      `$XDG_DATA_HOME/bezgelor/data` (`~/.local/share/bezgelor/data` when unset).
    * **designed** - the files committed to this repository for this server:
      hand-written design, derived rules, captures and archived third-party
      pages. The directory is the app's `priv/data`.

  `resolve/1` reads a file from the extracted directory when it is there, and
  from `priv/data` otherwise. The two sets of file names do not overlap
  (`DataDirTest` checks that against the data map), so the overlay is
  unambiguous. Set `BEZGELOR_NO_CLIENT_DATA=1` to treat the extracted data as
  absent (the test helpers use it).
  """

  require Logger

  @doc "The directory holding the extracted client tables (see the module doc)."
  @spec extracted() :: String.t()
  def extracted do
    Application.get_env(:bezgelor_data, :extracted_dir) ||
      System.get_env("BEZGELOR_DATA_DIR") ||
      Path.join([user_data_home(), "bezgelor", "data"])
  end

  @doc "The directory holding the data committed to this repository."
  @spec designed() :: String.t()
  def designed do
    Application.app_dir(:bezgelor_data, "priv/data")
  end

  @doc """
  The path of `name` under the extracted directory when the file exists there,
  else its path under the designed directory. The result may not exist: readers
  keep their existing missing-file behaviour.
  """
  @spec resolve(String.t()) :: String.t()
  def resolve(name) do
    extracted_path = Path.join(extracted(), name)

    if File.exists?(extracted_path) do
      extracted_path
    else
      Path.join(designed(), name)
    end
  end

  # The fixed core of the extracted tables: Creature2 (creatures.json), Quest2
  # (quests.json) and Spell4 effects (Spell4Effects.json). If these resolve, the
  # client extraction ran; if they do not, no extracted table is expected to be
  # there. A larger set would only report a partial extraction as missing.
  @core_extracted ~w(creatures.json quests.json Spell4Effects.json)

  @doc """
  Whether the extracted client data is present (the fixed core above resolves).

  `BEZGELOR_NO_CLIENT_DATA=1` forces this to `false`, so a checkout that still
  has the data can run as a public one does.
  """
  @spec available?() :: boolean()
  def available? do
    not no_client_data_env?() and Enum.all?(@core_extracted, &File.exists?(resolve(&1)))
  end

  @doc "The fixed core files `available?/0` checks (documented choice)."
  @spec core_extracted() :: [String.t()]
  def core_extracted, do: @core_extracted

  @doc """
  The directory of the generated ETF cache. It lives beside the extracted data
  when that is used, and in the app's `priv/compiled` otherwise.
  """
  @spec cache_dir() :: String.t()
  def cache_dir do
    if File.exists?(Path.join(extracted(), "creatures.json")) do
      Path.join(extracted(), ".cache")
    else
      Application.app_dir(:bezgelor_data, "priv/compiled")
    end
  end

  @doc "Whether the archived third-party pages (`priv/data/ground_truth`) are present."
  @spec ground_truth?() :: boolean()
  def ground_truth? do
    File.dir?(Path.join(designed(), "ground_truth"))
  end

  @doc "Logs one clear error when the extracted data is missing (called at start)."
  @spec report_missing() :: :ok
  def report_missing do
    dir = extracted()

    Logger.error(
      "[DataDir] no extracted client data in #{dir}: the server starts with empty " <>
        "creatures, quests, spells and items. Extract your own client with the " <>
        "commands in tools/extract/README.md, writing to that directory (or set " <>
        "BEZGELOR_DATA_DIR)."
    )
  end

  @doc """
  Tags for an app's `test_helper.exs`: `{exclude, include}` (both `[]` when the
  extracted data is present). Without it, only the `:no_client_data` tests run,
  with a notice; `REQUIRE_CLIENT_DATA=1` raises instead.

  Tests tagged `:ground_truth` are excluded when the archived third-party pages
  (`priv/data/ground_truth`) are absent, with their own notice: the public
  repository ships neither them nor the extracted client tables.
  """
  @spec test_tags() :: {[atom()], [atom()]}
  def test_tags do
    {exclude, include} = client_data_tags()

    ground_truth_exclude =
      if ground_truth?() do
        []
      else
        IO.puts(
          :stderr,
          "\n*** No archived third-party pages in #{Path.join(designed(), "ground_truth")}: " <>
            "the :ground_truth tests are skipped. ***\n"
        )

        [:ground_truth]
      end

    {exclude ++ ground_truth_exclude, include}
  end

  defp client_data_tags do
    if available?() do
      {[], []}
    else
      if System.get_env("REQUIRE_CLIENT_DATA") in ["1", "true"] do
        raise "REQUIRE_CLIENT_DATA is set but no extracted client data is in #{extracted()} " <>
                "(extract one with the commands in tools/extract/README.md)"
      end

      IO.puts(
        :stderr,
        "\n*** No extracted client data in #{extracted()}: only the :no_client_data " <>
          "tests run, everything else is skipped. Extract your own client with the " <>
          "commands in tools/extract/README.md. ***\n"
      )

      # Every test carries the implicit :test tag, so excluding it excludes everything
      # and the include brings back the modules that say they need no client data.
      {[:test], [:no_client_data]}
    end
  end

  defp no_client_data_env? do
    System.get_env("BEZGELOR_NO_CLIENT_DATA") in ["1", "true", "yes"]
  end

  defp user_data_home do
    System.get_env("XDG_DATA_HOME") || Path.join(System.user_home!(), ".local/share")
  end
end
