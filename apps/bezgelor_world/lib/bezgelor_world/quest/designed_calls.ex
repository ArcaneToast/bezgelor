defmodule BezgelorWorld.Quest.DesignedCalls do
  @moduledoc """
  Communicator calls that our client's CommunicatorMessages lacks and the server rings itself
  (`apps/bezgelor_data/priv/data/designed_calls.json`, a designed value with its basis).

  The client can only ring calls it has a row for, and the server cannot make it play one
  (ServerCommunicatorMessage names a row id). What a call does for a quest with Quest2 flag 0x400 is
  make it Mentioned, which the server can do directly: ServerQuestStateChange to Mentioned, stored like
  any Mentioned quest, so the giver offers it and a relog's ServerQuestInit carries it
  (`BezgelorWorld.Zone.PlayerQuests.designed_calls/1`). A record has the fields of a CommunicatorMessages
  row and meets the player's conditions the same way (`Communicator.meets?/2`). A missing file means no
  designed calls.
  """

  require Logger

  @file_name "designed_calls.json"

  @doc "The records, as rows `Communicator.meets?/2` reads."
  @spec all() :: [map()]
  def all do
    case :persistent_term.get({__MODULE__, :all}, nil) do
      nil ->
        loaded = load()
        :persistent_term.put({__MODULE__, :all}, loaded)
        loaded

      loaded ->
        loaded
    end
  end

  @doc false
  def parse(%{"calls" => calls}) do
    keys = ~w(questIdDelivered worldZoneId worldId minLevel maxLevel factionId raceId classId
              quest00 state00 quest01 state01 quest02 state02 prerequisiteId)a

    for c <- calls do
      row = for k <- keys, v = c[Atom.to_string(k)], is_integer(v), into: %{}, do: {k, v}
      Map.put(row, :id, c["id"])
    end
  end

  def parse(_), do: []

  defp load do
    path = Path.join(:code.priv_dir(:bezgelor_data), "data/" <> @file_name)

    with {:ok, body} <- File.read(path),
         {:ok, json} <- Jason.decode(body) do
      calls = parse(json)
      Logger.info("[Quest] #{length(calls)} designed communicator calls")
      calls
    else
      error ->
        Logger.warning("[Quest] No designed calls (#{path}): #{inspect(error)}")
        []
    end
  end
end
