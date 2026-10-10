defmodule BezgelorWorld.CreatureViewers do
  @moduledoc """
  Which player connections currently have each creature (have been sent its
  ServerEntityCreate).

  The client only knows units it was told about; ServerEntityCommand for any
  other unit is reported as "Unhandled network message". Creature movement is
  therefore sent to a creature's viewers, not to everyone in the zone.

  Backed by a public `:bag` ETS table of `{creature_guid, connection_pid}` rows,
  created once at application start. Each connection maintains its own rows
  (see `BezgelorProtocol.CreatureView`) and clears them on disconnect.
  """

  @table :bezgelor_creature_viewers

  @doc "Create the table. Called from `BezgelorWorld.Application.start/2`."
  @spec init_table() :: :ok
  def init_table do
    if :ets.whereis(@table) == :undefined do
      :ets.new(@table, [
        :bag,
        :public,
        :named_table,
        read_concurrency: true,
        write_concurrency: true
      ])
    end

    :ok
  end

  @spec add(non_neg_integer(), pid()) :: :ok
  def add(guid, pid), do: safely(fn -> :ets.insert(@table, {guid, pid}) end, :ok)

  @spec remove(non_neg_integer(), pid()) :: :ok
  def remove(guid, pid), do: safely(fn -> :ets.delete_object(@table, {guid, pid}) end, :ok)

  @doc "Remove every row for a connection (on disconnect)."
  @spec remove_all(pid()) :: :ok
  def remove_all(pid), do: safely(fn -> :ets.match_delete(@table, {:_, pid}) end, :ok)

  @doc "Connections that have this creature."
  @spec viewers(non_neg_integer()) :: [pid()]
  def viewers(guid) do
    safely(fn -> for {_guid, pid} <- :ets.lookup(@table, guid), do: pid end, [])
  end

  # The table lives as long as the application. Callers include connection
  # cleanup, which must never crash, so a missing table degrades to a no-op.
  defp safely(fun, fallback) do
    case fun.() do
      list when is_list(list) -> list
      _ -> fallback
    end
  rescue
    ArgumentError -> fallback
  end
end
