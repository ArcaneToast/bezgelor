defmodule BezgelorWorld.Why.QuestChatTest do
  @moduledoc """
  The typed side of "Why isn't this working?" for quests and of the known issues: `/c why quest
  [id] [step] [details]`, `/c known [id]`, and `/c bug` preloaded from the last `/c why quest`
  (the quest first, its step and answer in the report's context). Known issues come from
  `tracker_issues` only, with the GM workaround for those who may change quests
  (docs/design/bug-reports.md, docs/design/player-commands.md).
  """
  use BezgelorDb.DataCase, async: false

  import BezgelorWorld.BugReportFixtures
  import BezgelorWorld.WhyFixtures, only: [snap: 1, log: 1]

  alias BezgelorDb.BugReports
  alias BezgelorWorld.BugReport.{Chat, KnownIssues}
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Why.Chat, as: WhyChat

  setup do
    previous = Application.get_env(:bezgelor_world, :bug_reports)
    Application.put_env(:bezgelor_world, :bug_reports, min_gap_s: 0, max_per_hour: 20)
    on_exit(fn -> Application.put_env(:bezgelor_world, :bug_reports, previous || []) end)

    {account, character} = account_with_character()
    {quest_id, title, info} = quest()

    {:ok,
     account: account,
     character: character,
     session: session(account, character),
     quest_id: quest_id,
     title: title,
     info: info}
  end

  # The zone's snapshot for the player, with the quest in progress (or `log`).
  defp opts(ctx, extra \\ []) do
    the_log = Keyword.get(extra, :log, log([{ctx.quest_id, 1, 0}]))

    [
      snapshot: fn _ids -> {:ok, snap(%{log: the_log})} end,
      creatures: fn _ -> [] end,
      spawn_worlds: fn _ -> %{} end,
      tester?: Keyword.get(extra, :tester?, false)
    ]
  end

  defp known!(rows) do
    rows =
      for {bead, attrs} <- rows,
          do:
            Map.merge(%{bead_id: bead, bead_status: "open", synced_at: DateTime.utc_now()}, attrs)

    {:ok, _} = BugReports.replace_tracker_issues(rows)
  end

  describe "/c why quest" do
    test "a quest and step by number answers in words, and remembers it for /c bug", ctx do
      {lines, session} = WhyChat.run("quest #{ctx.quest_id} 1", ctx.session, opts(ctx))

      assert hd(lines) =~ "About step 1 of '#{ctx.title}'"
      assert List.last(lines) == "Type /c bug to report a problem with it."
      refute Enum.any?(lines, &(&1 == "Details:"))
      assert %{quest_id: id, objective: 0, why: [_ | _]} = session[WhyChat.quest_key()]
      assert id == ctx.quest_id
    end

    test "with no quest named it explains the tracked quest; with none in progress it says so",
         ctx do
      tracked = %{id: ctx.quest_id, state: 1, flags: 0x02, objectives: [0], reset: nil}
      the_log = BezgelorWorld.Quest.QuestLog.new([tracked])
      {lines, _} = WhyChat.run("quest", ctx.session, opts(ctx, log: the_log))
      assert hd(lines) =~ "'#{ctx.title}'"

      empty = BezgelorWorld.Quest.QuestLog.new()
      {lines, _} = WhyChat.run("quest", ctx.session, opts(ctx, log: empty))
      assert lines == [WhyChat.refusal(:no_quest)]
    end

    test "details only for testers, even when a player asks for them", ctx do
      {player, _} = WhyChat.run("quest #{ctx.quest_id} 1 details", ctx.session, opts(ctx))
      refute "Details:" in player

      {tester, _} =
        WhyChat.run("quest #{ctx.quest_id} 1 details", ctx.session, opts(ctx, tester?: true))

      assert "Details:" in tester
      assert Enum.any?(tester, &(&1 =~ "objective #{hd(ctx.info.objectives).id}"))
    end

    test "a known issue of the quest is part of the answer, with only its player text", ctx do
      known!([
        {"bz-k1",
         %{
           known_issue: true,
           quest_ids: [ctx.quest_id],
           summary: "The first step may not count.",
           workaround: "Leave the area and come back."
         }}
      ])

      {lines, _} = WhyChat.run("quest #{ctx.quest_id}", ctx.session, opts(ctx))

      assert Enum.any?(
               lines,
               &(&1 =~ "Known issue in '#{ctx.title}': The first step may not count.")
             )

      assert Enum.any?(lines, &(&1 =~ "What you can do: Leave the area and come back."))
      refute Enum.any?(lines, &(&1 =~ "bz-k1"))
    end

    test "outside the world it says so", ctx do
      opts = Keyword.put(opts(ctx), :snapshot, fn _ -> {:error, :not_in_world} end)
      {lines, _} = WhyChat.run("quest #{ctx.quest_id}", ctx.session, opts)
      assert lines == [WhyChat.refusal(:not_in_world)]
    end
  end

  describe "/c known" do
    test "the known issues of your quests; GM workarounds only for those who may change quests",
         ctx do
      {id, _, _} = accept_quest(ctx.character.id)

      known!([
        {"bz-k2",
         %{
           known_issue: true,
           quest_ids: [id],
           summary: "The giver may not appear.",
           gm_workaround: "/c quest complete #{id}"
         }},
        {"bz-k3", %{known_issue: true, quest_ids: [id], bead_status: "closed", summary: "Old."}},
        {"bz-k4", %{retest: true, quest_ids: [id], summary: "Retest only."}}
      ])

      player = KnownIssues.chat("", ctx.session, false)
      assert Enum.any?(player, &(&1 =~ "The giver may not appear."))
      refute Enum.any?(player, &(&1 =~ "/c quest complete"))
      refute Enum.any?(player, &(&1 =~ "Old." or &1 =~ "Retest only."))

      gm = KnownIssues.chat("#{id}", ctx.session, true)
      assert Enum.any?(gm, &(&1 =~ "For Game Masters: /c quest complete #{id}"))
    end

    test "a known issue without player text shows the standard sentence, never the bead's own words",
         ctx do
      known!([{"bz-k5", %{known_issue: true, quest_ids: [ctx.quest_id]}}])
      [issue] = KnownIssues.for_quests([ctx.quest_id])
      assert issue.summary == "We know about a problem with this quest and are working on it."
      refute Map.has_key?(issue, :title)
    end

    test "a step's known issue names the step by its tracker number", ctx do
      [first | _] = ctx.info.objectives

      known!([
        {"bz-k6",
         %{
           known_issue: true,
           quest_ids: [ctx.quest_id],
           objective_ids: [first.id],
           summary: "Step one."
         }}
      ])

      assert [%{objectives: [0]}] = KnownIssues.for_quests([ctx.quest_id])
      assert [line] = KnownIssues.chat("#{ctx.quest_id}", ctx.session, false)
      assert line =~ "(step 1): Step one."
    end

    test "nothing known says so and points to /c why quest", ctx do
      assert [line] = KnownIssues.chat("#{ctx.quest_id}", ctx.session, false)
      assert line =~ "We know of no problem"
      assert KnownIssues.chat("help", ctx.session, false) == KnownIssues.help()
    end
  end

  describe "/c bug after /c why quest" do
    test "the quest asked about comes first, and the report keeps the step and the answer", ctx do
      {_, session} = WhyChat.run("quest #{ctx.quest_id} 1", ctx.session, opts(ctx))

      # The conversation's own quest list (no offers given): the asked quest is number 1.
      {lines, session} = Chat.run("", session)
      {lines2, session} = Chat.run("1", session)
      assert Enum.join(lines ++ lines2, " ") =~ "1. #{ctx.title}"

      {_, session} = Chat.run("1", session)
      {_, session} = Chat.run("1", session)
      {lines, session} = Chat.run("The first step never counts", session)
      assert Enum.join(lines, " ") =~ "Your report (number"
      refute Map.has_key?(session, WhyChat.quest_key())

      [report] = BugReports.list_for_account(ctx.account.id)
      assert report.quest_id == ctx.quest_id
      assert %{"origin" => "why", "objective" => 0, "why" => [_ | _]} = report.context["tracker"]
    end

    test "the tracked quests come first in the quest list, marked", ctx do
      {id, title, info} = quest()

      MemoryStore.save_quest(ctx.character.id, %{
        id: id,
        state: 1,
        flags: 0x02,
        objectives: List.duplicate(0, length(info.objectives)),
        reset: nil
      })

      [first | _] = BezgelorWorld.BugReport.Context.current_quests(ctx.character.id)
      assert first == %{id: id, title: title, tracked: true}

      {_, session} = Chat.run("", ctx.session)
      {lines, _} = Chat.run("1", session)
      assert "1. #{title} (the quest you track)" in lines
    end
  end
end
