defmodule BezgelorWorld.Tutorial.NpeDockingBayTest do
  @moduledoc """
  The arkship docking bay at the end of the New Player Experience (owner report, Exile,
  build f34a9012e1): the five wall screens, the screen on the door and the two destination
  monitors past it were blank, and "Read Everstar Grove Description" (F) changed nothing.

  The screens are animated props: Creature2 74908 "Screen" ("NPEU - Screen - Flavor - State3")
  and the destination monitors 74918/74919 ("... Monitor/Screen - Exile Flavor - State0"), all
  drawn with PRP_DestinationScreen_Housing_000.m3, whose sequences are Default_Stand and
  AP_State0-3_Idle. The client plays the idle of the unit's StandState (WildStar64.exe
  0x14046e720); a unit created without one is in Stand and plays Default_Stand, the blank
  screen. Each is now created in the state its Creature2 description names. Every one of them
  stands on a PRP_DestinationScreen prop of the bay's layout: the capture binds the monitors to
  theirs (ActivePropId), and `BezgelorWorld.PropBindings` binds the wall screens, so the client
  draws the unit in place of the prop rather than under the prop's dark screen (retest on build
  0a211fd208: the wall screens' picture showed for a moment, then went dark; the monitors held).

  Reading a description (74922/74923, a 1 s "Reading" cast of 52152, Generic Quest Spell -
  Instant Activate: one Activate effect, the player's typing animation, no quest objective,
  no text) stays what the tables make it; the departure (a Departures Terminal's yes/no) is
  unchanged. Every packet the player is sent is checked by the client's parser (ScriptCase);
  the creates are the bytes `CreatureView` sends, checked by it too.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorProtocol.{ClientOracle, CreatureView, PacketReader}
  alias BezgelorProtocol.Packets.World.ServerEntityCreate
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Scripts.TutorialMap

  # StandState (NexusForever StandState): State0 3, State1 4, State3 11.
  @state0 3
  @state1 4
  @state3 11
  @stat_stand_state 12

  @screen 74_908
  @monitor_northern_wilds 74_918
  @monitor_everstar 74_919
  @description_everstar 74_923
  @description_northern_wilds 74_922
  @terminal_everstar 73_605
  @terminal_levian 74_773

  # The wall screens' props in the docking bay layout (PRP_DestinationScreen_Exile_000 11761/11763,
  # _Exile_001 11764/11828, _Housing_000 11809) and the layout word of its ActivePropIds.
  @screen_props [11_761, 11_763, 11_764, 11_809, 11_828]
  @layout_word 0x006CC10A

  # The Exile docking bay (zone 5998): the arrival and the departure gallery.
  @exile_bay {-4329.78, -446.27, -4104.64}
  @everstar_description_at {-4225.72, -445.06, -4177.06}
  @everstar_terminal_at {-4152.05, -449.55, -4193.59}
  @levian_terminal_at {-3570.54, -436.93, -4316.31}

  @exile_chain [10_513, 10_527, 10_529, 10_518, 10_525, 10_540, 10_519, 10_520]
  @dominion_chain [10_521, 10_532, 10_533, 10_524, 10_526, 10_541, 10_522, 10_523]

  setup do
    id = 63_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)

    zone =
      start_zone(
        world_id: 3460,
        instance_id: 730_000 + System.unique_integer([:positive]),
        scripts: [{:map, :all, TutorialMap, nil}]
      )

    {:ok, id: id, zone: zone}
  end

  # The chain done and Bon Voyage accepted with its briefing (objective 0) done.
  defp at_bon_voyage(id, chain, voyage) do
    for q <- chain,
        do: MemoryStore.save_quest(id, %{id: q, state: 3, flags: 0, objectives: [], reset: nil})

    MemoryStore.save_quest(id, %{
      id: voyage,
      state: 1,
      flags: 0,
      objectives: [1, 0, 0, 0, 0],
      reset: nil
    })
  end

  defp quest(id, quest_id), do: id |> MemoryStore.dump() |> get_in([:quests, quest_id])

  # The ServerEntityCreate the player's connection sends for a creature, as bytes.
  defp create_bytes(creature) do
    [{:server_entity_create, data} | _] = CreatureView.packets_for(creature)

    if ClientOracle.available?(),
      do:
        assert(
          ClientOracle.accepts?(:server_entity_create, data) == :ok,
          "the client refuses the create of #{creature.entity.creature_id}"
        )

    data
  end

  # A unit's create (the NonPlayer / SimpleCollidable model: CreatureId 18, QuestChecklistIdx 8):
  # its stats as %{stat => value}.
  defp create_stats(data) do
    r = PacketReader.new(data)
    {:ok, _guid, r} = PacketReader.read_bits(r, 32)
    {:ok, type, r} = PacketReader.read_bits(r, 6)
    assert type in ServerEntityCreate.unit_model_types()
    {:ok, _creature, r} = PacketReader.read_bits(r, 18)
    {:ok, _checklist, r} = PacketReader.read_bits(r, 8)
    {:ok, _create_flags, r} = PacketReader.read_bits(r, 8)
    {:ok, count, r} = PacketReader.read_bits(r, 5)
    read_stats(r, count, %{})
  end

  defp read_stats(_r, 0, acc), do: acc

  defp read_stats(r, n, acc) do
    {:ok, stat, r} = PacketReader.read_bits(r, 5)
    {:ok, type, r} = PacketReader.read_bits(r, 2)
    {:ok, value, r} = PacketReader.read_bits(r, 32)
    read_stats(skip_data_word(r, type), n - 1, Map.put(acc, stat, value))
  end

  # A data stat (type 2) carries a second word.
  defp skip_data_word(r, 2) do
    {:ok, _data, r} = PacketReader.read_bits(r, 32)
    r
  end

  defp skip_data_word(r, _type), do: r

  defp stand_state(creature),
    do: creature |> create_bytes() |> create_stats() |> Map.get(@stat_stand_state)

  defp spell_start(payload) do
    r = PacketReader.new(payload)
    {:ok, cast_id, r} = PacketReader.read_uint32(r)
    {:ok, spell4_id, _} = PacketReader.read_bits(r, 18)
    {cast_id, spell4_id}
  end

  # A Departures Terminal: the yes/no window (ServerSpellStart), yes, the teleport.
  defp depart(zone, guid, terminal) do
    _ = collect_packets(100)
    Instance.activate_unit(zone, guid, terminal)
    {cast_id, spell4_id} = spell_start(await_packet(:server_spell_start))
    assert spell4_id in [34_680, 34_681, 37_270, 50_279]
    Instance.client_side_interaction(zone, guid, cast_id, 3)
    Instance.client_side_interaction(zone, guid, cast_id, 1)
    await_packet(:server_spell_go)

    receive do
      {:teleport_to, location} -> location
    after
      3_000 -> flunk("no teleport")
    end
  end

  test "Exile docking bay: the wall screens show State3 and the destination monitors State0, in place of their props",
       %{id: id, zone: zone} do
    at_bon_voyage(id, @exile_chain, 10_528)
    _guid = enter(zone, connection(), id: id, position: @exile_bay)

    # The five wall screens of the bay (the capture's 74908 spawns), the screen on the door among them.
    screens = creatures_of(zone, @screen, @exile_bay, 120.0)
    assert length(screens) == 5

    for s <- screens,
        do:
          assert(
            stand_state(s) == @state3,
            "screen #{s.entity.guid} is created in #{inspect(stand_state(s))}, not State3"
          )

    # Each is drawn in place of the world's screen prop it stands on (retest on build 0a211fd208:
    # unbound, its picture showed for a moment and the prop's dark screen covered it). The props
    # of the bay's layout (prop_bindings.json): unique id << 32 | the layout word 0x006cc10a.
    props = for s <- screens, do: ServerEntityCreate.from_creature(s).active_prop_id

    assert Enum.sort(props) ==
             Enum.sort(for uid <- @screen_props, do: Bitwise.bsl(uid, 32) + @layout_word)

    # The two destination monitors past the door, each bound to the world's own screen prop.
    for {creature_id, uid} <- [{@monitor_northern_wilds, 13_620}, {@monitor_everstar, 13_983}] do
      [monitor] = creatures_of(zone, creature_id, @everstar_description_at, 30.0)
      assert stand_state(monitor) == @state0

      assert ServerEntityCreate.from_creature(monitor).active_prop_id ==
               Bitwise.bsl(uid, 32) + @layout_word
    end

    # The description consoles (the "Read ... Description" units) and the terminals are not
    # props with a named state: created as before.
    [description] = creatures_of(zone, @description_everstar, @everstar_description_at, 5.0)
    assert stand_state(description) == nil
    [terminal] = creatures_of(zone, @terminal_everstar, @everstar_terminal_at, 5.0)
    assert stand_state(terminal) == nil
  end

  test "both bays' screens and monitors are named in the client tables: the state each is created in" do
    # Exile (captured) and Dominion (Creature2 rows; the capture has no Dominion bay).
    assert ServerEntityCreate.named_stand_state(@screen) == @state3
    assert ServerEntityCreate.named_stand_state(@monitor_northern_wilds) == @state0
    assert ServerEntityCreate.named_stand_state(@monitor_everstar) == @state0
    # 74909 "Depart Levian Bay Monitor/Screen - Dom Flavor - State1", 74917 Crimson Isle "State0".
    assert ServerEntityCreate.named_stand_state(74_909) == @state1
    assert ServerEntityCreate.named_stand_state(74_917) == @state0
    # A corpse pose ("Dead-State 2") and an ordinary NPC (Dorian Walker) name no prop state.
    assert ServerEntityCreate.named_stand_state(20_725) == nil
    assert ServerEntityCreate.named_stand_state(74_812) == nil
  end

  test "Exile: reading the Everstar Grove description is the 1 s Reading cast, and the Everstar Grove departure still goes",
       %{id: id, zone: zone} do
    at_bon_voyage(id, @exile_chain, 10_528)
    {x, y, z} = @everstar_description_at
    guid = enter(zone, connection(), id: id, position: {x + 1.0, y, z})
    _ = collect_packets(300)

    # The press: the player's own cast object confirmed with the console as its target (the
    # client shows the unit's "Reading" bar and its typing animation), then the cast goes.
    [description] = creatures_of(zone, @description_everstar, @everstar_description_at, 5.0)
    Instance.activate_unit(zone, guid, description.entity.guid, :cast, 7)
    r = PacketReader.new(await_packet(:server_spell_confirm_cast, 1_000))
    {:ok, 7, r} = PacketReader.read_uint32(r)
    {:ok, _server_cast, r} = PacketReader.read_uint32(r)
    {:ok, target, _} = PacketReader.read_uint32(r)
    assert target == description.entity.guid
    await_packet(:server_spell_go, 2_500)
    assert quest(id, 10_528).objectives == [1, 0, 0, 0, 0]

    # The departure is as it was: the terminal's yes/no, then Everstar Grove.
    Instance.player_moved(zone, guid, @everstar_terminal_at, nil)
    _ = Instance.info(zone)
    [terminal] = creatures_of(zone, @terminal_everstar, @everstar_terminal_at, 5.0)
    landing = depart(zone, guid, terminal.entity.guid)
    assert landing.world_id == 990
  end

  # ServerChat (the writer's layout): channel 14, chat id 64, three flags, realm 14, id 64, two
  # names, presence 3, then the text. `{channel, text}`.
  defp chat(data) do
    r = PacketReader.new(data)
    {:ok, channel, r} = PacketReader.read_bits(r, 14)
    {:ok, _chat_id, r} = PacketReader.read_bits(r, 64)
    {:ok, _flags, r} = PacketReader.read_bits(r, 3)
    {:ok, _realm, r} = PacketReader.read_bits(r, 14)
    {:ok, _from, r} = PacketReader.read_bits(r, 64)
    {:ok, _name, r} = PacketReader.read_wide_string(r)
    {:ok, _realm_name, r} = PacketReader.read_wide_string(r)
    {:ok, _presence, r} = PacketReader.read_bits(r, 3)
    {:ok, text, _} = PacketReader.read_wide_string(r)
    {channel, text}
  end

  # Read a console (its 1 s Reading cast to the end): the System chat lines the player was sent.
  defp read(zone, guid, console, cast_id) do
    Instance.activate_unit(zone, guid, console, :cast, cast_id)
    await_packet(:server_spell_go, 2_500)
    for {:server_chat, data} <- collect_packets(800), {2, text} <- [chat(data)], do: text
  end

  defp text_of(creature_id),
    do: Map.fetch!(BezgelorWorld.Tutorial.DestinationTexts.by_creature(), creature_id)

  test "Exile: each Read Description console tells the player its destination once per completed read",
       %{id: id, zone: zone} do
    at_bon_voyage(id, @exile_chain, 10_528)
    {x, y, z} = @everstar_description_at
    guid = enter(zone, connection(), id: id, position: {x + 1.0, y, z})
    _ = collect_packets(300)

    [everstar] = creatures_of(zone, @description_everstar, @everstar_description_at, 5.0)
    assert read(zone, guid, everstar.entity.guid, 11) == [text_of(@description_everstar)]
    # A second read, a second line.
    assert read(zone, guid, everstar.entity.guid, 12) == [text_of(@description_everstar)]

    # The Northern Wilds console, beside its monitor.
    [northern] = creatures_of(zone, @description_northern_wilds, @everstar_description_at, 30.0)
    {nx, ny, nz} = northern.entity.position
    Instance.player_moved(zone, guid, {nx + 1.0, ny, nz}, nil)
    _ = Instance.info(zone)
    _ = collect_packets(200)
    assert read(zone, guid, northern.entity.guid, 13) == [text_of(@description_northern_wilds)]

    # Another console with the same Reading cast (a holotable of the bay): no line.
    [holotable] = creatures_of(zone, 73_679, @exile_bay, 60.0)
    {hx, hy, hz} = holotable.entity.position
    Instance.player_moved(zone, guid, {hx + 1.0, hy, hz}, nil)
    _ = Instance.info(zone)
    _ = collect_packets(200)
    assert read(zone, guid, holotable.entity.guid, 14) == []
  end

  test "the four destination texts are plain sentences, one per console (the Dominion ones not placed yet)" do
    texts = BezgelorWorld.Tutorial.DestinationTexts.by_creature()
    assert Map.keys(texts) |> Enum.sort() == [74_920, 74_921, 74_922, 74_923]

    for {_console, text} <- texts do
      assert String.length(text) in 80..500
      refute text =~ ~r/[<>{}\[\]$]/
    end
  end

  # The Destiny bay's PRP_DestinationScreen props (dressing 1 of its layout, word 0x006cc0fc) and
  # where they stand: the designed screens of prop_bindings.json. 2704 and 8323 are the two TVs of
  # owner reports bez-2mpm (-3614.0, -437.5, -4408.9) and bez-r6kx (-3612.2, -437.2, -4312.9).
  @destiny_word 0x006CC0FC
  @destiny_screens [
    {2701, {-3608.47, -421.81, -4052.91}},
    {2702, {-3608.44, -421.79, -4157.39}},
    {2704, {-3608.58, -421.72, -4408.19}},
    {2999, {-3659.50, -429.54, -4089.84}},
    {7634, {-3702.97, -432.26, -4239.89}},
    {7635, {-3702.99, -432.24, -4221.28}},
    {8323, {-3609.11, -433.25, -4313.92}},
    {8324, {-3609.16, -433.63, -4293.56}}
  ]

  test "Dominion: the Destiny bay's screens are designed 74908 screens on its screen props, in State3",
       %{id: id, zone: zone} do
    at_bon_voyage(id, @dominion_chain, 10_530)

    _guid =
      enter(zone, connection(),
        id: id,
        position: {-3612.2, -437.2, -4312.9},
        character: [faction_id: 166, race: 12, class: 1]
      )

    for {uid, at} <- @destiny_screens do
      assert [screen] = creatures_of(zone, @screen, at, 0.5), "no screen on prop #{uid}"
      assert stand_state(screen) == @state3

      assert ServerEntityCreate.from_creature(screen).active_prop_id ==
               Bitwise.bsl(uid, 32) + @destiny_word

      assert screen.spawn_def[:designed] == true
    end

    # The Exile bay keeps its five captured screens and nothing else.
    assert length(creatures_of(zone, @screen, @exile_bay, 120.0)) == 5
  end

  test "Dominion: the Levian Bay departure from the Destiny's docking bay still goes", %{
    id: id,
    zone: zone
  } do
    at_bon_voyage(id, @dominion_chain, 10_530)

    guid =
      enter(zone, connection(),
        id: id,
        position: @levian_terminal_at,
        character: [faction_id: 166, race: 12, class: 1]
      )

    [terminal] = creatures_of(zone, @terminal_levian, @levian_terminal_at, 5.0)
    landing = depart(zone, guid, terminal.entity.guid)
    assert landing.world_id == 1387
  end
end
