defmodule BezgelorWorld.Ability.Persistence do
  @moduledoc """
  Where a character's action sets and ability progression are kept while the
  zone instance that owns the player changes them: the database
  (`BezgelorDb.ActionSets`), or, with `config :bezgelor_world, :ability_store,
  :memory` (the zone tests), an ETS table. The zone saves after every change,
  so the connection's world-entry packets (`BezgelorProtocol.AbilityPackets`,
  which read the database) always see the last state.
  """

  alias BezgelorDb.ActionSets
  alias BezgelorProtocol.AbilityPackets

  require Logger

  @table __MODULE__

  @doc "The character's state with the defaults filled in (`AbilityPackets.spec_state/1`)."
  @spec load(map()) :: ActionSets.state()
  def load(character) do
    case store() do
      :db -> AbilityPackets.spec_state(character)
      :memory -> character |> memory_state() |> AbilityPackets.with_defaults(character)
    end
  end

  @doc "Save the state. A failure is logged, not raised: the zone keeps the state it has."
  @spec save(integer(), ActionSets.state()) :: :ok
  def save(character_id, state) do
    case store() do
      :memory ->
        ensure_table()
        :ets.insert(@table, {character_id, state})
        :ok

      :db ->
        case ActionSets.save(character_id, state) do
          :ok ->
            :ok

          {:error, reason} ->
            Logger.warning("[Ability] saving the action sets of character #{character_id} failed: #{inspect(reason)}")
            :ok
        end
    end
  end

  @doc "Forget a character's in-memory state (tests)."
  def reset(character_id) do
    ensure_table()
    :ets.delete(@table, character_id)
    :ok
  end

  defp store, do: Application.get_env(:bezgelor_world, :ability_store, :db)

  defp memory_state(%{id: id}) when is_integer(id) do
    ensure_table()

    case :ets.lookup(@table, id) do
      [{_, state}] -> state
      [] -> ActionSets.new_state()
    end
  end

  defp memory_state(_character), do: ActionSets.new_state()

  defp ensure_table do
    if :ets.whereis(@table) == :undefined do
      caller = self()

      spawn(fn ->
        try do
          :ets.new(@table, [:named_table, :public, :set])
        rescue
          ArgumentError -> :already_created
        end

        send(caller, {@table, :ready})
        Process.sleep(:infinity)
      end)

      receive do
        {@table, :ready} -> :ok
      after
        1_000 -> :ok
      end
    end

    :ok
  end
end
