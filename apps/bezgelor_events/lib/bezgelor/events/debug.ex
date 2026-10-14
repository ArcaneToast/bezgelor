defmodule Bezgelor.Events.Debug do
  @moduledoc """
  Tier 3 toggles (user decision 3): debug recording per character or for
  everyone, switched from the portal or with the `/c events debug` GM command.

  While a character's toggle (or the global one) is on, the stream also
  writes to `game_events_debug` (kept `debug_retention_days`, default 14):

  - every cast and hit of that character (the `:rollup` combat events, with
    spell, target and amount);
  - a position sample every 2 s while it moves (`debug.position`, from the
    movement handler);
  - every client message it sends (`debug.packet`).

  Toggles are rows of `event_debug_targets` (persisted, so they survive a
  restart) and an ETS copy read by `enabled?/1`. A toggle has an expiry
  (default 24 h, `default_hours`) because a forgotten global toggle writes
  about 1 800 position rows per player-hour. `enabled?/1` is one
  `:persistent_term` read while nothing is on.

  Writes happen in the caller (the portal or the GM's connection), then this
  process reloads; expiry is checked every minute.
  """

  use GenServer

  import Ecto.Query

  alias BezgelorDb.Repo
  alias Bezgelor.Events.Schema.DebugTarget

  require Logger

  @table :bezgelor_events_debug
  @any {__MODULE__, :any}
  @sweep_ms 60_000

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: __MODULE__)

  @doc "Whether debug recording is on for `character_id` (its toggle or the global one)."
  @spec enabled?(integer() | nil) :: boolean()
  def enabled?(character_id) do
    if :persistent_term.get(@any, false) do
      now = System.system_time(:second)
      active?(:global, now) or (is_integer(character_id) and active?(character_id, now))
    else
      false
    end
  end

  defp active?(key, now) do
    case :ets.lookup(@table, key) do
      [{_, nil}] -> true
      [{_, expires}] -> expires > now
      [] -> false
    end
  rescue
    ArgumentError -> false
  end

  @doc "The default toggle length in hours."
  @spec default_hours() :: pos_integer()
  def default_hours, do: Application.get_env(:bezgelor_events, :debug_default_hours, 24)

  @doc """
  Switch recording on for a character (`{:character, id}`) or everyone
  (`:global`). Options: `:hours` (default `default_hours/0`; `:forever` for no
  expiry), `:by` (admin account id), `:reason`.
  """
  @spec enable(:global | {:character, integer()}, keyword()) :: {:ok, map()} | {:error, term()}
  def enable(target, opts \\ []) do
    expires_at =
      case Keyword.get(opts, :hours, default_hours()) do
        :forever -> nil
        hours -> DateTime.utc_now() |> DateTime.add(round(hours * 3600), :second) |> DateTime.truncate(:second)
      end

    attrs = %{
      scope: scope(target),
      character_id: character(target),
      enabled_by_account_id: Keyword.get(opts, :by),
      reason: Keyword.get(opts, :reason),
      expires_at: expires_at
    }

    result =
      if persist?() do
        disable_rows(target)
        %DebugTarget{} |> DebugTarget.changeset(attrs) |> Repo.insert()
      else
        {:ok, struct(DebugTarget, attrs)}
      end

    with {:ok, row} <- result do
      put(key(target), expires_at && DateTime.to_unix(expires_at))
      Logger.info("[Events] debug recording on for #{describe(target)} until #{expires_at || "switched off"}")
      {:ok, Map.from_struct(row) |> Map.drop([:__meta__])}
    end
  end

  @doc "Switch recording off."
  @spec disable(:global | {:character, integer()}) :: :ok
  def disable(target) do
    if persist?(), do: disable_rows(target)
    delete(key(target))
    Logger.info("[Events] debug recording off for #{describe(target)}")
    :ok
  end

  @doc """
  The toggles that are on: `%{global: nil | expires_unix | :forever, characters:
  [{character_id, expires_unix | :forever}]}`.
  """
  @spec list() :: %{global: term(), characters: [{integer(), term()}]}
  def list do
    now = System.system_time(:second)

    entries =
      try do
        :ets.tab2list(@table)
      rescue
        ArgumentError -> []
      end

    live = for {k, exp} <- entries, exp == nil or exp > now, do: {k, exp || :forever}
    %{global: Keyword.get(live, :global), characters: for({k, e} <- live, is_integer(k), do: {k, e})}
  end

  @doc "Reload the toggles from the database."
  @spec reload() :: :ok
  def reload, do: if(Process.whereis(__MODULE__), do: GenServer.call(__MODULE__, :reload), else: :ok)

  defp persist?, do: Application.get_env(:bezgelor_events, :persist, true)

  defp scope(:global), do: "global"
  defp scope({:character, _}), do: "character"
  defp character(:global), do: nil
  defp character({:character, id}), do: id
  defp key(:global), do: :global
  defp key({:character, id}), do: id
  defp describe(:global), do: "everyone"
  defp describe({:character, id}), do: "character #{id}"

  defp disable_rows(:global), do: Repo.delete_all(from(t in DebugTarget, where: t.scope == "global"))

  defp disable_rows({:character, id}),
    do: Repo.delete_all(from(t in DebugTarget, where: t.scope == "character" and t.character_id == ^id))

  defp put(key, expires) do
    :ets.insert(@table, {key, expires})
    refresh_any()
  rescue
    ArgumentError -> :ok
  end

  defp delete(key) do
    :ets.delete(@table, key)
    refresh_any()
  rescue
    ArgumentError -> :ok
  end

  defp refresh_any do
    now = System.system_time(:second)
    any = Enum.any?(:ets.tab2list(@table), fn {_, exp} -> exp == nil or exp > now end)
    if :persistent_term.get(@any, false) != any, do: :persistent_term.put(@any, any)
    :ok
  end

  # -- server -------------------------------------------------------------------------

  @impl true
  def init(_opts) do
    if :ets.whereis(@table) == :undefined,
      do: :ets.new(@table, [:set, :public, :named_table, read_concurrency: true])

    load()
    Process.send_after(self(), :sweep, @sweep_ms)
    {:ok, %{}}
  end

  @impl true
  def handle_call(:reload, _from, state) do
    load()
    {:reply, :ok, state}
  end

  @impl true
  def handle_info(:sweep, state) do
    Process.send_after(self(), :sweep, @sweep_ms)
    now = System.system_time(:second)
    for {k, exp} <- :ets.tab2list(@table), exp != nil and exp <= now, do: :ets.delete(@table, k)
    refresh_any()
    {:noreply, state}
  end

  def handle_info(_msg, state), do: {:noreply, state}

  defp load do
    if persist?() and Application.get_env(:bezgelor_events, :load_debug_targets, true) do
      try do
        rows = Repo.all(DebugTarget)
        :ets.delete_all_objects(@table)

        for row <- rows do
          k = if row.scope == "global", do: :global, else: row.character_id
          :ets.insert(@table, {k, row.expires_at && DateTime.to_unix(row.expires_at)})
        end
      rescue
        error -> Logger.warning("[Events] could not load debug toggles: #{Exception.message(error)}")
      catch
        :exit, _ -> :ok
      end
    end

    refresh_any()
  end
end
