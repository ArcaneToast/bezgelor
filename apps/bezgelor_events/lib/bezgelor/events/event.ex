defmodule Bezgelor.Events.Event do
  @moduledoc """
  Turning an emitted event into a row (pure).

  `emit/2` takes a flat attribute map. The keys below fill columns; the
  taxonomy entry's subject key (`quest_id` for `subject: :quest`) fills
  `subject_type`/`subject_id`; `ip` becomes `ip_hash` (salted, forever) and
  `ip` (raw, scrubbed after 30 days); every other key goes into `data`
  (JSONB, made JSON-safe here).

  | Attribute | Column | |
  |---|---|---|
  | `account_id`, `character_id`, `conn_id` | same | the actor |
  | `world_id`, `world_zone_id`, `instance_id` | same | location (map, sub-zone, instance) |
  | `participant_character_ids` | same (`bigint[]`, GIN) | other characters that took part |
  | `amount` | same | the event's number: currency delta, item count, xp |
  | `ip` | `ip_hash`, `ip` | |

  Data conventions (the player view relies on them): a key ending in
  `_character_id` refers to another character (shown to a player as that
  character's name, only on events they took part in); keys ending in
  `_account_id` are never shown to players.
  """

  @columns ~w(account_id character_id conn_id world_id world_zone_id instance_id participant_character_ids amount ip)a
  @integer_columns ~w(account_id character_id world_id world_zone_id instance_id amount)a

  @doc "Attribute keys that become columns rather than `data`."
  @spec columns() :: [atom()]
  def columns, do: @columns

  @doc """
  The `game_events` row of an event: `entry` from the taxonomy, `attrs` as
  emitted (actor and location already filled), `at_us` the emit time in
  microseconds (`System.os_time(:microsecond)`).
  """
  @spec to_row(map(), map(), integer(), keyword()) :: map()
  def to_row(entry, attrs, at_us, opts \\ []) do
    {subject_id, attrs} = take_subject(entry, attrs)
    {cols, data} = Map.split(attrs, @columns)
    {cols, data} = coerce_integers(cols, data)
    {ip_hash, ip} = ip_columns(Map.get(cols, :ip), opts)

    %{
      occurred_at: DateTime.from_unix!(at_us, :microsecond),
      type: entry.type,
      category: Atom.to_string(entry.category),
      v: Bezgelor.Events.Taxonomy.version(),
      node: Keyword.get(opts, :node, Atom.to_string(node())),
      account_id: cols[:account_id],
      character_id: cols[:character_id],
      conn_id: stringify(cols[:conn_id]),
      world_id: cols[:world_id],
      world_zone_id: cols[:world_zone_id],
      instance_id: cols[:instance_id],
      subject_type: if(subject_id, do: entry.subject),
      subject_id: subject_id,
      participant_character_ids: participants(cols[:participant_character_ids], cols[:character_id]),
      amount: cols[:amount],
      ip_hash: ip_hash,
      ip: ip,
      data: jsonable(data)
    }
  end

  @doc "The `game_events_debug` row of an event (no IP, no participants)."
  @spec to_debug_row(map(), map(), integer()) :: map()
  def to_debug_row(entry, attrs, at_us) do
    row = to_row(entry, attrs, at_us, ip_hash: false)

    data =
      case {entry.subject, row.subject_id} do
        {nil, _} -> row.data
        {_, nil} -> row.data
        {subject, id} -> Map.put(row.data, "#{subject}_id", id)
      end

    data = if row.amount, do: Map.put(data, "amount", row.amount), else: data

    row
    |> Map.take([:occurred_at, :type, :account_id, :character_id, :world_id, :world_zone_id, :instance_id])
    |> Map.put(:data, data)
  end

  defp take_subject(%{subject_key: nil}, attrs), do: {nil, attrs}

  defp take_subject(%{subject_key: key}, attrs) do
    case Map.pop(attrs, key) do
      {id, rest} when is_integer(id) -> {id, rest}
      {nil, rest} -> {nil, rest}
      # A non-integer id (rare: a string key) stays readable in data.
      {other, rest} -> {nil, Map.put(rest, key, other)}
    end
  end

  # A value that does not fit its integer column is kept, in data.
  defp coerce_integers(cols, data) do
    Enum.reduce(@integer_columns, {cols, data}, fn key, {cols, data} ->
      case Map.get(cols, key) do
        nil -> {cols, data}
        v when is_integer(v) -> {cols, data}
        v when is_float(v) and key == :amount -> {Map.put(cols, key, round(v)), data}
        v -> {Map.delete(cols, key), Map.put(data, key, v)}
      end
    end)
  end

  # The actor is never also a participant; ids are unique and sorted.
  defp participants(nil, _actor), do: []

  defp participants(ids, actor) when is_list(ids) do
    ids |> Enum.filter(&is_integer/1) |> Enum.reject(&(&1 == actor)) |> Enum.uniq() |> Enum.sort()
  end

  defp participants(_, _), do: []

  defp ip_columns(nil, _opts), do: {nil, nil}

  defp ip_columns(ip, opts) do
    case Bezgelor.Events.Ip.parse(ip) do
      nil ->
        {nil, nil}

      tuple ->
        hash = if Keyword.get(opts, :ip_hash, true), do: Bezgelor.Events.Ip.hash(tuple)
        {hash, %Postgrex.INET{address: tuple}}
    end
  end

  defp stringify(nil), do: nil
  defp stringify(v) when is_binary(v), do: v
  defp stringify(v), do: to_string(v)

  @doc """
  A JSON-safe copy of `term`: maps with string keys, atoms as strings,
  tuples as lists, structs other than dates as maps, pids and refs inspected.
  """
  @spec jsonable(term()) :: term()
  def jsonable(%DateTime{} = v), do: DateTime.to_iso8601(v)
  def jsonable(%NaiveDateTime{} = v), do: NaiveDateTime.to_iso8601(v)
  def jsonable(%Date{} = v), do: Date.to_iso8601(v)
  def jsonable(%_{} = struct), do: struct |> Map.from_struct() |> jsonable()

  def jsonable(map) when is_map(map),
    do: Map.new(map, fn {k, v} -> {key(k), jsonable(v)} end)

  def jsonable(list) when is_list(list), do: Enum.map(list, &jsonable/1)
  def jsonable(tuple) when is_tuple(tuple), do: tuple |> Tuple.to_list() |> jsonable()
  def jsonable(v) when is_boolean(v) or is_nil(v), do: v
  def jsonable(v) when is_atom(v), do: Atom.to_string(v)
  def jsonable(v) when is_binary(v), do: if(String.valid?(v), do: v, else: Base.encode64(v))
  def jsonable(v) when is_number(v), do: v
  def jsonable(v), do: inspect(v)

  defp key(k) when is_binary(k), do: k
  defp key(k) when is_atom(k), do: Atom.to_string(k)
  defp key(k), do: inspect(k)
end
