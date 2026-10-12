defmodule BezgelorWorld.DayOne.LogCapture do
  @moduledoc """
  Keeps the server's log lines (info and up) for the day-one bot, so a refused
  action or a crash can be reported with what the server said about it.
  An Erlang `:logger` handler writes each event into a public ETS table,
  numbered; the bot reads the lines after a mark (`since/1`).

  While attached, the primary level is :info and the console handler stays at
  its own level (warnings), so the console isn't flooded.
  """

  @table :day_one_log
  @handler :day_one_capture

  @doc "Attach the handler (idempotent). Returns the previous primary level."
  def attach do
    if :ets.whereis(@table) == :undefined,
      do: :ets.new(@table, [:ordered_set, :public, :named_table])

    :ets.delete_all_objects(@table)
    %{level: previous} = :logger.get_primary_config()
    {:ok, default} = :logger.get_handler_config(:default)

    if Map.get(default, :level, :all) in [:all, :debug, :info, :notice],
      do: :logger.set_handler_config(:default, :level, previous)

    :logger.set_primary_config(:level, :info)
    _ = :logger.remove_handler(@handler)
    :ok = :logger.add_handler(@handler, __MODULE__, %{level: :info})
    previous
  end

  @doc "Detach and restore the primary level."
  def detach(previous) do
    _ = :logger.remove_handler(@handler)
    :logger.set_primary_config(:level, previous)
    :ok
  end

  @doc "The current mark (lines are numbered by monotonic unique integers)."
  def mark, do: System.unique_integer([:monotonic, :positive])

  @doc "Lines after `mark`: [{n, level, text}]."
  def since(mark) do
    :ets.select(@table, [{{:"$1", :"$2", :"$3"}, [{:>, :"$1", mark}], [{{:"$1", :"$2", :"$3"}}]}])
  rescue
    _ -> []
  end

  @doc "Warnings and errors after `mark`, as text."
  def problems(mark), do: for({_, level, text} <- since(mark), level in [:warning, :error, :critical, :alert, :emergency], do: text)

  # -- :logger handler ------------------------------------------------------------

  @doc false
  def log(%{level: level, msg: msg, meta: meta}, _config) do
    text =
      case msg do
        {:string, s} -> IO.chardata_to_string(s)
        {:report, report} -> inspect(report, limit: 20)
        {format, args} when is_list(args) -> format |> :io_lib.format(args) |> IO.chardata_to_string()
        other -> inspect(other)
      end

    _ = meta
    :ets.insert(@table, {System.unique_integer([:monotonic, :positive]), level, String.slice(text, 0, 600)})
    :ok
  rescue
    _ -> :ok
  end
end
