defmodule Mix.Tasks.Bezgelor.Memories do
  @shortdoc "List unreviewed player memories (/c remember) by creature, quest and zone, flagging labelled guesses"

  @moduledoc """
  Lists the memories players recorded with `/c remember` that nobody has reviewed, grouped by
  creature, by quest and by zone, and flags those that touch a labelled guess in
  `docs/community/wildstar-delta.md` (`BezgelorWorld.Memory.Triage`,
  docs/design/player-commands.md). A memory is a lead for the ground-truth workflow, not a
  fact. The task decides nothing; it reads the database and changes nothing.

      mix bezgelor.memories [--all] [--limit N] [--delta PATH]

  * `--all` - every memory, not only the unreviewed ones
  * `--limit N` - at most N memories (default 500)
  * `--delta PATH` - the delta document (default `docs/community/wildstar-delta.md`)

  Staff mark a memory reviewed, used or dismissed in the admin portal (`/admin/memories`).
  """
  use Mix.Task

  alias BezgelorDb.PlayerMemories
  alias BezgelorWorld.Memory.Triage

  @impl true
  def run(args) do
    {opts, _, _} = OptionParser.parse(args, strict: [all: :boolean, limit: :integer, delta: :string])

    Mix.Task.run("app.config")
    {:ok, _} = Application.ensure_all_started(:bezgelor_db)
    {:ok, _} = Application.ensure_all_started(:bezgelor_data)

    limit = opts[:limit] || 500
    memories = if opts[:all], do: PlayerMemories.list(limit: limit), else: PlayerMemories.unreviewed(limit)
    index = if opts[:delta], do: Triage.guess_index(opts[:delta]), else: Triage.guess_index()
    Mix.shell().info(Triage.render(memories, index))
  end
end
