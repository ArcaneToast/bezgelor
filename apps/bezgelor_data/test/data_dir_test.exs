defmodule BezgelorData.DataDirTest do
  @moduledoc """
  The directory resolution of `BezgelorData.DataDir` and the tags the app test
  helpers derive from it. No client data needed: the extracted directory is a
  scratch one.
  """
  use ExUnit.Case, async: false

  alias BezgelorData.DataDir

  @tmp Path.join(System.tmp_dir!(), "bezgelor_data_dir_test_#{System.unique_integer([:positive])}")

  setup do
    previous = Application.get_env(:bezgelor_data, :extracted_dir)
    Application.put_env(:bezgelor_data, :extracted_dir, @tmp)
    File.mkdir_p!(@tmp)

    on_exit(fn ->
      if previous do
        Application.put_env(:bezgelor_data, :extracted_dir, previous)
      else
        Application.delete_env(:bezgelor_data, :extracted_dir)
      end

      File.rm_rf!(@tmp)
    end)

    :ok
  end

  test "extracted/0 is the app env, then BEZGELOR_DATA_DIR, then the user data home" do
    assert DataDir.extracted() == @tmp

    Application.delete_env(:bezgelor_data, :extracted_dir)
    System.put_env("BEZGELOR_DATA_DIR", "/tmp/some-client-data")

    on_exit(fn -> System.delete_env("BEZGELOR_DATA_DIR") end)
    assert DataDir.extracted() == "/tmp/some-client-data"

    System.delete_env("BEZGELOR_DATA_DIR")

    expected =
      case System.get_env("XDG_DATA_HOME") do
        nil -> Path.join([System.user_home!(), ".local", "share", "bezgelor", "data"])
        home -> Path.join(home, "bezgelor/data")
      end

    assert DataDir.extracted() == expected
    refute DataDir.extracted() =~ System.user_home!() <> "/Work"
  end

  test "designed/0 is the app's priv/data" do
    assert DataDir.designed() == Application.app_dir(:bezgelor_data, "priv/data")
    assert File.dir?(DataDir.designed())
  end

  test "resolve/1 prefers the extracted file, falls back to the designed one" do
    Path.join(@tmp, "creatures.json") |> File.write!("[]")

    assert DataDir.resolve("creatures.json") == Path.join(@tmp, "creatures.json")
    # A designed file stays designed when the extracted one is absent; the
    # result does not have to exist.
    assert DataDir.resolve("public_event_definitions.json") ==
             Path.join(DataDir.designed(), "public_event_definitions.json")

    assert DataDir.resolve("nope.json") == Path.join(DataDir.designed(), "nope.json")
  end

  test "available?/0 is the fixed core: creatures, quests and Spell4Effects" do
    # This checkout keeps the files in priv/data as well, so absent means the
    # fixed core does not resolve anywhere; BEZGELOR_NO_CLIENT_DATA forces that.
    System.put_env("BEZGELOR_NO_CLIENT_DATA", "1")
    on_exit(fn -> System.delete_env("BEZGELOR_NO_CLIENT_DATA") end)
    refute DataDir.available?()

    for file <- DataDir.core_extracted(), do: Path.join(@tmp, file) |> File.write!("[]")
    System.delete_env("BEZGELOR_NO_CLIENT_DATA")
    assert DataDir.available?()

    File.rm!(Path.join(@tmp, "quests.json"))
    assert DataDir.available?()
  end

  test "the extracted and designed file sets do not overlap" do
    # The data map (apps/bezgelor_data/priv/provenance.json) classifies every file under
    # priv/data: the extracted client tables are the PascalCase TblExtractor
    # outputs and the lower-case files listed as excluded in priv/provenance.json.
    # The designed set is the registry's record and whole-file entries. Names in
    # the two sets must not collide, or resolve/1 could pick the wrong one.
    registry =
      :bezgelor_data
      |> :code.priv_dir()
      |> Path.join("provenance.json")
      |> File.read!()
      |> Jason.decode!()

    designed = MapSet.new(Map.keys(registry["records"]) ++ Map.keys(registry["files"]))
    excluded = registry["excluded"]["files"] |> Map.keys() |> Enum.map(&Path.basename/1)

    extracted =
      DataDir.designed()
      |> Path.join("*.json")
      |> Path.wildcard()
      |> Enum.map(&Path.basename/1)
      |> Enum.filter(&(&1 in excluded or String.match?(&1, ~r/^[A-Z]/)))

    assert extracted != []
    assert MapSet.disjoint?(designed, MapSet.new(extracted))

    # With the extracted dir empty, every designed name resolves under priv/data.
    for name <- designed do
      assert DataDir.resolve(name) == Path.join(DataDir.designed(), name)
    end
  end

  test "test_tags/0 is empty with data, :no_client_data only without it" do
    for file <- DataDir.core_extracted(), do: Path.join(@tmp, file) |> File.write!("[]")
    assert DataDir.test_tags() == {[], []}

    System.put_env("BEZGELOR_NO_CLIENT_DATA", "1")
    on_exit(fn -> System.delete_env("BEZGELOR_NO_CLIENT_DATA") end)

    {exclude, include} = DataDir.test_tags()
    assert :test in exclude
    assert include == [:no_client_data]
  end

  test "cache_dir/0 sits beside the extracted data when it is used" do
    assert DataDir.cache_dir() == Application.app_dir(:bezgelor_data, "priv/compiled")

    Path.join(@tmp, "creatures.json") |> File.write!("[]")
    assert DataDir.cache_dir() == Path.join(@tmp, ".cache")
  end
end
