defmodule BezgelorWorld.Loot.Settings do
  @moduledoc """
  Realm loot multipliers, set by admins from the portal: `credits` (credits
  per kill), `gear` (gear drop chances), `junk` and `materials` (their
  chances). Stored in the database (`BezgelorDb.LootSettings`), cached in
  `:persistent_term` for the zones (read on every kill, written rarely), and
  every change is written to the admin audit log by the portal.

  Defaults are 1.0. Values are clamped to 0..`max/0`; a chance times its
  multiplier is capped at 1.
  """

  require Logger

  @key {__MODULE__, :multipliers}
  @names ~w(credits gear junk materials)
  @max 10.0

  @doc "The multiplier names."
  def names, do: @names

  @doc "The highest multiplier an admin can set."
  def max, do: @max

  @doc "The current multipliers: `%{credits: 1.0, gear: 1.0, junk: 1.0, materials: 1.0}`."
  @spec multipliers() :: %{atom() => float()}
  def multipliers do
    case :persistent_term.get(@key, nil) do
      nil ->
        m = load()
        :persistent_term.put(@key, m)
        m

      m ->
        m
    end
  end

  @doc """
  Set a multiplier (`name` one of `names/0`) by `account_id`. `{:ok, value}`
  or `{:error, reason}`.
  """
  @spec set(String.t() | atom(), number(), integer() | nil) :: {:ok, float()} | {:error, term()}
  def set(name, value, account_id \\ nil)

  def set(name, value, account_id) when is_atom(name), do: set(Atom.to_string(name), value, account_id)

  def set(name, value, account_id) when name in @names and is_number(value) do
    value = value |> max(0.0) |> min(@max) |> Kernel./(1)

    case BezgelorDb.LootSettings.put(name, value, account_id) do
      {:ok, _} ->
        old = multipliers()
        :persistent_term.put(@key, Map.put(old, String.to_existing_atom(name), value))

        Logger.info("[Loot] Realm #{name} multiplier #{old[String.to_existing_atom(name)]} -> #{value}",
          account_id: account_id
        )

        :telemetry.execute([:bezgelor, :loot, :multiplier], %{value: value}, %{name: name, account_id: account_id})
        {:ok, value}

      {:error, changeset} ->
        {:error, changeset}
    end
  end

  def set(_name, _value, _account_id), do: {:error, :invalid_multiplier}

  @pinatas_key {__MODULE__, :pinatas}

  @doc """
  Whether drops appear as loot pinatas (the default) or are handed straight
  to the looters (`false`). A diagnostic switch (`/c loot pinatas on|off`),
  added 2026-10-12 because the real client crashed when a pinata appeared.
  Stored as setting `"pinatas"` (1.0 / 0.0); without a stored value,
  `config :bezgelor_world, :loot, pinatas: false` turns them off.
  """
  @spec pinatas?() :: boolean()
  def pinatas? do
    case :persistent_term.get(@pinatas_key, nil) do
      nil ->
        value = load_pinatas()
        :persistent_term.put(@pinatas_key, value)
        value

      value ->
        value
    end
  end

  @doc "Turn loot pinatas on or off (`account_id` is the GM or admin). `{:ok, boolean}` or `{:error, reason}`."
  @spec set_pinatas(boolean(), integer() | nil) :: {:ok, boolean()} | {:error, term()}
  def set_pinatas(on?, account_id \\ nil) when is_boolean(on?) do
    case BezgelorDb.LootSettings.put("pinatas", if(on?, do: 1.0, else: 0.0), account_id) do
      {:ok, _} ->
        :persistent_term.put(@pinatas_key, on?)
        Logger.info("[Loot] Loot pinatas #{if on?, do: "on", else: "off (drops go straight to the looters)"}", account_id: account_id)
        :telemetry.execute([:bezgelor, :loot, :pinatas], %{on: if(on?, do: 1, else: 0)}, %{account_id: account_id})
        {:ok, on?}

      {:error, reason} ->
        {:error, reason}
    end
  end

  defp load_pinatas do
    default = Application.get_env(:bezgelor_world, :loot, []) |> Map.new() |> Map.get(:pinatas, true)

    try do
      case BezgelorDb.LootSettings.all() do
        %{"pinatas" => v} -> v > 0
        _ -> default
      end
    rescue
      _ -> default
    catch
      :exit, _ -> default
    end
  end

  @doc "Forget the cache (tests, or after editing the table by hand)."
  def reset do
    :persistent_term.erase(@pinatas_key)
    :persistent_term.erase(@key)
  end

  defp load do
    defaults = Map.new(@names, &{String.to_atom(&1), 1.0})

    stored =
      try do
        for {k, v} <- BezgelorDb.LootSettings.all(), k in @names, into: %{}, do: {String.to_atom(k), v}
      rescue
        error ->
          Logger.warning("[Loot] Realm multipliers not loaded (#{Exception.message(error)}); using 1.0")
          %{}
      catch
        :exit, reason ->
          Logger.warning("[Loot] Realm multipliers not loaded (#{inspect(reason)}); using 1.0")
          %{}
      end

    Map.merge(defaults, stored)
  end
end
