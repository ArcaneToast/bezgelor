defmodule BezgelorWorld.Memory.Conversation do
  @moduledoc """
  The `/c remember` chat command as a pure state machine (docs/design/player-commands.md), the
  small sibling of `BezgelorWorld.BugReport.Conversation`.

  A veteran types `/c remember <what they remember>` and it is recorded at once. The only thing
  that can be in progress is the quest the memory is about:

      /c remember quest         lists the player's quests
      /c remember quest 2       picks quest 2 of that list (`/c remember quest 0` or `none` drops it)
      /c remember <words>       records the memory (with the picked quest, if any)

  The picked quest stays for #{div(600_000, 60_000)} minutes (`ttl_ms/0`), is used by the next memory and is
  then forgotten. `handle/4` takes the text after `/c remember` and returns
  `{conversation_or_nil, lines, events}`; the only event is `{:submit, draft}` with
  `%{text, quest_id}`.

  What the conversation can offer comes from `ctx`: `%{quests: fn -> [%{id, title}] end}`,
  evaluated only when needed.
  """

  @ttl_ms 600_000
  @max_text 500

  defstruct step: :picked, quest_id: nil, quest_title: nil, options: [], at: 0

  @type t :: %__MODULE__{}
  @type event :: {:submit, %{text: String.t(), quest_id: integer() | nil}}

  @doc "Milliseconds a picked quest (or an open quest list) stays."
  def ttl_ms, do: @ttl_ms

  @doc "The longest memory (as a bug report's text)."
  def max_text, do: @max_text

  @doc "The lines `/c remember` and `/c remember help` show."
  @spec help() :: [String.t()]
  def help do
    [
      "Played WildStar? Tell us how something worked: /c remember <what you remember>.",
      "For example: /c remember Stormtalon's lightning came about every 30 seconds.",
      "Stand near it or target it first, and I note where you are. For a quest, type /c remember quest first.",
      "It is kept as a lead and checked against other sources; nothing changes because of one memory."
    ]
  end

  @doc """
  Handle `input` (the text after `/c remember`) for a player whose state is `conv` (nil when none).
  `now` is a millisecond clock.
  """
  @spec handle(t() | nil, String.t(), map(), integer()) :: {t() | nil, [String.t()], [event()]}
  def handle(conv, input, ctx, now) do
    conv = if expired?(conv, now), do: nil, else: conv
    input = clean(input)

    cond do
      input == "" -> {conv, help(), []}
      downcase(input) in ["cancel", "stop"] -> cancel(conv)
      downcase(input) == "quest" -> list_quests(conv, ctx, now)
      match = quest_command(input) -> pick(conv, match, now)
      true -> submit(conv, input)
    end
  end

  defp expired?(nil, _now), do: false
  defp expired?(%__MODULE__{at: at}, now), do: now - at > @ttl_ms

  defp cancel(nil), do: {nil, ["There is nothing to cancel."], []}
  defp cancel(_), do: {nil, ["Okay, I dropped the quest. Type /c remember <what you remember> whenever you like."], []}

  defp list_quests(conv, ctx, now) do
    case safe(ctx[:quests], []) do
      [] ->
        {conv, ["You have no quests right now. Type /c remember <what you remember> without a quest."], []}

      quests ->
        quests = Enum.take(quests, 15)

        lines =
          ["Which quest is it about? Reply with /c remember quest and a number:"] ++
            (quests |> Enum.with_index(1) |> Enum.map(fn {q, i} -> "#{i}. #{q.title}" end)) ++
            ["0. None of these"]

        {%__MODULE__{step: :listed, options: quests, at: now, quest_id: conv && conv.quest_id, quest_title: conv && conv.quest_title}, lines, []}
    end
  end

  # `quest 2`, `quest 0`, `quest none`
  defp quest_command(input) do
    case Regex.run(~r/^quest\s+(\d+|none)$/i, input) do
      [_, "none"] -> 0
      [_, n] -> String.to_integer(n)
      _ -> nil
    end
  end

  defp pick(nil, _number, _now), do: {nil, ["Type /c remember quest first to see your quests."], []}

  defp pick(%__MODULE__{step: :picked} = conv, _number, _now),
    do: {conv, ["Type /c remember quest first to see your quests."], []}

  defp pick(%__MODULE__{}, 0, _now),
    do: {nil, ["Okay, no quest. Now type /c remember <what you remember>."], []}

  defp pick(%__MODULE__{options: options} = conv, number, now) do
    case Enum.at(options, number - 1) do
      nil ->
        {conv, ["There is no number #{number} in the list. Try again, or /c remember quest 0 for none."], []}

      %{id: id, title: title} ->
        {%{conv | step: :picked, quest_id: id, quest_title: title, options: [], at: now},
         ["Okay, it is about \"#{title}\". Now type /c remember <what you remember>."], []}
    end
  end

  defp submit(conv, input) do
    if String.length(input) > @max_text do
      {conv, ["That is too long. Please keep it under #{@max_text} letters (it is #{String.length(input)})."], []}
    else
      draft = %{text: input, quest_id: conv && conv.quest_id}
      {nil, [], [{:submit, draft}]}
    end
  end

  defp clean(input) do
    input
    |> to_string()
    |> String.replace(~r/[\x00-\x1F\x7F]/u, " ")
    |> String.replace(~r/\s+/u, " ")
    |> String.trim()
  end

  defp downcase(s), do: String.downcase(s)

  defp safe(nil, default), do: default

  defp safe(fun, default) when is_function(fun, 0) do
    fun.()
  rescue
    _ -> default
  catch
    :exit, _ -> default
  end
end
