defmodule Bezgelor.Events.PlayerView do
  @moduledoc """
  A player's own view of the stream: their dashboard and export (the portal's
  `/activity` page). The privacy rules (designed-values register, "Event
  stream"):

  1. **Scope.** Events where one of the account's characters is the actor or
     a participant, plus the account's own character-less events (logins,
     account currencies, account unlocks). Nothing else.
  2. **Types.** Player-visible types only (`visibility: :player` in the
     taxonomy). Staff-only types (moderation, abuse detector alerts, audit
     entries, system and technical events, failed logins) are never shown,
     even when they are about the player.
  3. **Metadata only.** Never IPs, IP hashes, email hashes, connection ids,
     nodes or account ids.
  4. **Other players** appear only as they would in game: by character name,
     and only on events the player took part in (every event here is one).
     Their ids, accounts and anything else about them are dropped.
  5. **Raw login IPs** are not shown to players, not even their own from the
     last 30 days: the raw address is kept for staff investigations only, a
     shared portal session or a shared account would otherwise expose it,
     and login times already answer "was that me?". (Designed; see the
     register.)

  `present/3` applies rules 3 and 4 to one row; `Bezgelor.Events.Query`'s
  `:player` filter applies 1 and 2.
  """

  import Ecto.Query

  alias BezgelorDb.Repo
  alias BezgelorDb.Schema.Character
  alias Bezgelor.Events.{Query, Taxonomy}

  # Data keys never shown to a player.
  @hidden_keys ~w(ip ip_hash email_hash conn_id key by by_account_id account account_id ignored)

  @doc "The account's characters: `%{id => name}` (including deleted ones, by their original name)."
  @spec characters(integer()) :: %{integer() => String.t()}
  def characters(account_id) do
    from(c in Character, where: c.account_id == ^account_id, select: {c.id, coalesce(c.original_name, c.name)})
    |> Repo.all()
    |> Map.new()
  end

  @doc "The filter for an account's own events (`Query.list/2` and friends)."
  @spec filter(integer(), [integer()]) :: map()
  def filter(account_id, character_ids), do: %{player: %{account_id: account_id, character_ids: character_ids}}

  @doc """
  A page of the player's events, presented. Options as `Query.list/2`, plus
  `:types` and `:character_id` (one of theirs) to narrow it.
  """
  @spec page(integer(), keyword()) :: [map()]
  def page(account_id, opts \\ []) do
    own = characters(account_id)
    ids = narrow(own, opts[:character_id])

    filters =
      account_id
      |> scope_account(opts[:character_id])
      |> filter(ids)
      |> Map.put(:types, opts[:types])
      |> Map.put(:from, opts[:from])
      |> Map.put(:to, opts[:to])

    rows = Query.list(filters, Keyword.take(opts, [:limit, :before]))
    present_all(rows, own)
  end

  # Narrowed to one character, the account's character-less rows (logins, account
  # currencies) are left out: no account has id -1.
  defp scope_account(account_id, nil), do: account_id
  defp scope_account(_account_id, _character_id), do: -1

  defp narrow(own, nil), do: Map.keys(own)
  defp narrow(own, id) when is_map_key(own, id), do: [id]
  defp narrow(_own, _id), do: []

  @doc "Present rows for a player whose characters are `own` (`%{id => name}`)."
  @spec present_all([map()], map()) :: [map()]
  def present_all(rows, own) do
    others =
      rows
      |> Enum.flat_map(&character_refs/1)
      |> Enum.reject(&Map.has_key?(own, &1))
      |> Enum.uniq()
      |> names()

    Enum.map(rows, &present(&1, own, others))
  end

  @doc "One row as the player sees it (rules 3 and 4)."
  @spec present(map(), map(), map()) :: map()
  def present(row, own, others) do
    name = fn id -> Map.get(own, id) || Map.get(others, id) || "someone" end
    entry = Taxonomy.by_type(row.type)

    %{
      id: row.id,
      occurred_at: row.occurred_at,
      type: row.type,
      category: row.category,
      description: entry && entry.doc,
      character: row.character_id && name.(row.character_id),
      own_character_id: if(Map.has_key?(own, row.character_id), do: row.character_id),
      with: Enum.map(row.participant_character_ids || [], name),
      world_id: row.world_id,
      world_zone_id: row.world_zone_id,
      subject_type: row.subject_type,
      subject_id: row.subject_id,
      amount: row.amount,
      data: present_data(row.data || %{}, name)
    }
  end

  defp present_data(data, name) do
    Enum.reduce(data, %{}, fn {k, v}, acc ->
      cond do
        k in @hidden_keys -> acc
        String.ends_with?(k, "account_id") -> acc
        String.ends_with?(k, "_character_id") -> Map.put(acc, String.replace_suffix(k, "_character_id", ""), v && name.(v))
        true -> Map.put(acc, k, v)
      end
    end)
  end

  defp character_refs(row) do
    data_refs =
      for {k, v} <- row.data || %{}, String.ends_with?(k, "_character_id"), is_integer(v), do: v

    Enum.filter([row.character_id | row.participant_character_ids || []] ++ data_refs, &is_integer/1)
  end

  defp names([]), do: %{}

  defp names(ids) do
    from(c in Character, where: c.id in ^ids, select: {c.id, c.name}) |> Repo.all() |> Map.new()
  end

  # -- summaries for the dashboard ------------------------------------------------------

  @doc """
  The account's dashboard numbers over `[from, to)`: per type counts, levels
  reached over time, play time per day, economy sources and sinks, combat
  totals from their per-minute rollups, social counts.
  """
  @spec summary(integer(), DateTime.t(), DateTime.t(), integer() | nil) :: map()
  def summary(account_id, from, to, character_id \\ nil) do
    own = characters(account_id)
    ids = narrow(own, character_id)
    filters = account_id |> scope_account(character_id) |> filter(ids) |> Map.merge(%{from: from, to: to})
    counts = filters |> Query.type_counts() |> Map.new()

    %{
      characters: own,
      counts: counts,
      levels: levels(ids, from, to, own),
      playtime: playtime(ids, from, to),
      economy: if(ids == [], do: [], else: Query.economy(from, to, ids)),
      combat: combat(ids, from, to),
      social: Map.take(counts, ~w(friend.added group.joined mail.sent mail.taken chat.message duel.finished))
    }
  end

  defp levels([], _from, _to, _own), do: []

  defp levels(ids, from, to, own) do
    from(e in Bezgelor.Events.Schema.GameEvent,
      where: e.type == "character.level_up" and e.character_id in ^ids and e.occurred_at >= ^from and e.occurred_at < ^to,
      order_by: e.occurred_at,
      select: {e.occurred_at, e.character_id, fragment("(?->>'level')::int", e.data)}
    )
    |> Repo.all()
    |> Enum.map(fn {at, cid, level} -> %{at: at, character: Map.get(own, cid), level: level} end)
  end

  defp playtime([], _from, _to), do: []

  defp playtime(ids, from, to) do
    from(e in Bezgelor.Events.Schema.GameEvent,
      where: e.type == "session.logout" and e.character_id in ^ids and e.occurred_at >= ^from and e.occurred_at < ^to,
      group_by: fragment("date_trunc('day', ?)", e.occurred_at),
      order_by: fragment("date_trunc('day', ?)", e.occurred_at),
      select: %{day: fragment("date_trunc('day', ?)", e.occurred_at), seconds: sum(fragment("coalesce((?->>'played_s')::bigint, 0)", e.data))}
    )
    |> Repo.all()
  end

  defp combat([], _from, _to), do: []

  defp combat(ids, from, to) do
    keys = Enum.map(ids, &Integer.to_string/1)

    from(r in Bezgelor.Events.Schema.Rollup,
      where: r.scope == "character" and r.scope_key in ^keys and r.minute >= ^from and r.minute < ^to,
      where: r.type in ["combat.cast", "combat.damage_dealt", "combat.damage_taken", "combat.healing"],
      group_by: r.type,
      select: %{type: r.type, count: sum(r.count), sum: sum(r.sum)}
    )
    |> Repo.all()
  end

  @doc """
  Everything about the player, as plain data (the JSON export): every
  presented event (newest first), and their characters' per-minute combat
  rollups. Nothing about anyone else beyond the names rule 4 allows.
  """
  @spec export(integer()) :: map()
  def export(account_id) do
    own = characters(account_id)
    ids = Map.keys(own)

    {:ok, events} =
      Query.stream_rows(filter(account_id, ids), fn stream -> Enum.to_list(stream) end)

    keys = Enum.map(ids, &Integer.to_string/1)

    rollups =
      from(r in Bezgelor.Events.Schema.Rollup,
        where: r.scope == "character" and r.scope_key in ^keys,
        order_by: [r.minute, r.type],
        select: %{minute: r.minute, character_id: r.scope_key, type: r.type, field: r.field, count: r.count, sum: r.sum}
      )
      |> Repo.all()
      |> Enum.map(&%{&1 | character_id: Map.get(own, String.to_integer(&1.character_id))})

    %{
      account_characters: Map.values(own),
      generated_at: DateTime.utc_now(),
      events: present_all(events, own),
      combat_rollups: rollups
    }
  end

  @player_csv ~w(occurred_at type category character with world_id world_zone_id subject_type subject_id amount data)a

  @doc "The CSV export (events only)."
  @spec export_csv(integer()) :: iodata()
  def export_csv(account_id) do
    %{events: events} = export(account_id)

    [
      Enum.map_join(@player_csv, ",", &Atom.to_string/1),
      "\r\n"
      | Enum.map(events, fn e -> [Enum.map_join(@player_csv, ",", &Query.csv_field(Map.get(e, &1))), "\r\n"] end)
    ]
  end
end
