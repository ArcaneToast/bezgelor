defmodule BezgelorWorld.BugReportFixtures do
  @moduledoc """
  Fixtures for the bug report tests: a player session, a quest that exists in the client data
  (with a title and objectives), and a throwaway `br` workspace.
  """

  alias BezgelorWorld.BugReport.Context
  alias BezgelorWorld.Quest.Info
  alias BezgelorWorld.Quest.MemoryStore

  @doc "A connection session for a character, shaped like `Connection.session_data`."
  def session(account, character, extra \\ %{}) do
    Map.merge(
      %{
        account_id: account.id,
        character_id: character.id,
        character_name: character.name,
        character: character,
        world_id: 426,
        zone_id: 647,
        instance_id: 1,
        entity_guid: nil,
        abilities: []
      },
      extra
    )
  end

  @doc "A quest of the client data that has a title and at least one objective: `{quest_id, title, %Info{}}`."
  def quest do
    :persistent_term.get({__MODULE__, :quest}, nil) ||
      (
        found =
          BezgelorData.Store.list(:quests)
          |> Enum.find_value(fn q ->
            with {:ok, info} <- Info.get(q.id),
                 true <- info.objectives != [],
                 title when is_binary(title) <- Context.quest_title(q.id) do
              {q.id, title, info}
            else
              _ -> nil
            end
          end)

        :persistent_term.put({__MODULE__, :quest}, found)
        found
      )
  end

  @doc "Put the fixture quest into a character's (in-memory) quest log, accepted, with `progress` on the first objective."
  def accept_quest(character_id, progress \\ 0) do
    {id, title, info} = quest()
    objectives = [progress | List.duplicate(0, length(info.objectives) - 1)]
    MemoryStore.save_quest(character_id, %{id: id, state: 1, flags: 0, objectives: objectives, reset: nil})
    {id, title, info}
  end

  @doc "True when the `br` command can be run."
  def br_available?, do: System.find_executable("br") != nil

  @doc "A fresh `br` workspace (prefix `bz`) in a temporary directory; returns its path."
  def br_workspace do
    dir = Path.join(System.tmp_dir!(), "bezgelor-br-#{System.unique_integer([:positive])}")
    File.mkdir_p!(dir)
    {_, 0} = System.cmd("br", ["init", "--prefix", "bz"], cd: dir, stderr_to_stdout: true, env: [{"RUST_LOG", "error"}])
    dir
  end
end
