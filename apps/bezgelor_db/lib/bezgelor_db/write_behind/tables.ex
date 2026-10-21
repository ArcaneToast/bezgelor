defmodule BezgelorDb.WriteBehind.Tables do
  @moduledoc """
  The write-behind tables (`BezgelorDb.WriteBehind`), owned by this process so
  they outlive any writer:

    * jobs: `ordered_set` of `{{character_id, seq}, tag, key, job}`, `seq`
      a node-wide monotonic integer, so a character's jobs sort in queue order;
    * overlay: `set` of `{{character_id, key}, token, value}`.

  The process does nothing else, so it does not crash.
  """

  use GenServer

  @jobs :bezgelor_write_behind_jobs
  @overlay :bezgelor_write_behind_overlay

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: __MODULE__)

  @impl true
  def init(_opts) do
    :ets.new(@jobs, [
      :ordered_set,
      :public,
      :named_table,
      write_concurrency: true,
      read_concurrency: true
    ])

    :ets.new(@overlay, [
      :set,
      :public,
      :named_table,
      write_concurrency: true,
      read_concurrency: true
    ])

    {:ok, nil}
  end

  # -- jobs ---------------------------------------------------------------------------

  @doc false
  def insert_job(character_id, job) do
    seq = System.unique_integer([:monotonic, :positive])
    :ets.insert(@jobs, {{character_id, seq}, job.tag, job.key, job})
    seq
  end

  @doc "The first queued job of a character: `{seq, job}` or nil."
  def first_job(character_id) do
    case :ets.next(@jobs, {character_id, 0}) do
      {^character_id, seq} = k ->
        case :ets.lookup(@jobs, k) do
          [{_, _tag, _key, job}] -> {seq, job}
          [] -> first_job(character_id)
        end

      _ ->
        nil
    end
  rescue
    ArgumentError -> nil
  end

  @doc false
  def delete_job(character_id, seq), do: :ets.delete(@jobs, {character_id, seq})

  @doc """
  Is the job at `seq` superseded: a later job of the character has the same
  `key`, with no keyless job between them?
  """
  def superseded?(_character_id, _seq, nil), do: false

  def superseded?(character_id, seq, key) do
    @jobs
    |> :ets.select([
      {{{character_id, :"$1"}, :_, :"$2", :_}, [{:>, :"$1", seq}], [{{:"$1", :"$2"}}]}
    ])
    |> Enum.sort()
    |> Enum.reduce_while(false, fn
      {_, nil}, _ -> {:halt, false}
      {_, ^key}, _ -> {:halt, true}
      _, acc -> {:cont, acc}
    end)
  end

  @doc "Any job with one of `tags` (`:all`: any job) queued or running for the character?"
  def pending?(character_id, tags) do
    :ets.select_count(@jobs, [{{{character_id, :_}, :"$1", :_, :_}, guard(tags), [true]}]) > 0
  rescue
    ArgumentError -> false
  end

  defp guard(:all), do: []
  defp guard([tag]), do: [{:"=:=", :"$1", tag}]

  defp guard(tags) when is_list(tags),
    do: [List.to_tuple([:orelse | Enum.map(tags, &{:"=:=", :"$1", &1})])]

  @doc "Characters with queued jobs."
  def characters do
    @jobs |> :ets.select([{{{:"$1", :_}, :_, :_, :_}, [], [:"$1"]}]) |> Enum.uniq()
  rescue
    ArgumentError -> []
  end

  @doc "Queued jobs of a character, or of everyone (nil)."
  def count(nil) do
    :ets.info(@jobs, :size) || 0
  end

  def count(character_id),
    do: :ets.select_count(@jobs, [{{{character_id, :_}, :_, :_, :_}, [], [true]}])

  # -- overlay --------------------------------------------------------------------------

  @doc false
  def put_overlay(character_id, key, value) do
    token = System.unique_integer([:monotonic, :positive])
    :ets.insert(@overlay, {{character_id, key}, token, value})
    token
  end

  @doc false
  def overlay(character_id, key) do
    case :ets.lookup(@overlay, {character_id, key}) do
      [{_, _token, value}] -> {:ok, value}
      [] -> :error
    end
  rescue
    ArgumentError -> :error
  end

  @doc false
  def clear_overlay(character_id, key, token) do
    :ets.select_delete(@overlay, [{{{character_id, key}, token, :_}, [], [true]}])
    :ok
  rescue
    ArgumentError -> :ok
  end
end
