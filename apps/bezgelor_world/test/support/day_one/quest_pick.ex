defmodule BezgelorWorld.DayOne.QuestPick do
  @moduledoc """
  Which quest the bot takes next, among the ones it may accept (`Bot.accept_candidate/2`).

  A whole run starts at level 3 and goes up the world's quest chain, so it takes the lowest-level quest
  first, wherever it is: the lower quests are the ones it has not done yet and the chain needs them. A
  scenario start (`DAY_ONE_START_AT`, a segment of a lane) is a character set to level N at a place, who has
  done none of them. Taken lowest-level first, a level 12 segment walked thousands of metres to the
  level 1 to 6 starter quests of another zone, and spent 19 minutes on them without a level (they give next
  to no experience at its level; a packed round, 2026-10-28). A scenario start therefore takes the
  quests of its own level first, the nearest first, and the trivial ones (more than `trivial_gap/0` levels below
  the character) only when no other quest is left.
  """

  # A quest this many levels or more below the character is trivial for it.
  @trivial_gap 3

  @doc "The levels below the character at which a quest counts as trivial."
  def trivial_gap, do: @trivial_gap

  @doc """
  The sort key of a candidate quest: lower sorts first. `quest_level` is the quest's level, `distance` the
  distance to its nearest giver, `level` the character's, `scenario?` whether it started at a place and level.
  """
  @spec sort_key(integer(), number(), integer(), boolean()) :: tuple()
  def sort_key(quest_level, distance, _level, false), do: {quest_level, distance}

  def sort_key(quest_level, distance, level, true),
    do: {if(quest_level <= level - @trivial_gap, do: 1, else: 0), distance}
end
