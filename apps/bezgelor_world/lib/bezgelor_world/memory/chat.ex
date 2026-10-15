defmodule BezgelorWorld.Memory.Chat do
  @moduledoc """
  The `/c remember` chat command: glue between the chat handler, the pure state machine
  (`BezgelorWorld.Memory.Conversation`) and recording (`BezgelorWorld.Memory.Records`).

  Everyone can use it (it is not a GM command). The state, a picked quest, lives in the
  connection's session data under `:memory_conversation`.

      /c remember                    what it is for and how to use it
      /c remember <what you recall>  record a memory
      /c remember quest              list your quests; then /c remember quest 2 picks one
      /c remember help               the same as plain /c remember

  `run/3` returns `{lines, session}`: the lines to show as system chat and the updated session.
  """

  alias BezgelorWorld.BugReport.Context
  alias BezgelorWorld.Memory.{Conversation, Records}

  @key :memory_conversation

  @doc """
  Run `/c remember <text>` for the player with connection `session`. `opts` (tests): `:clock`
  (a millisecond clock), `:offers` (replaces the quests function), `:record` (options for
  `Records.record/3`).
  """
  @spec run(String.t(), map(), keyword()) :: {[String.t()], map()}
  def run(text, session, opts \\ []) do
    text = String.trim(text)

    if String.downcase(text) in ["help", "?"] do
      {Conversation.help(), session}
    else
      converse(text, session, opts)
    end
  end

  defp converse(text, session, opts) do
    now = Keyword.get_lazy(opts, :clock, fn -> System.monotonic_time(:millisecond) end)
    {conv, lines, events} = Conversation.handle(session[@key], text, ctx(session, opts), now)
    session = put_conversation(session, conv)

    Enum.reduce(events, {lines, session}, fn {:submit, draft}, {lines, session} ->
      case Records.record(session, draft, Keyword.get(opts, :record, [])) do
        {:ok, memory} ->
          {lines ++ thanks(memory), session}

        {:error, reason} ->
          # The picked quest stays, so the player can try the same memory again.
          {lines ++ [refusal(reason)], put_conversation(session, conv_with_quest(draft, now))}
      end
    end)
  end

  defp conv_with_quest(%{quest_id: nil}, _now), do: nil
  defp conv_with_quest(%{quest_id: id}, now), do: %Conversation{step: :picked, quest_id: id, at: now}

  defp thanks(memory) do
    place =
      cond do
        memory.encounter_name -> " I noted that you were near #{memory.encounter_name}."
        memory.target_name -> " I noted that you had #{memory.target_name} targeted."
        true -> ""
      end

    [
      "Thank you! Your memory (number #{memory.id}) is saved.#{place}",
      "It will be checked against other sources before anything changes."
    ]
  end

  @doc "The plain-language line for a refused memory."
  @spec refusal(atom()) :: String.t()
  def refusal(:too_soon), do: "Please wait a little before sending another memory."

  def refusal(:rate_limited),
    do: "You have sent a good many memories already. Please try again later (up to #{Records.limits().max_per_hour} an hour)."

  def refusal(:empty), do: "Tell me what you remember: /c remember <your words>."
  def refusal(:too_long), do: "That is too long. Please keep it under #{Conversation.max_text()} letters."
  def refusal(_), do: "Sorry, your memory could not be saved. Please try again in a moment."

  defp ctx(session, opts) do
    case Keyword.get(opts, :offers) do
      nil -> %{quests: fn -> Context.current_quests(session[:character_id]) end}
      ctx -> ctx
    end
  end

  defp put_conversation(session, nil), do: Map.delete(session, @key)
  defp put_conversation(session, conv), do: Map.put(session, @key, conv)
end
