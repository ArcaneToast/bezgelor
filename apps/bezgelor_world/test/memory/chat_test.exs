defmodule BezgelorWorld.Memory.ChatTest do
  @moduledoc """
  `!remember` below the network: the stored memory and its context, the privacy rules, the rate
  limit, the quest pick and the events (docs/design/player-commands.md).
  """
  use BezgelorDb.DataCase, async: false

  import Bezgelor.Events.TestHelpers
  import BezgelorWorld.BugReportFixtures

  alias BezgelorDb.PlayerMemories
  alias BezgelorWorld.Memory.{Chat, Encounters, Records}

  setup do
    {account, character} = account_with_character()
    {quest_id, title, _} = accept_quest(character.id, 1)
    offers = %{quests: fn -> [%{id: quest_id, title: title}] end}
    session = session(account, character, %{character_name: "Tester"})
    {:ok, account: account, character: character, session: session, quest_id: quest_id, title: title, offers: offers}
  end

  defp say(session, offers, answers) do
    Enum.reduce(answers, {[], session}, fn answer, {_lines, session} ->
      Chat.run(answer, session, offers: offers, clock: 1_000)
    end)
  end

  test "a memory is stored with who, where and the server version, and the player is thanked", ctx do
    {lines, session} = say(ctx.session, ctx.offers, ["Stormtalon's lightning came about every 30 seconds"])
    text = Enum.join(lines, " ")
    assert text =~ "Thank you"
    assert text =~ "checked against other sources"
    refute text =~ "{" or text =~ "%{"
    refute Map.has_key?(session, :memory_conversation)

    [m] = PlayerMemories.list_for_account(ctx.account.id)
    assert m.text == "Stormtalon's lightning came about every 30 seconds"
    assert m.account_id == ctx.account.id
    assert m.character_id == ctx.character.id
    assert m.character_name == "Tester"
    assert m.world_id == 426
    assert m.zone_id == 647
    assert m.status == "new"
    assert m.context["world"]["world_id"] == 426
    assert is_map(m.context["server"])
  end

  test "!remember quest then a number ties the memory to that quest, with its state", ctx do
    {lines, _} = say(ctx.session, ctx.offers, ["quest"])
    assert Enum.join(lines, " ") =~ ctx.title

    {_lines, session} = say(ctx.session, ctx.offers, ["quest", "quest 1", "the reward was a bomb"])
    refute Map.has_key?(session, :memory_conversation)

    m = PlayerMemories.list_for_account(ctx.account.id) |> hd()
    assert m.quest_id == ctx.quest_id
    assert m.context["quest"]["title"] == ctx.title
    assert hd(m.context["quest"]["objectives"])["progress"] == 1
  end

  test "the target and the nearest boss are recorded", ctx do
    # Stormtalon's Lair: world 382, creature 17160 is Blade-Wind the Invoker
    lookup = fn _guid -> {:ok, %BezgelorCore.Entity{guid: 9, type: :creature, creature_id: 17_160, name: "Blade-Wind the Invoker", level: 20, health: 10, max_health: 10, position: {0.0, 0.0, 0.0}, zone_id: 271}} end
    session = Map.merge(ctx.session, %{world_id: 382, entity_guid: 5})
    BezgelorWorld.BugReport.Activity.target(ctx.character.id, 9)

    {:ok, memory} = Records.record(session, %{text: "he did the circles twice"}, entity_lookup: lookup)
    assert memory.target_creature_id == 17_160
    assert memory.target_name == "Blade-Wind the Invoker"
    assert memory.encounter_creature_id == 17_160
    assert memory.encounter_name =~ "Blade-Wind"
  end

  test "no chat, e-mail or address is stored", ctx do
    session = Map.merge(ctx.session, %{email: "player@example.com", ip: "10.1.2.3", chat_history: ["secret whisper"]})
    {:ok, memory} = Records.record(session, %{text: "my note"})
    json = Jason.encode!(memory.context)
    refute json =~ "example.com"
    refute json =~ "10.1.2.3"
    refute json =~ "secret whisper"
    refute Map.has_key?(memory.context, "events")
    refute Map.has_key?(memory.context, "log")
  end

  test "the rate limit: a second memory inside the gap is refused politely", ctx do
    {_, session} = Chat.run("first", ctx.session, offers: ctx.offers, clock: 1_000)
    {lines, _} = Chat.run("second", session, offers: ctx.offers, clock: 1_000)
    assert Enum.join(lines, " ") =~ "wait a little"
    assert length(PlayerMemories.list_for_account(ctx.account.id)) == 1
  end

  test "the rate limit: at most max_per_hour an hour", ctx do
    previous = Application.get_env(:bezgelor_world, :memories)
    Application.put_env(:bezgelor_world, :memories, min_gap_s: 0, max_per_hour: 2)
    on_exit(fn -> Application.put_env(:bezgelor_world, :memories, previous || []) end)

    for i <- 1..2, do: assert({:ok, _} = Records.record(ctx.session, %{text: "memory #{i}"}, context: %{}))
    assert {:error, :rate_limited} = Records.record(ctx.session, %{text: "three"}, context: %{})
    {lines, _} = Chat.run("three", ctx.session, offers: ctx.offers)
    assert Enum.join(lines, " ") =~ "up to 2 an hour"
  end

  test "an empty or oversize text is refused; a player with no account is refused", ctx do
    assert {:error, :empty} = Records.record(ctx.session, %{text: "   "})
    assert {:error, :too_long} = Records.record(ctx.session, %{text: String.duplicate("x", 501)})
    assert {:error, :no_account} = Records.record(Map.delete(ctx.session, :account_id), %{text: "x"})
  end

  test "memory.recorded is emitted without the text; a refusal emits memory.refused", ctx do
    subscribe([:memory_recorded, :memory_refused])
    {:ok, memory} = Records.record(ctx.session, %{text: "a secret-ish recollection about the boss", quest_id: ctx.quest_id}, context: %{})

    assert_receive {:event, :memory_recorded, attrs}, 2_000
    assert attrs.length == String.length("a secret-ish recollection about the boss")
    assert attrs.quest_id == ctx.quest_id
    refute inspect(attrs) =~ "recollection"

    # The row on the stream names the memory as its subject, and holds no text.
    Bezgelor.Events.flush()
    [row] = Bezgelor.Events.Sink.Memory.events(character_id: ctx.character.id, type: "memory.recorded")
    assert row.subject_type == "memory" and row.subject_id == memory.id
    refute inspect(row) =~ "recollection"

    assert {:error, :too_soon} = Records.record(ctx.session, %{text: "again"}, context: %{})
    assert_receive {:event, :memory_refused, %{reason: :too_soon}}, 2_000
  end

  test "the nearest encounter: an instance's boss by distance, a target by creature" do
    # The first boss spawn of Stormtalon's Lair is the nearest to a player standing on it.
    doc = BezgelorData.Instances.for_world(382)
    boss = doc |> BezgelorData.Instances.spawns(:normal) |> Enum.find(&(&1.role == "boss"))
    assert %{creature_id: id, distance: d} = Encounters.nearest(382, boss.position, nil)
    assert d < 1.0
    assert is_integer(id)

    # In the open world only a boss nearby counts, but a target that is the boss always does.
    world_boss = Enum.find(BezgelorData.Instances.world_bosses(), &(BezgelorData.Instances.encounter_creatures(&1) != %{}))
    creature_id = world_boss |> BezgelorData.Instances.encounter_creatures() |> Map.keys() |> hd()
    assert %{creature_id: ^creature_id} = Encounters.nearest(world_boss["world_id"], {1.0e6, 0.0, 0.0}, creature_id)
    assert Encounters.nearest(world_boss["world_id"], {1.0e6, 0.0, 0.0}, nil) == nil
    assert Encounters.for_creature(1) == nil
  end
end
