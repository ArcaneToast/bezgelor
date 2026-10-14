defmodule BezgelorWorld.PlayerCommands do
  @moduledoc """
  The chat commands every player can use (not GM commands), in one place for the chat handler
  (`BezgelorWorld.Handler.ClientChatHandler`). Each has its own module and design notes in
  docs/design/player-commands.md:

  | command | module |
  |---|---|
  | `/c bug` | `BezgelorWorld.BugReport.Chat` (docs/design/bug-reports.md) |
  | `/c remember` | `BezgelorWorld.Memory.Chat` |
  | `/c stuck` | `BezgelorWorld.Stuck.Chat` |
  | `/c why` | `BezgelorWorld.Why.Chat` |
  | `/c progress` | `BezgelorWorld.Guess.Chat` |

  `verbs/0` is the list the chat handler uses to leave them out of the `gm.command` event.
  `/c guess` and `/c wip` are silent aliases of `/c progress`.
  """

  alias BezgelorWorld.BugReport.Activity
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  @verbs ~w(bug remember stuck why progress guess wip)

  @doc "The verbs of the commands for everyone."
  @spec verbs() :: [String.t()]
  def verbs, do: @verbs

  @doc """
  The zone's snapshot of the player (`BezgelorWorld.Zone.CommandHooks.snapshot/3`), with the
  target as this connection knows it. `{:error, :not_in_world}` outside the world. `opts`
  (tests): `:zone`, a module with `command_snapshot/3`.
  """
  @spec snapshot(map(), keyword()) :: {:ok, map()} | {:error, :not_in_world}
  def snapshot(session, opts \\ []) do
    with guid when is_integer(guid) <- session[:entity_guid],
         world_id when not is_nil(world_id) <- session[:world_id],
         true <- Map.get(session, :in_world, false) do
      target_guid = Activity.get(session[:character_id]).target_guid
      Keyword.get(opts, :zone, ZoneInstance).command_snapshot({world_id, session[:instance_id] || 1}, guid, target_guid)
    else
      _ -> {:error, :not_in_world}
    end
  end

  @doc "System chat packets (`{:server_chat, binary}`) for lines of text."
  @spec packets([String.t()]) :: [{atom(), binary()}]
  def packets(lines), do: BezgelorWorld.BugReport.Chat.packets(lines)
end
