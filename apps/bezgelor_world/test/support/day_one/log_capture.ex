defmodule BezgelorWorld.DayOne.LogCapture do
  @moduledoc """
  Keeps the server's log lines (info and up) for the day-one bot, so a refused
  action or a crash can be reported with what the server said about it.
  An Erlang `:logger` handler writes each event into a public ETS table,
  numbered; the bot reads the lines after a mark (`since/1`).

  While attached, the primary level is :info and the console handler stays at
  its own level (warnings), so the console isn't flooded.

  Several bots in one VM (`DAY_ONE_PARALLEL`) share the one table and handler, so each
  line is stored with the identity the server's logger metadata gives it (`account`,
  `char`, `character`, `character_id`, set by the connection and the handlers of the
  session) and a bot reads only its own lines. A bot calls `bind/1` with its account
  email, and again with its character name and id once it has them; from then on
  `since/1` and `problems/1` called in that process leave out the lines tagged with
  another bot's identity. A line that carries no identity (the tick of a zone, a
  supervisor report) names nobody, so it is shown to every bot, unless its text
  mentions another bot (then it is shown to that bot only). A process that never
  called `bind/1` (the sequential run, the sweep) sees every line, as before.
  """

  @table :day_one_log
  @handler :day_one_capture
  @owner_key :day_one_log_owner
  @tag_keys [:account, :char, :character, :character_id]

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

  @doc """
  Bind the calling process to a bot's identity: `attrs` is a keyword list or map with any of `:account`
  (the email), `:char` (the character name) and `:character_id`. Repeated calls add to the identity.
  The identities of all bound processes are kept in the table too, so a line that names another bot
  in its text is recognised.
  """
  def bind(attrs) do
    values = attrs |> Enum.map(fn {_k, v} -> to_string(v) end) |> MapSet.new()
    owner = MapSet.union(owner() || MapSet.new(), values)
    Process.put(@owner_key, owner)
    if :ets.whereis(@table) != :undefined, do: :ets.insert(@table, {{:owner, self()}, owner})
    :ok
  end

  @doc "Forget the calling process's identity (it sees every line again)."
  def unbind do
    Process.delete(@owner_key)
    if :ets.whereis(@table) != :undefined, do: :ets.delete(@table, {:owner, self()})
    :ok
  end

  defp owner, do: Process.get(@owner_key)

  @doc "Lines after `mark` that belong to the calling bot (every line when it is not bound): [{n, level, text}]."
  def since(mark) do
    me = owner()
    others = other_owners(me)

    for {n, level, text, tags} <- since_tagged(mark), visible?(tags, text, me, others), do: {n, level, text}
  end

  @doc "Every line after `mark` with its identity tags, whoever it belongs to: [{n, level, text, tags}]."
  def since_tagged(mark) do
    :ets.select(@table, [
      {{:"$1", :"$2", :"$3", :"$4"}, [{:is_integer, :"$1"}, {:>, :"$1", mark}], [{{:"$1", :"$2", :"$3", :"$4"}}]}
    ])
  rescue
    _ -> []
  end

  # The identity sets of the other bound processes.
  defp other_owners(nil), do: []

  defp other_owners(me) do
    for {{:owner, pid}, set} <- :ets.match_object(@table, {{:owner, :_}, :_}), pid != self(), set != me, do: set
  rescue
    _ -> []
  end

  @doc false
  # A tagged line is the bot's when one of its tag values is the bot's; a foreign tag hides it. An untagged
  # line is the bot's when its text names the bot, hidden when it names another bot, shown otherwise.
  def visible?(_tags, _text, nil, _others), do: true

  def visible?(tags, text, me, others) do
    cond do
      tags != [] -> Enum.any?(tags, &MapSet.member?(me, &1))
      mentions?(text, me) -> true
      Enum.any?(others, &mentions?(text, &1)) -> false
      true -> true
    end
  end

  defp mentions?(text, set), do: Enum.any?(set, &(String.length(&1) >= 4 and String.contains?(text, &1)))

  @doc "Warnings and errors after `mark` that belong to the calling bot, as text."
  def problems(mark), do: for({_, level, text} <- since(mark), level in [:warning, :error, :critical, :alert, :emergency], do: text)

  @doc "The identity values (strings) in a log event's metadata."
  def tags_of(meta) do
    for key <- @tag_keys, (v = Map.get(meta, key)) != nil, do: to_string(v)
  rescue
    _ -> []
  end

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

    :ets.insert(@table, {System.unique_integer([:monotonic, :positive]), level, String.slice(text, 0, 600), tags_of(meta)})
    :ok
  rescue
    _ -> :ok
  end
end
