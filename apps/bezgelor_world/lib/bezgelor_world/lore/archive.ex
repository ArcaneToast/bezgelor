defmodule BezgelorWorld.Lore.Archive do
  @moduledoc """
  A character's Galactic Archive (pure). NexusForever names the messages and
  handles none of them; this is built from the client tables and the client's
  own handling of ServerGalacticArchiveUpdate.

  The state maps an ArchiveArticle id to `%{unlocked: flags, viewed: flags}`:

    * bit `i` (0-15) of `unlocked` is the article's entry `i` (the position in
      ArchiveArticle.archiveEntryId00..15);
    * bit 31 marks the article itself, set with its first entry (the client
      raises `GalacticArchiveArticleAdded` when it becomes set);
    * `viewed` is what the player has read (`ClientGalacticArchiveViewed`
      marks the whole article: the client's `SetViewed`).

  ## What unlocks an entry

  ArchiveEntryUnlockRule.tbl: `rule` 0 an Achievement is completed, 1 a
  PathMission is completed (Scientist lore), 2 a Quest2 is completed; an entry
  with several rules or ids opens when **any** is met (designed: the ids of one
  rule are the same quest for each faction or each of a chain). The rule kinds
  were identified by matching every row's ids against the tables
  (`BezgelorData.Lore.entries_unlocked_by/2`). Entries without a rule (5 of
  796 in an article) cannot unlock.

  ## Rewards

  An entry's `characterTitleIdReward` is granted when it unlocks; an
  article's when its last entry does (the client's `GetCompletionTitle`).
  """

  import Bitwise

  alias BezgelorData.Lore

  @article_bit 1 <<< 31

  @type t :: %{non_neg_integer() => %{unlocked: non_neg_integer(), viewed: non_neg_integer()}}

  @type change :: %{
          article_id: non_neg_integer(),
          unlocked: non_neg_integer(),
          viewed: non_neg_integer(),
          new_entries: [non_neg_integer()],
          article_complete?: boolean(),
          titles: [non_neg_integer()]
        }

  @doc "A state from stored rows (`%{article_id, unlocked_flags, viewed_flags}`)."
  @spec new([map()]) :: t()
  def new(rows),
    do: Map.new(rows, &{&1.article_id, %{unlocked: &1.unlocked_flags, viewed: &1.viewed_flags}})

  @doc "Rows for the database."
  @spec rows(t()) :: [map()]
  def rows(state) do
    for {id, %{unlocked: u, viewed: v}} <- Enum.sort(state),
        do: %{article_id: id, unlocked_flags: u, viewed_flags: v}
  end

  @doc "The flags of an article (zero words when none are unlocked)."
  @spec flags(t(), non_neg_integer()) :: %{unlocked: non_neg_integer(), viewed: non_neg_integer()}
  def flags(state, article_id), do: Map.get(state, article_id, %{unlocked: 0, viewed: 0})

  @doc "Is the archive entry unlocked?"
  @spec entry_unlocked?(t(), non_neg_integer()) :: boolean()
  def entry_unlocked?(state, entry_id) do
    case Lore.article_of_entry(entry_id) do
      {article, bit} -> (flags(state, article).unlocked &&& 1 <<< bit) != 0
      nil -> false
    end
  end

  @doc "Ids of every unlocked entry."
  @spec unlocked_entries(t()) :: [non_neg_integer()]
  def unlocked_entries(state) do
    for {article_id, %{unlocked: u}} <- Enum.sort(state),
        %{entries: entries} <- [Lore.article(article_id)],
        {entry, i} <- Enum.with_index(entries),
        entry != 0 and (u &&& 1 <<< i) != 0,
        do: entry
  end

  # ---------------------------------------------------------------------------
  # Unlocking
  # ---------------------------------------------------------------------------

  @doc """
  Something the rules test happened (`kind`: `:achievement`, `:path_mission` or
  `:quest`, with its id): unlock the entries that name it. `{state, [change]}`.
  """
  @spec on_event(t(), :achievement | :path_mission | :quest, non_neg_integer()) ::
          {t(), [change()]}
  def on_event(state, kind, id), do: unlock(state, Lore.entries_unlocked_by(kind, id))

  @doc "Unlock archive entries (the ones already unlocked are skipped). `{state, [change]}`, one change per article."
  @spec unlock(t(), [non_neg_integer()]) :: {t(), [change()]}
  def unlock(state, entry_ids) do
    entry_ids
    |> Enum.uniq()
    |> Enum.flat_map(fn entry ->
      case Lore.article_of_entry(entry) do
        {article, bit} -> [{article, bit, entry}]
        nil -> []
      end
    end)
    |> Enum.group_by(&elem(&1, 0))
    |> Enum.sort()
    |> Enum.reduce({state, []}, fn {article_id, items}, {state, changes} ->
      before = flags(state, article_id)

      {unlocked, fresh} =
        Enum.reduce(items, {before.unlocked, []}, fn {_a, bit, entry}, {u, fresh} ->
          if (u &&& 1 <<< bit) != 0,
            do: {u, fresh},
            else: {u ||| 1 <<< bit ||| @article_bit, [entry | fresh]}
        end)

      if fresh == [] do
        {state, changes}
      else
        state = Map.put(state, article_id, %{before | unlocked: unlocked})
        {state, [change(article_id, unlocked, before.viewed, Enum.reverse(fresh)) | changes]}
      end
    end)
    |> then(fn {state, changes} -> {state, Enum.reverse(changes)} end)
  end

  defp change(article_id, unlocked, viewed, new_entries) do
    article = Lore.article(article_id)
    complete? = complete?(article, unlocked)

    entry_titles =
      for entry <- new_entries, %{characterTitleIdReward: t} <- [Lore.entry(entry)], t > 0, do: t

    article_titles =
      if (complete? and article) && article.characterTitleIdReward > 0,
        do: [article.characterTitleIdReward],
        else: []

    %{
      article_id: article_id,
      unlocked: unlocked,
      viewed: viewed,
      new_entries: new_entries,
      article_complete?: complete?,
      titles: Enum.uniq(entry_titles ++ article_titles)
    }
  end

  defp complete?(nil, _unlocked), do: false

  defp complete?(%{entries: entries}, unlocked) do
    bits = for {entry, i} <- Enum.with_index(entries), entry != 0, do: i
    bits != [] and Enum.all?(bits, &((unlocked &&& 1 <<< &1) != 0))
  end

  @doc "The player read an article (`ClientGalacticArchiveViewed`): viewed becomes unlocked. `{:ok, state, change}` or `:unchanged` / `{:error, :not_unlocked}`."
  @spec view(t(), non_neg_integer()) ::
          {:ok, t(), change()} | :unchanged | {:error, :not_unlocked}
  def view(state, article_id) do
    case Map.get(state, article_id) do
      nil ->
        {:error, :not_unlocked}

      %{unlocked: u, viewed: v} when u == v ->
        :unchanged

      %{unlocked: u} = f ->
        state = Map.put(state, article_id, %{f | viewed: u})

        {:ok, state,
         %{
           article_id: article_id,
           unlocked: u,
           viewed: u,
           new_entries: [],
           article_complete?: false,
           titles: []
         }}
    end
  end

  @doc "Forget an article (admin): `{:ok, state}` or `{:error, :not_found}`."
  @spec revoke(t(), non_neg_integer()) :: {:ok, t()} | {:error, :not_found}
  def revoke(state, article_id) do
    if Map.has_key?(state, article_id),
      do: {:ok, Map.delete(state, article_id)},
      else: {:error, :not_found}
  end

  # ---------------------------------------------------------------------------
  # Packets
  # ---------------------------------------------------------------------------

  @doc "ServerGalacticArchiveUpdate for an article's flags."
  @spec update_packet(non_neg_integer(), %{unlocked: non_neg_integer(), viewed: non_neg_integer()}) ::
          struct()
  def update_packet(article_id, %{unlocked: u, viewed: v}),
    do: %BezgelorProtocol.Packets.World.Lore.ArchiveUpdate{
      article_id: article_id,
      unlocked_flags: u,
      viewed_flags: v
    }

  @doc "One update per article (login)."
  @spec list_packets(t()) :: [struct()]
  def list_packets(state),
    do:
      if(send_to_client?(),
        do: for({id, f} <- Enum.sort(state), do: update_packet(id, f)),
        else: []
      )

  @doc """
  Whether Galactic Archive updates are sent to the client (default true). A switch
  kept ready while a client crash around achievement-driven archive unlocks
  (articles 48 and 104, 2026-10-12) is investigated: `config :bezgelor_world,
  :send_archive_updates, false` holds them back; unlocks are still saved.
  """
  @spec send_to_client?() :: boolean()
  def send_to_client?, do: Application.get_env(:bezgelor_world, :send_archive_updates, true)

  @doc "Counts for the portal: `%{articles: n, entries: n}`."
  @spec totals(t()) :: %{articles: non_neg_integer(), entries: non_neg_integer()}
  def totals(state), do: %{articles: map_size(state), entries: length(unlocked_entries(state))}
end
