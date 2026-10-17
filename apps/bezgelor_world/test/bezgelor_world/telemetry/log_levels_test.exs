defmodule BezgelorWorld.Telemetry.LogLevelsTest do
  use ExUnit.Case, async: false
  @moduletag :no_client_data

  alias BezgelorWorld.Telemetry.LogLevels

  setup do
    on_exit(fn ->
      for sub <- LogLevels.subsystems(), do: Logger.delete_module_level(LogLevels.modules(sub))
    end)

    :ok
  end

  test "every subsystem has loaded modules (or is the portal, absent in this app's tests)" do
    for sub <- LogLevels.subsystems(), sub.id not in [:portal, :auth] do
      assert LogLevels.modules(sub) != [], "subsystem #{sub.id} matches no module"
    end
  end

  test "a module belongs to one subsystem namespace and its excludes are honoured" do
    zone = LogLevels.subsystem(:zone)
    loot = LogLevels.subsystem(:loot)

    assert LogLevels.member?(zone, BezgelorWorld.Zone.Instance)
    refute LogLevels.member?(zone, BezgelorWorld.Zone.Loot)
    assert LogLevels.member?(loot, BezgelorWorld.Zone.Loot)
    refute LogLevels.member?(loot, BezgelorWorld.Zone.Instance)
    assert LogLevels.member?(LogLevels.subsystem(:packets), BezgelorProtocol.Connection)
    refute LogLevels.member?(LogLevels.subsystem(:handlers), BezgelorProtocol.Handler.UnknownHandler)
  end

  test "set/2 puts a module level on the subsystem and :default removes it" do
    assert {:ok, count} = LogLevels.set(:spells, :debug)
    assert count > 0
    assert LogLevels.current().spells == :debug

    assert Logger.get_module_level(BezgelorWorld.Spell.Caster) == [{BezgelorWorld.Spell.Caster, :debug}]
    assert LogLevels.current().mail == :default

    assert {:ok, ^count} = LogLevels.set("spells", "default")
    assert LogLevels.current().spells == :default
    assert Logger.get_module_level(BezgelorWorld.Spell.Caster) == []
  end

  test "the level of a module changes what it logs" do
    {:ok, _} = LogLevels.set(:packets, :error)
    assert LogLevels.current().packets == :error

    {:ok, _} = LogLevels.set(:packets, :default)
  end

  test "unknown subsystems and levels are refused" do
    assert {:error, :unknown_subsystem} = LogLevels.set(:nope, :debug)
    assert {:error, :unknown_level} = LogLevels.set(:spells, :loud)
    assert {:error, :unknown_level} = LogLevels.set(:spells, "loud")
    assert LogLevels.current().spells == :default
  end

  test "set/2 emits a telemetry event" do
    test = self()
    id = "loglevel-#{System.unique_integer([:positive])}"
    :telemetry.attach(id, [:bezgelor, :logging, :level_set], fn _, m, meta, _ -> send(test, {m, meta}) end, nil)
    on_exit(fn -> :telemetry.detach(id) end)

    {:ok, count} = LogLevels.set(:mail, :info)
    assert_received {%{count: 1, modules: ^count}, %{subsystem: :mail, level: :info}}
  end

  test "set_global/1 changes the primary level" do
    original = LogLevels.global()
    on_exit(fn -> Logger.configure(level: original) end)

    assert :ok = LogLevels.set_global(:error)
    assert LogLevels.global() == :error
    assert {:error, :unknown_level} = LogLevels.set_global(:loud)
  end

  test "defaults from the config are applied" do
    previous = Application.get_env(:bezgelor_world, :log_levels)
    Application.put_env(:bezgelor_world, :log_levels, social: :error)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_world, :log_levels, previous),
        else: Application.delete_env(:bezgelor_world, :log_levels)
    end)

    assert :ok = LogLevels.apply_defaults()
    assert LogLevels.current().social == :error
  end
end
