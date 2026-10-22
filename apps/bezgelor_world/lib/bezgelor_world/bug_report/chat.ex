defmodule BezgelorWorld.BugReport.Chat do
  @moduledoc """
  The `/c bug` chat command: glue between the chat handler, the pure conversation
  (`BezgelorWorld.BugReport.Conversation`) and filing (`BezgelorWorld.BugReport.Reports`).

  Everyone can use it (it is not a GM command). The conversation lives in the connection's
  session data under `:bug_conversation`, so it is per player and ends with the connection.

      /c bug                 start (asks which part of the game)
      /c bug 2               answer with a number from the list shown
      /c bug <words>         answer with your own words
      /c bug yes             send the report once it is shown
      /c bug cancel          stop
      /c bug status          your recent reports and what became of them
      /c bug help            how it works

  `run/3` returns `{lines, session}`: the lines to show as system chat and the updated session.
  """

  alias BezgelorDb.BugReports
  alias BezgelorWorld.BugReport.{Categories, Context, Conversation, Reports}

  require Logger

  @key :bug_conversation
  @pending :bug_pending_report

  @help [
    "Found a problem? Type /c bug and I will ask a few short questions.",
    "Answer with /c bug 2 (a number from the list) or /c bug <your words>.",
    "/c bug cancel stops. /c bug status shows your earlier reports.",
    "The developers read what you send. You can also use the Report a Bug window in the Interface menu."
  ]

  @doc """
  Run `/c bug <text>` for the player with connection `session`. `opts` (tests): `:clock` (a
  millisecond clock), `:offers` (replaces the quests/abilities/target functions the conversation
  offers), `:report` (options for `Reports.file/3`).
  """
  @spec run(String.t(), map(), keyword()) :: {[String.t()], map()}
  def run(text, session, opts \\ []) do
    text = String.trim(text)

    case String.downcase(text) do
      "help" -> {@help, session}
      "?" -> {@help, session}
      status when status in ["status", "list", "mine"] -> {status_lines(session), session}
      _ -> converse(text, session, opts)
    end
  end

  defp converse(text, session, opts) do
    now = Keyword.get_lazy(opts, :clock, fn -> System.monotonic_time(:millisecond) end)
    conv = session[@key]
    word = String.downcase(text)
    starting? = conv == nil and word not in ["cancel", "stop", "yes", "y", "send"]
    wait = if starting?, do: wait_seconds(session, opts), else: 0

    cond do
      # A report the limit refused earlier is kept; `/c bug yes` sends it once allowed.
      conv == nil and word in ["yes", "y", "send"] and session[@pending] != nil ->
        event({:submit, session[@pending]}, Map.delete(session, @pending), opts)

      conv == nil and word in ["cancel", "stop"] and session[@pending] != nil ->
        {["Okay, the kept report was dropped."], Map.delete(session, @pending)}

      # Check the limit before asking anything, so nobody types a report for nothing.
      starting? and wait > 0 ->
        {["You can send another report #{in_time(wait)}. Please try again then."], session}

      true ->
        talk(text, conv, session, opts, now)
    end
  end

  defp talk(text, conv, session, opts, now) do

    {conv, lines, events} = Conversation.handle(conv, text, ctx(session, opts), now)
    session = put_conversation(session, conv)

    Enum.reduce(events, {lines, session}, fn event, {lines, session} ->
      {more, session} = event(event, session, opts)
      {lines ++ more, session}
    end)
  end

  defp event({:submit, draft}, session, opts) do
    attrs = Map.merge(draft, %{source: "chat"})

    case Reports.file(session, attrs, Keyword.get(opts, :report, [])) do
      {:ok, report} ->
        {["Thank you! Your report (number #{report.id}) was sent to the developers.",
          "We will send you a mail when we have looked at it. /c bug status shows where it stands."], session}

      {:error, reason} when reason in [:too_soon, :rate_limited] ->
        wait = wait_seconds(session, opts)

        {["Your report is kept. You can send it #{in_time(wait)}: type /c bug yes then (/c bug cancel drops it)."],
         Map.put(session, @pending, draft)}

      {:error, reason} ->
        {[refusal(reason)], session}
    end
  end

  defp event({:cancelled, reason, step}, session, _opts) do
    Bezgelor.Events.emit(:bug_cancelled, %{
      character_id: session[:character_id],
      account_id: session[:account_id],
      reason: reason,
      step: step
    })

    {[], session}
  end

  defp wait_seconds(session, opts) do
    case session[:account_id] do
      id when is_integer(id) ->
        now = opts |> Keyword.get(:report, []) |> Keyword.get(:now, DateTime.utc_now())
        Reports.retry_after(id, now)

      _ ->
        0
    end
  end

  defp in_time(s) when s <= 1, do: "in a moment"
  defp in_time(s) when s < 60, do: "in #{s} seconds"
  defp in_time(s) when s < 120, do: "in about a minute"
  defp in_time(s), do: "in about #{div(s + 59, 60)} minutes"

  @doc "The plain-language line for a refused report."
  @spec refusal(atom()) :: String.t()
  def refusal(:too_soon), do: "Please wait a little before sending another report."

  def refusal(:rate_limited) do
    "You have sent a few reports already. Please try again later (up to #{Reports.limits().max_per_hour} an hour)."
  end

  def refusal(:empty), do: "Please write a few words about what happened, then send it again."
  def refusal(:too_long), do: "That is too long. Please keep it under #{Conversation.max_description()} letters."
  def refusal(_), do: "Sorry, your report could not be saved. Please try again in a moment."

  @doc "System chat packets (`{:server_chat, binary}`) for lines of text."
  @spec packets([String.t()]) :: [{atom(), binary()}]
  def packets(lines) do
    for line <- lines do
      {:ok, writer} = BezgelorProtocol.Packets.World.Chat.ServerChat.write(BezgelorProtocol.Packets.World.Chat.ServerChat.system(line), BezgelorProtocol.PacketWriter.new())
      {:server_chat, BezgelorProtocol.PacketWriter.to_binary(writer)}
    end
  end

  # What the conversation may offer, read only when a step needs it.
  defp ctx(session, opts) do
    case Keyword.get(opts, :offers) do
      nil ->
        %{
          quests: fn -> Context.current_quests(session[:character_id]) end,
          abilities: fn -> Context.recent_abilities(session[:character_id]) end,
          target: fn -> Context.current_target(session) end
        }

      ctx ->
        ctx
    end
  end

  defp put_conversation(session, nil), do: Map.delete(session, @key)
  defp put_conversation(session, conv), do: Map.put(session, @key, conv)

  # -- status -----------------------------------------------------------------------------

  @doc "The lines `/c bug status` shows: the player's latest reports and their state."
  @spec status_lines(map()) :: [String.t()]
  def status_lines(session) do
    case session[:account_id] do
      id when is_integer(id) ->
        case recent(session) do
          [] ->
            ["You have not sent any reports yet. Type /c bug to send one."]

          reports ->
            ["Your latest reports:"] ++
              for r <- reports, do: "#{r.id}. #{r.summary}: #{r.status_text}"
        end

      _ ->
        ["You have not sent any reports yet."]
    end
  end

  @doc """
  The player's latest reports, newest first, as `/c bug status` lists them (shared with the Field
  Kit): `[%{id, summary, status, status_text, filed_at}]`.
  """
  @spec recent(map(), pos_integer()) :: [map()]
  def recent(session, limit \\ 5) do
    case session[:account_id] do
      id when is_integer(id) ->
        for r <- BugReports.list_for_account(id, limit) do
          %{
            id: r.id,
            summary: summary(r),
            status: r.status,
            status_text: status_text(r.status),
            filed_at: r.inserted_at
          }
        end

      _ ->
        []
    end
  end

  @doc "A report's one-line summary: its quest's title, else its area."
  @spec summary(BezgelorDb.Schema.BugReport.t()) :: String.t()
  def summary(report) do
    title = report.context |> get_in(["quest", "title"])
    if title, do: "Quest #{title}", else: Categories.area_label(report.area)
  end

  @doc "A status in plain words."
  defdelegate status_text(status), to: BezgelorDb.Schema.BugReport
end
