defmodule BezgelorWorld.Tutorials do
  @moduledoc """
  Sending tutorial popups: the small surface the zone scripting layer (F3)
  calls, not a scripting system.

      Tutorials.send_tutorial(character_id, 111)   # show this popup now
      Tutorials.reset(character_id, :all)          # send zone tutorials again

  Zone welcome tutorials are sent by the progress engine when the client
  reports a zone change (`BezgelorWorld.Lore.Tutorials`); this is for
  everything else a script or an admin wants to show (a quest step, a level
  milestone, a class tutorial). The packet is ServerTutorial (0x0179): the
  client queues the popup unless the player has already viewed it. What a
  player has viewed lives in the client (`Tutorials.xml`), not here.

  Tutorial ids are Tutorial.tbl rows; `BezgelorData.Lore.tutorials/0` lists
  them (category 29 zone welcomes; 0 general; 1 beginner/quests; 2 combat;
  8-11 the paths; 28 tradeskills; 30 class resources).
  """

  alias BezgelorWorld.Progress

  @doc "Show tutorial `id` to a character now (also if the server sent it before). Online characters only get the popup."
  @spec send_tutorial(integer(), non_neg_integer()) :: :ok | {:error, term()}
  def send_tutorial(character_id, id), do: Progress.command(character_id, {:send_tutorial, id})

  @doc "Forget the tutorials sent to a character (one id, or `:all`), so zone tutorials are sent again."
  @spec reset(integer(), non_neg_integer() | :all) :: :ok | {:error, term()}
  def reset(character_id, which), do: Progress.command(character_id, {:reset_tutorials, which})
end
