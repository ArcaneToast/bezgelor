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
      /c bug status          your recent reports and what became of them (also /c bug list)
      /c bug confirm <n>     a fixed report: it works now (closes it, with thanks)
      /c bug reopen <n> <words>  a fixed report: it still happens (reopens it with your words)
      /c bug retest          the retest queue: your fixed reports to check; for testers also
                             the beads marked for a retest, with the quest setup for each
      /c bug help            how it works

  The retest queue is `BezgelorWorld.BugReport.Retest`.

  `run/3` returns `{lines, session}`: the lines to show as system chat and the updated session.
  """

  alias BezgelorDb.BugReports
  alias BezgelorWorld.BugReport.{Categories, Context, Conversation, Reports, Retest}

  require Logger

  @key :bug_conversation
  @pending :bug_pending_report

  @help [
    "Found a problem? Type /c bug and I will ask a few short questions.",
    "Answer with /c bug 2 (a number from the list) or /c bug <your words>.",
    "/c bug cancel stops. /c bug list shows your earlier reports; /c bug confirm <n> or /c bug reopen <n> <words> answers a fix.",
    "The developers read what you send. You can also use the Report a Bug window in the Interface menu."
  ]

  @doc """
  Run `/c bug <text>` for the player with connection `session`. `opts` (tests): `:clock` (a
  millisecond clock), `:offers` (replaces the quests/abilities/target functions the conversation
  offers), `:report` (options for `Reports.file/3`), `:retest` (options for
  `BezgelorWorld.BugReport.Retest`), `:tester?` (whether the account may run quest setups; else
  the permission check decides).
  """
  @spec run(String.t(), map(), keyword()) :: {[String.t()], map()}
  def run(text, session, opts \\ []) do
    text = String.trim(text)

    case String.split(text, ~r/\s+/, parts: 3) |> Enum.map(&String.downcase/1) do
      [word] when word in ["help", "?"] -> {@help, session}
      [word] when word in ["status", "list", "mine"] -> {status_lines(session, opts), session}
      ["confirm" | rest] -> {confirm(rest, session, opts), session}
      ["reopen" | _] -> {reopen(text, session, opts), session}
      ["retest"] -> {retest_lines(session, tester?(session, opts), opts), session}
      _ -> converse(text, session, opts)
    end
  end

  # -- the player's check of a fix ----------------------------------------------------------

  defp confirm([n], session, opts) do
    case Integer.parse(n) do
      {id, ""} ->
        case Retest.confirm(session, id, Keyword.get(opts, :retest, [])) do
          {:ok, _} ->
            ["Thank you for checking! Report #{id} is closed; we will send you a short thank-you mail."]

          {:error, reason} ->
            [Retest.refusal(reason)]
        end

      _ ->
        ["Usage: /c bug confirm <report number> (/c bug list shows the numbers)."]
    end
  end

  defp confirm(_, _session, _opts),
    do: ["Usage: /c bug confirm <report number> (/c bug list shows the numbers)."]

  defp reopen(text, session, opts) do
    case Regex.run(~r/^\S+\s+(\d+)\s*(.*)$/s, text) do
      [_, id, note] ->
        case Retest.reopen(session, String.to_integer(id), note, Keyword.get(opts, :retest, [])) do
          {:ok, _} ->
            ["Thank you. Report #{id} is reopened with your words; the developers will look at it again."]

          {:error, reason} ->
            [Retest.refusal(reason)]
        end

      _ ->
        ["Usage: /c bug reopen <report number> <what still happens>."]
    end
  end

  # Testers: the accounts that may run a quest setup (the same check as the typed command).
  defp tester?(session, opts) do
    Keyword.get_lazy(opts, :tester?, fn ->
      match?(
        {granted, _} when granted in [:granted, :switch],
        BezgelorWorld.Handler.ClientChatHandler.access(["quest", "setup"], %{session_data: session})
      )
    end)
  end

  @doc """
  The lines `/c bug retest` shows: the account's fixed reports to check and, for testers, the
  beads marked for a retest with the quest setup that gets them there.
  """
  @spec retest_lines(map(), boolean(), keyword()) :: [String.t()]
  def retest_lines(session, tester?, opts \\ []) do
    case Retest.queue(session, tester?, Keyword.get(opts, :retest, [])) do
      [] ->
        ["Nothing waits for a retest."]

      entries ->
        ["To check:"] ++
          Enum.flat_map(entries, fn e ->
            head =
              if e.kind == "report",
                do: "#{e.report_id}. #{e.about}: #{e.status_text}",
                else: "#{e.about}: #{e.status_text}"

            note = if e.note, do: ["   #{e.note}"], else: []

            hint =
              cond do
                e.kind == "report" and e.state == "check" ->
                  ["   /c bug confirm #{e.report_id}, or /c bug reopen #{e.report_id} <what happens>"]

                true ->
                  []
              end

            setup = if e.setup, do: ["   Set up: #{e.setup}"], else: []
            [head] ++ note ++ hint ++ setup
          end)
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
    attrs = draft |> Map.merge(%{source: "chat"}) |> Map.merge(why_context(draft, session))

    case Reports.file(session, attrs, Keyword.get(opts, :report, [])) do
      {:ok, report} ->
        {["Thank you! Your report (number #{report.id}) was sent to the developers.",
          "We will send you a mail when we have looked at it. /c bug status shows where it stands."],
         Map.delete(session, BezgelorWorld.Why.Chat.quest_key())}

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

  # A report about the quest the player last asked `/c why quest` about carries that step and
  # answer (the Field Kit's tracker entries send the same).
  defp why_context(draft, session) do
    case session[BezgelorWorld.Why.Chat.quest_key()] do
      %{quest_id: id} = why when id == draft.quest_id and is_integer(id) ->
        %{origin: "why", objective: why.objective, why: why.why}

      _ ->
        %{}
    end
  end

  # The quest the player last asked `/c why quest` about comes first, then the tracked ones.
  defp with_why_quest(quests, session) do
    case session[BezgelorWorld.Why.Chat.quest_key()] do
      %{quest_id: id} when is_integer(id) ->
        {asked, rest} = Enum.split_with(quests, &(&1.id == id))

        asked =
          case {asked, Context.quest_title(id)} do
            {[q | _], _} -> [q]
            {[], nil} -> []
            {[], title} -> [%{id: id, title: title, tracked: false}]
          end

        asked ++ rest

      _ ->
        quests
    end
  end

  # What the conversation may offer, read only when a step needs it.
  defp ctx(session, opts) do
    case Keyword.get(opts, :offers) do
      nil ->
        %{
          quests: fn -> session[:character_id] |> Context.current_quests() |> with_why_quest(session) end,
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

  @doc """
  The lines `/c bug status` (and `/c bug list`) shows: the player's latest reports and their
  state; a fixed report waiting for the player's check says how to answer it.
  """
  @spec status_lines(map(), keyword()) :: [String.t()]
  def status_lines(session, opts \\ []) do
    case session[:account_id] do
      id when is_integer(id) ->
        case recent(session, 5, opts) do
          [] ->
            ["You have not sent any reports yet. Type /c bug to send one."]

          reports ->
            ["Your latest reports:"] ++
              Enum.flat_map(reports, fn r ->
                line = "#{r.id}. #{r.summary}: #{r.status_text}"

                if r.retest == "check",
                  do: [
                    line,
                    "   Works now? /c bug confirm #{r.id}. Still broken? /c bug reopen #{r.id} <what happens>"
                  ],
                  else: [line]
              end)
        end

      _ ->
        ["You have not sent any reports yet."]
    end
  end

  @doc """
  The player's latest reports, newest first, as `/c bug status` lists them (shared with the Field
  Kit): `[%{id, summary, quest_id, status, status_text, retest, filed_at}]`; `retest` is the
  report's place in the retest queue (`BezgelorWorld.BugReport.Retest.state/2`: "check",
  "awaiting_deploy", "works", "reopened") or nil.
  """
  @spec recent(map(), pos_integer(), keyword()) :: [map()]
  def recent(session, limit \\ 5, opts \\ []) do
    retest = Keyword.get(opts, :retest, [])

    case session[:account_id] do
      id when is_integer(id) ->
        for r <- BugReports.list_for_account(id, limit) do
          state = Retest.state(r, retest)

          %{
            id: r.id,
            summary: summary(r),
            quest_id: r.quest_id,
            status: r.status,
            status_text: Retest.status_text(r, retest),
            retest: state && Atom.to_string(state),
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
