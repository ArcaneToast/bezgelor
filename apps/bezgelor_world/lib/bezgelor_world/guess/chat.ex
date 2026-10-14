defmodule BezgelorWorld.Guess.Chat do
  @moduledoc """
  The `/c progress` chat command: glue between the chat handler, the zone's snapshot of the player
  (`BezgelorWorld.PlayerCommands.snapshot/2`) and the answer (`BezgelorWorld.Guess`). Everyone
  can use it. `/c guess` and `/c wip` are silent aliases.
  """

  alias BezgelorWorld.{Guess, PlayerCommands}

  require Logger

  @doc """
  Run `/c progress <text>`. Returns the lines. `opts` (tests): `:snapshot` replaces the zone call.
  """
  @spec run(String.t(), map(), keyword()) :: [String.t()]
  def run(text, session, opts \\ []) do
    if String.downcase(String.trim(text)) in ["help", "?"] do
      Guess.help()
    else
      case Keyword.get_lazy(opts, :snapshot, fn -> PlayerCommands.snapshot(session) end) do
        {:ok, snap} ->
          {lines, meta} = Guess.lines(snap)
          Logger.info("[Guess] character #{session[:character_id]} asked: level #{inspect(meta.level)} (#{meta.scope}), #{meta.guesses} guess(es) listed")

          Bezgelor.Events.emit(:guess_asked, %{
            character_id: session[:character_id],
            level: meta.level,
            scope: meta.scope,
            guesses: meta.guesses
          })

          lines

        {:error, _} ->
          ["You can only use /c progress in the world."]
      end
    end
  end
end
