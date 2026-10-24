defmodule BezgelorCore.RealmTest do
  # Changes application env shared by every test: not async.
  use ExUnit.Case, async: false

  alias BezgelorCore.Realm

  setup do
    realm = Application.get_all_env(:bezgelor_realm) |> Keyword.take([:realm_id, :realm_name, :label_in_name])
    instance = Application.get_env(:bezgelor_world, :instance)

    on_exit(fn ->
      for key <- [:realm_id, :realm_name, :label_in_name] do
        case Keyword.fetch(realm, key) do
          {:ok, value} -> Application.put_env(:bezgelor_realm, key, value)
          :error -> Application.delete_env(:bezgelor_realm, key)
        end
      end

      if instance,
        do: Application.put_env(:bezgelor_world, :instance, instance),
        else: Application.delete_env(:bezgelor_world, :instance)
    end)
  end

  test "id/0 and name/0 read the configuration, with the development defaults" do
    Application.delete_env(:bezgelor_realm, :realm_id)
    Application.delete_env(:bezgelor_realm, :realm_name)
    assert Realm.id() == 1
    assert Realm.name() == "Bezgelor"

    Application.put_env(:bezgelor_realm, :realm_id, 2)
    Application.put_env(:bezgelor_realm, :realm_name, "Nexus")
    assert Realm.id() == 2
    assert Realm.name() == "Nexus"
  end

  test "the label is the instance name, lowercase, or nil" do
    Application.delete_env(:bezgelor_world, :instance)
    assert Realm.label() == nil

    Application.put_env(:bezgelor_world, :instance, name: " Testing ")
    assert Realm.label() == "testing"

    Application.put_env(:bezgelor_world, :instance, name: "")
    assert Realm.label() == nil
  end

  test "the display name adds the label, except for production or when the name says it" do
    assert Realm.display_name("Bezgelor", nil) == "Bezgelor"
    assert Realm.display_name("Bezgelor", "production") == "Bezgelor"
    assert Realm.display_name("Bezgelor", "testing") == "Bezgelor - Testing"
    assert Realm.display_name("Bezgelor Testing", "testing") == "Bezgelor Testing"
  end

  test "label_in_name: false shows the bare name" do
    Application.put_env(:bezgelor_world, :instance, name: "testing")
    Application.put_env(:bezgelor_realm, :realm_name, "Arboria")
    Application.put_env(:bezgelor_realm, :label_in_name, true)
    assert Realm.display_name() == "Arboria - Testing"
    Application.put_env(:bezgelor_realm, :label_in_name, false)
    assert Realm.display_name() == "Arboria"
    assert Realm.label() == "testing"
  end

  test "describe/1 names this realm by its label and any other by its id" do
    Application.put_env(:bezgelor_realm, :realm_id, 2)
    Application.put_env(:bezgelor_world, :instance, name: "testing")
    assert Realm.describe() == "Testing"
    assert Realm.describe(2) == "Testing"
    assert Realm.describe(1) == "Realm 1"

    Application.delete_env(:bezgelor_world, :instance)
    assert Realm.describe() == "Realm 2"
  end

  test "default roles accept atoms, strings and a comma-separated list" do
    Application.delete_env(:bezgelor_world, :instance)
    assert Realm.default_roles() == []

    Application.put_env(:bezgelor_world, :instance, name: "testing", default_roles: [:tester])
    assert Realm.default_roles() == ["Tester"]

    assert Realm.parse_roles("tester, game_master,, Senior GM") ==
             ["Tester", "Game Master", "Senior GM"]

    assert Realm.parse_roles(nil) == []
    assert Realm.parse_roles("") == []
  end
end

defmodule BezgelorCore.RealmLiteralTest do
  @moduledoc """
  The realm id comes from configuration (`BezgelorCore.Realm.id/0`), so one build can serve the
  production and the testing realm. This scans the library code of every app for the forms a
  hard-coded realm id 1 took before (`realm_id: 1`, `@realm_id 1`, a `1` default when reading the
  realm id, a `{1, character_id}` identity), so a new one fails here instead of sending players of
  another realm the wrong identity.
  """
  use ExUnit.Case, async: true

  @apps_glob Path.expand("../*/lib/**/*.ex", File.cwd!())
  @accessor "bezgelor_core/lib/bezgelor_core/realm.ex"

  @patterns [
    # realm_id: 1 (struct fields, defaults, keyword options; also initiator_realm_id: 1)
    ~r/realm_id:\s*1\b/,
    # @realm_id 1, @default_realm_id 1
    ~r/@\w*realm_id\s+1\b/,
    # Application.get_env(:bezgelor_realm, :realm_id, 1), Map.get(x, :realm_id, 1)
    ~r/:realm_id,\s*1\s*\)/,
    # char.realm_id || 1
    ~r/realm_id\s*\|\|\s*1\b/,
    # {1, cid}, {1, character_id}, {1, r.id}: an identity with the realm written out
    ~r/\{\s*1,\s*(cid|char_id|character_id|r\.id|guild_id|residence_id|member_id|owner_id|target_id)\s*\}/
  ]

  test "the scan finds the library code" do
    assert length(Path.wildcard(@apps_glob)) > 500
  end

  test "no library code writes the realm id 1 where BezgelorCore.Realm.id/0 belongs" do
    root = Path.expand("..", File.cwd!())

    found =
      for file <- Path.wildcard(@apps_glob),
          relative = Path.relative_to(file, root),
          relative != @accessor,
          {line, number} <- file |> File.read!() |> String.split("\n") |> Enum.with_index(1),
          not String.starts_with?(String.trim_leading(line), "#"),
          Enum.any?(@patterns, &Regex.match?(&1, line)),
          do: "#{relative}:#{number}: #{String.trim(line)}"

    assert found == [],
           "a literal realm id 1; use BezgelorCore.Realm.id/0:\n" <> Enum.join(found, "\n")
  end
end
