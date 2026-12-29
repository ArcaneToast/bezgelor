defmodule BezgelorWorld.Zone.CreatureAwarenessTest do
  @moduledoc """
  The awareness eye (`BezgelorWorld.Zone.CreatureAwareness`): a creature that would aggro on a player becomes aware
  of one in its notice zone, shows the eye while its aggro zone grows (`BezgelorWorld.Zone.NoticeCone`), and attacks
  when the zone reaches them. A hostile Famished Boreal Snowstalker (Creature2 11441, level 3), as in
  `CreatureCombatTest`, is the animal; a Scarhide Raider (24140) the humanoid.
  """
  use ExUnit.Case, async: false

  alias BezgelorCore.{AI, Entity}
  alias BezgelorWorld.Zone.{CreatureAwareness, CreatureCombat, NoticeCone}

  @snowstalker 11_441
  @raider 24_140
  @origin {0.0, 0.0, 0.0}

  defp creature(opts \\ []) do
    faction = Keyword.get(opts, :faction, 171)

    state = %{
      entity: %Entity{guid: 1, type: :creature, creature_id: @snowstalker, level: 3, health: 100, max_health: 100},
      ai: AI.new(@origin, wander_enabled: false),
      spawn_def: %{faction1: faction, faction2: faction, entity_type: 0}
    }

    if opts[:scripted], do: Map.put(state, :script_flags, %{}), else: state
  end

  defp player_at(x, opts \\ []),
    do: %{position: {x, 0.0, 0.0}, hit_radius: 1.0, faction: 166, level: Keyword.get(opts, :level), alive?: true, connection: nil}

  defp of_kind(id), do: put_in(creature(), [:entity, Access.key(:creature_id)], id)
  defp raider, do: of_kind(@raider)
  defp level(c, level), do: put_in(c, [:entity, Access.key(:level)], level)

  # With the rotation {0, 0, 0} it looks along -z: a player at -z is in front of it, one at +z behind.
  defp at_z(z, opts \\ []), do: %{10 => Map.merge(player_at(0.0), Map.new(opts)) |> Map.put(:position, {0.0, 0.0, z})}
  defp scan(c, players, now \\ nil), do: c |> CreatureCombat.aware_scan_target(players, @origin, CreatureAwareness.grown(c, now || 0), now) |> elem(0)

  defp seen(c, players, now \\ nil) do
    case scan(c, players, now) do
      {10, {:notice, _, _}} -> :notice
      {10, :aggro} -> :aggro
      nil -> nil
    end
  end

  defp config(settings) do
    Application.put_env(:bezgelor_world, :creature_awareness, settings)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :creature_awareness) end)
  end

  # Look once a second at a player who stands still: the casts and the attack, by the second.
  defp watch(c, players, seconds) do
    Enum.reduce_while(0..seconds, {c, []}, fn s, {c, log} ->
      case CreatureAwareness.tick(c, players, @origin, s * 1_000) do
        {_, 10, _, _} -> {:halt, {c, log ++ [{s, :attack}]}}
        {c, nil, casts, _} -> {:cont, {c, log ++ Enum.map(casts, fn {_, %{spell4_id: id}} -> {s, id} end)}}
      end
    end)
    |> elem(1)
  end

  # Ms until it attacks a player who stands still, looking every 10 ms; nil if it does not within 8 s.
  defp caught_after(c, players) do
    Enum.reduce_while(0..8_000//10, c, fn ms, c ->
      case CreatureAwareness.tick(c, players, @origin, ms) do
        {_, 10, _, _} -> {:halt, ms}
        {c, nil, _, _} -> {:cont, c}
      end
    end)
    |> then(&if(is_integer(&1), do: &1))
  end

  # The furthest quarter of a metre from which a player is seen so.
  defp reach(c, seen, opts), do: Enum.filter(1..120, &(seen(c, at_z(-(&1 / 4 - 0.01), opts)) == seen)) |> Enum.max(fn -> 0 end) |> Kernel./(4)

  describe "who is noticed" do
    test "20 m all round, but 12 m on the sides and back of a humanoid" do
      for z <- [-19.5, 18.0, 19.5], do: assert(seen(creature(), at_z(z)) == :notice, "#{z} m")
      for z <- [-20.5, 20.5], do: assert(scan(creature(), at_z(z)) == nil, "#{z} m")
      for z <- [-19.5, -18.0, 10.0, 11.5], do: assert(seen(raider(), at_z(z)) == :notice, "#{z} m")
      for z <- [-20.5, 12.5, 15.0, 19.5], do: assert(scan(raider(), at_z(z)) == nil, "#{z} m")
    end

    test "not by a creature that would not aggro: friendly, or the player 4+ levels above it" do
      for z <- [-3.0, -16.0] do
        assert scan(creature(faction: 166), at_z(z)) == nil
        assert scan(creature(), at_z(z, level: 7)) == nil
      end
    end
  end

  describe "the aggro zone (NoticeCone)" do
    test "at rest, a fight at once and no eye: a circle of 6.5 m round every creature" do
      for c <- [creature(), raider()], side <- [-1, 1] do
        assert watch(c, at_z(6.3 * side), 1) == [{0, :attack}]
        assert seen(c, at_z(6.7 * side)) == :notice
      end
    end

    test "a humanoid's front is 65 degrees either side of its facing; past it only the shorter range counts" do
      # 15 m away, between how far it sees behind (12 m) and in front (20 m).
      at = fn degrees ->
        a = degrees * :math.pi() / 180
        %{10 => %{player_at(0.0) | position: {15.0 * :math.sin(a), 0.0, -15.0 * :math.cos(a)}}}
      end

      for side <- [-1, 1] do
        for degrees <- [0, 60, 64], do: assert(seen(raider(), at.(degrees * side)) == :notice, "#{degrees * side} degrees")
        for degrees <- [66, 70, 90, 180], do: assert(scan(raider(), at.(degrees * side)) == nil, "#{degrees * side} degrees")
        assert seen(creature(), at.(70 * side)) == :notice
      end
    end

    test "it grows by the same metres a second on every side: the further away, the later it catches a player who stays" do
      # (metres beyond its rest) of the 13.5 m it grows in 3.2 s, less the 250 ms by which a look may be early.
      for {c, z, metres} <- [{raider(), 8.0, 1.5}, {raider(), 10.0, 3.5}, {raider(), 12.0, 5.5}, {raider(), -14.0, 7.5}, {raider(), -20.0, 13.5}, {creature(), 14.0, 7.5}, {creature(), 20.0, 13.5}],
          do: assert_in_delta(caught_after(c, at_z(z)), metres / 13.5 * 3_200 - 250, 10, "at #{z} m")
    end

    test "a player a humanoid does not see is never caught, however large its zone has grown" do
      large = Map.put(raider(), :grown, %{share: 0.9, at: 0, ms: 3_200, up?: true})
      assert seen(large, at_z(-15.0), 0) == :aggro
      assert scan(large, at_z(15.0), 0) == nil
      assert watch(raider(), at_z(15.0), 10) == []
    end

    test "at 19.5 m, by the second: a fight at 3 s; red one look before it" do
      {blue, red} = CreatureAwareness.eyes()

      for {c, z} <- [{creature(), -19.5}, {creature(), 19.5}, {raider(), -19.5}],
          do: assert(watch(c, at_z(z), 10) == [{0, blue}, {2, red}, {3, :attack}])
    end

    test "a player it is about to reach: red at once" do
      {_blue, red} = CreatureAwareness.eyes()
      assert watch(creature(), at_z(-10.5), 10) == [{0, red}, {1, :attack}]
    end

    test "with no one left it shrinks, 1.5 times as fast: one who comes back soon is caught sooner" do
      config(grow_ms: 16_000)
      {c, nil, [_], []} = CreatureAwareness.tick(creature(), at_z(-19.5), @origin, 0)
      {c, nil, _, _} = CreatureAwareness.tick(c, at_z(-19.5), @origin, 6_000)
      assert_in_delta CreatureAwareness.grown(c, 6_000), 0.375, 0.001

      {c, nil, [], _} = CreatureAwareness.tick(c, %{}, @origin, 6_000)
      {c, nil, [], [_ | _]} = CreatureAwareness.tick(c, %{}, @origin, 7_600)
      refute CreatureAwareness.aware?(c)
      assert_in_delta CreatureAwareness.grown(c, 7_600), 0.225, 0.001

      # 9.4 m is 0.21 of the way: caught at once by this zone, not by one at rest.
      assert {_, 10, [], []} = CreatureAwareness.tick(c, at_z(-9.4), @origin, 7_600)
      assert {_, nil, [_], []} = CreatureAwareness.tick(creature(), at_z(-9.4), @origin, 7_600)

      # At rest again 4 s after they left, and forgotten.
      assert CreatureAwareness.grown(c, 9_900) > 0.0
      {c, nil, [], []} = CreatureAwareness.tick(c, %{}, @origin, 10_100)
      refute Map.has_key?(c, :grown)
    end

    test "a fight puts it back to rest" do
      {c, nil, [_], []} = CreatureAwareness.tick(creature(), at_z(-19.5), @origin, 0)
      {c, [_]} = CreatureAwareness.drop(c, false)
      assert CreatureAwareness.grown(c, 3_000) == 0.0
    end

    test "of two players it notices the one it sees, though the other is nearer" do
      assert {11, {:notice, _, _}} = scan(raider(), %{10 => at_z(15.0)[10], 11 => at_z(-18.0)[10]})
    end

    test "a scripted creature still attacks from its whole reach, on any side, with no eye" do
      scripted = Map.merge(raider(), %{script_flags: %{}, auto_attack: [1]})
      refute CreatureAwareness.eligible?(scripted)

      for z <- [-11.0, 11.0], do: assert(CreatureCombat.aggro_target(scripted, at_z(z), @origin) == 10)
      assert CreatureCombat.aggro_target(scripted, at_z(-13.0), @origin) == nil
    end

    test "the humanoid kinds: each is in the client's data, and people are told from animals and turrets" do
      by_race = :creatures_full |> BezgelorData.Store.list() |> Map.new(&{&1[:unitRaceId], Map.get(&1, :ID, &1[:id])})

      for {race, name} <- NoticeCone.humanoids() do
        assert id = by_race[race], "no creature of kind #{race} (#{name})"
        assert NoticeCone.humanoid?(id)
      end

      assert NoticeCone.humanoid?(@raider)
      refute NoticeCone.humanoid?(@snowstalker)
      for race <- [267, 275, 149, 180], do: refute(NoticeCone.humanoid?(by_race[race]))
    end

    test "the settings" do
      config(cone_degrees: 360)
      assert seen(raider(), at_z(15.0)) == :notice
      config(notice_range: 15.0, notice_range_sides: 7.0, aggro_start: 3.0, grow_ms: 1_000, grow_ms_step: 0)
      for {c, z} <- [{creature(), 4.0}, {raider(), 6.5}, {raider(), -8.0}], do: assert(seen(c, at_z(z)) == :notice)
      for {c, z} <- [{creature(), 16.0}, {raider(), 7.5}], do: assert(scan(c, at_z(z)) == nil)
      assert_in_delta caught_after(creature(), at_z(9.0)), 250, 10
    end
  end

  describe "levels" do
    test "a creature above the player has longer ranges, 10 % a level and 30 % at most; one below, shorter" do
      # (never less than both hit radii, 3 m: 2.6 m at level 7)
      for {creature, aggro, notice} <- [{10, 6.5, 20.0}, {11, 7.15, 22.0}, {12, 7.8, 24.0}, {13, 8.45, 26.0}, {20, 8.45, 26.0}, {9, 5.2, 16.0}, {8, 3.9, 12.0}, {7, 3.0, 8.0}, {6, 0.0, 0.0}] do
        c = level(creature(), creature)
        assert_in_delta reach(c, :aggro, level: 10), aggro, 0.25, "level #{creature}"
        assert_in_delta reach(c, :notice, level: 10), notice, 0.25, "level #{creature}"
      end
    end

    test "behind a humanoid too: seen from 12 m, 15.6 m from 3 levels above" do
      for {creature, z} <- [{10, 12.0}, {13, 15.6}, {20, 15.6}, {9, 9.6}] do
        c = level(raider(), creature)
        assert seen(c, at_z(z - 0.1, level: 10)) == :notice, "level #{creature}"
        assert scan(c, at_z(z + 0.1, level: 10)) == nil, "level #{creature}"
      end
    end

    test "it also catches them sooner: its whole growth in 3.2, 2.45, 1.7, and 1 s from 3 levels above" do
      for {creature, ms} <- [{8, 3_200}, {10, 3_200}, {11, 2_450}, {12, 1_700}, {13, 1_000}, {30, 1_000}] do
        c = level(raider(), creature)
        edge = 20.0 * NoticeCone.level_scale(creature, 10) - 0.01
        assert_in_delta caught_after(c, at_z(-edge, level: 10)), ms - 250, 20, "level #{creature}"
      end

      # From the edge of its sight, at the first look after a second.
      for {c, z} <- [{creature(), -25.9}, {creature(), 25.9}, {raider(), -25.9}, {raider(), 15.5}],
          do: assert([{0, _red}, {1, :attack}] = watch(level(c, 13), at_z(z, level: 10), 8))
    end

    test "a zone looks for players as far as the furthest of them" do
      assert_in_delta NoticeCone.max_range(), 26.0, 0.001
    end
  end

  describe "stealth" do
    defp hidden(z), do: at_z(z, level: 10, stealthed?: true)

    defp with_property(property, value) do
      Enum.find_value(BezgelorData.Store.list(:creature_overrides), fn row ->
        id = Map.get(row, :ID, row[:id])
        if BezgelorWorld.CreatureProperties.own_value(id, property) == value and not NoticeCone.humanoid?(id), do: id
      end)
    end

    test "hides a player from a creature less than 3 levels above them, on every side and up close" do
      for level <- [8, 10, 12], z <- [-16.0, -8.0, -2.0, 2.0, 8.0, 16.0] do
        c = level(creature(), level)
        assert {_, nil, [], []} = CreatureAwareness.tick(c, hidden(z), @origin, 0)
      end
    end

    test "one 3 or more levels above them attacks at once within 6.5 m, and notices nothing further out" do
      for c <- [creature(), raider()], level <- [13, 20], side <- [-1, 1] do
        c = level(c, level)
        assert watch(c, hidden(6.0 * side), 1) == [{0, :attack}]
        assert watch(c, hidden(7.0 * side), 8) == []
      end
    end

    test "a creature that sees through it (109) treats them as any other player, scripted or not" do
      id = with_property(109, 1.0)
      c = id |> of_kind() |> level(10)

      for z <- [-6.0, -16.0], do: assert(NoticeCone.look(-z, true, 1.0, 0.0, 0.0) |> then(&if(&1 == :aggro, do: :aggro, else: :notice)) == seen_any(c, hidden(z)))

      scripted = Map.merge(c, %{script_flags: %{}, auto_attack: [1]})
      assert CreatureCombat.aggro_target(scripted, hidden(-10.0), @origin) == 10
    end

    test "a city guard (archetype 30, no value of its own) sees through it too" do
      guard = 47_533
      assert BezgelorWorld.CreatureProperties.own_value(guard, 109) == nil
      c = guard |> of_kind() |> level(10)
      assert seen_any(c, hidden(-6.0)) == :aggro
      assert seen_any(c, hidden(-16.0)) == :notice
    end

    # (its kind may have no attack of its own in the data; the scan's other rules are not the matter here)
    defp seen_any(c, players), do: seen(Map.put(c, :auto_attack, [1]), players)

    test "a Stealth Detection Modifier (106) of 3: 15 m, whatever the level; none past the notice range" do
      assert NoticeCone.look_stealthed(14.9, 10, 10, 3.0) == :aggro
      assert NoticeCone.look_stealthed(15.1, 10, 10, 3.0) == nil
      assert NoticeCone.look_stealthed(19.4, 13, 10, 3.0) == :aggro
      assert NoticeCone.look_stealthed(20.1, 10, 10, 100.0) == nil
      assert NoticeCone.look_stealthed(1.0, 10, 14, 100.0) == nil
      assert NoticeCone.look_stealthed(0.5, 20, 10, 0.0) == nil

      c = 106 |> with_property(3.0) |> of_kind() |> level(10)
      assert seen_any(c, hidden(-14.0)) == :aggro
      assert seen_any(c, hidden(-16.0)) == nil
    end

    test "never from another scripted creature's plain reach, whatever its level" do
      scripted = creature(scripted: true) |> Map.put(:auto_attack, [1]) |> level(20)
      assert CreatureCombat.aggro_target(scripted, at_z(-3.0, level: 10), @origin) == 10
      assert CreatureCombat.aggro_target(scripted, hidden(-3.0), @origin) == nil
    end

    test "a player who stealths while the eye is up is lost: the eye goes and it never attacks" do
      c = level(creature(), 12)
      {c, nil, [_], []} = CreatureAwareness.tick(c, at_z(-16.0, level: 10), @origin, 0)

      {c, removed} =
        Enum.reduce(1..12, {c, []}, fn s, {c, removed} ->
          assert {c, nil, [], off} = CreatureAwareness.tick(c, hidden(-16.0), @origin, s * 1_000)
          {c, removed ++ off}
        end)

      assert [_] = removed
      refute CreatureAwareness.aware?(c)
    end
  end

  describe "which way a humanoid looks" do
    test "where it is turned" do
      turned = put_in(raider(), [:entity, Access.key(:rotation)], {:math.pi(), 0.0, 0.0})
      assert seen(turned, at_z(15.0)) == :notice
      assert scan(turned, at_z(-15.0)) == nil
    end

    test "where it goes, if it walks, whatever its rotation" do
      ai = AI.start_wander(creature().ai, [@origin, {0.0, 0.0, 20.0}], 10_000, 0)
      walking = %{raider() | ai: ai}
      assert_in_delta abs(NoticeCone.facing(walking, 1_000)), :math.pi(), 0.001
      assert seen(walking, at_z(15.0), 1_000) == :notice
      assert scan(walking, at_z(-15.0), 1_000) == nil
    end

    test "a wandering one stops where it is when it takes notice" do
      ai = AI.start_wander(creature().ai, [@origin, {0.0, 0.0, 20.0}], 10_000, 0)
      {c, nil, [_], []} = CreatureAwareness.tick(%{raider() | ai: ai}, at_z(16.0), @origin, 0)
      c = CreatureAwareness.take_notice(c, 0, 5_000)

      assert c.ai.state == :idle
      assert {_, _, z} = c.entity.position
      assert_in_delta z, 10.0, 0.01
      assert CreatureCombat.current_position(c, 9_000) == c.entity.position
      # It is turned the way it went.
      assert_in_delta abs(NoticeCone.facing(c, 9_000)), :math.pi(), 0.001
    end

    test "at the player it has noticed, whom it turned to: they stay in its sight, until it has forgotten them" do
      assert scan(raider(), at_z(15.0)) == nil
      {c, nil, [_], []} = CreatureAwareness.tick(raider(), at_z(11.0), @origin, 0)
      assert seen(c, at_z(15.0), 300) == :notice

      {c, _} = CreatureAwareness.drop(c)
      assert scan(c, at_z(15.0), 300) == nil
    end
  end

  describe "tick/4" do
    test "blue, then red, then aggro on the player who stays" do
      {blue, red} = CreatureAwareness.eyes()
      # Caught at 4 s.
      config(grow_ms: 4_000)
      players = %{10 => player_at(19.5)}

      {c, nil, [{1, %{spell4_id: ^blue, target_id: 1}}], []} = CreatureAwareness.tick(creature(), players, @origin, 0)
      assert CreatureAwareness.eye(c) == blue

      {c, nil, [], []} = CreatureAwareness.tick(c, players, @origin, 1_000)
      {c, nil, [_], []} = CreatureAwareness.tick(c, players, @origin, 2_000)
      # The blue eye goes in the same look.
      {c, nil, [{1, %{spell4_id: ^red}}], [^blue]} = CreatureAwareness.tick(c, players, @origin, 3_000)
      assert CreatureAwareness.eye(c) == red

      assert {_, nil, [], []} = CreatureAwareness.tick(c, players, @origin, 3_100)
      assert {_, [^red]} = CreatureAwareness.drop(c, false)
      {c, 10, [], [^red]} = CreatureAwareness.tick(c, players, @origin, 4_000)
      refute CreatureAwareness.aware?(c)
    end

    test "a player who backs off: the red eye goes and the blue one comes, at the next look" do
      {blue, red} = CreatureAwareness.eyes()
      config(aggro_start: 1.0, grow_ms: 100_000, red_lead_ms: 50_000)
      {c, nil, [{1, %{spell4_id: ^red}}], []} = CreatureAwareness.tick(creature(), %{10 => player_at(7.0)}, @origin, 0)
      {c, nil, [{1, %{spell4_id: ^blue}}], [^red]} = CreatureAwareness.tick(c, %{10 => player_at(16.0)}, @origin, 1_000)
      assert {_, nil, [], []} = CreatureAwareness.tick(c, %{10 => player_at(16.0)}, @origin, 2_000)
    end

    test "never two eyes, whatever the player does: the old one is off before the new one is cast" do
      {blue, red} = CreatureAwareness.eyes()
      config(aggro_start: 1.0, grow_ms: 100_000, red_lead_ms: 50_000)
      # Near (red), further (blue), gone, and back, a look a second; far enough apart for every change of colour.
      walk = [7.0, 7.0, 16.0, 16.0, 7.0, 16.0, 7.0, 40.0, 40.0, 40.0, 16.0, 7.0, 7.0, 40.0, 7.0, 16.0]

      {_, _, shown} =
        walk
        |> Enum.with_index()
        |> Enum.reduce({creature(), [], []}, fn {x, s}, {c, up, shown} ->
          {c, nil, casts, off} = CreatureAwareness.tick(c, %{10 => player_at(x)}, @origin, s * 1_000)
          # As the zone does: the old ones off, then the casts.
          up = Enum.uniq((up -- off) ++ Enum.map(casts, fn {_, %{spell4_id: id}} -> id end))
          assert length(up) <= 1, "at #{s} s it shows #{inspect(up)}"
          assert up == List.wrap(CreatureAwareness.eye(c)), "at #{s} s"
          {c, up, shown ++ up}
        end)

      assert Enum.dedup(shown) == [red, blue, red, blue, red, blue, red, blue]
    end

    for id <- [24_168, 37_858, 45_933] do
      test "a creature that waits burrowed (#{id}) shows no eye, but takes notice and attacks as any other" do
        c = of_kind(unquote(id))
        assert CreatureAwareness.burrowed?(c)
        players = at_z(-19.5)
        {c, nil, [], []} = CreatureAwareness.tick(c, players, @origin, 0)
        assert CreatureAwareness.aware?(c)
        assert_receive {:creature_notices, 1, 0}, 1_000
        assert [{s, :attack}] = watch(of_kind(unquote(id)), players, 8)
        assert s in 2..3
        assert {_, []} = CreatureAwareness.drop(c, false)
      end
    end

    for id <- [19_900, 22_583] do
      test "a creature that waits cloaked (#{id}) shows no eye, but takes notice and attacks as any other" do
        c = of_kind(unquote(id))
        assert CreatureAwareness.cloaked?(c)
        players = at_z(-19.5)
        {c, nil, [], []} = CreatureAwareness.tick(c, players, @origin, 0)
        assert CreatureAwareness.aware?(c)
        assert_receive {:creature_notices, 1, 0}, 1_000
        assert [{s, :attack}] = watch(of_kind(unquote(id)), players, 8)
        assert s in 2..3
        assert {_, []} = CreatureAwareness.drop(c, false)
      end
    end

    test "one that is not cloaked shows it: a Raider, an unknown kind" do
      for id <- [24_140, 999_999_999], do: refute(CreatureAwareness.cloaked?(of_kind(id)))
      assert {_, nil, [_eye], []} = CreatureAwareness.tick(raider(), at_z(-19.5), @origin, 0)
    end

    test "a creature that rests dug in shows no eye; the same one, up on its walk, does" do
      up = of_kind(61_554)
      dug_in = Map.put(up, :pose, {7, 80})
      assert CreatureAwareness.burrowed?(dug_in)
      refute CreatureAwareness.burrowed?(up)
      assert {_, nil, [_eye], []} = CreatureAwareness.tick(up, at_z(-19.5), @origin, 0)
      {c, nil, [], []} = CreatureAwareness.tick(dug_in, at_z(-19.5), @origin, 0)
      # It comes up as it takes notice (the zone drops its pose): still no eye.
      assert {_, nil, [], []} = CreatureAwareness.tick(Map.delete(c, :pose), at_z(-19.5), @origin, 1_000)
    end

    test "the burrowed kinds are in the client's data" do
      for {id, _name} <- CreatureAwareness.burrowed(), do: assert({:ok, _} = BezgelorData.Store.get_creature_full(id))
    end

    test "a player who walks on is forgotten after the grace, and the eye goes" do
      {blue, _red} = CreatureAwareness.eyes()

      {c, nil, [_], []} = CreatureAwareness.tick(creature(), %{10 => player_at(19.5)}, @origin, 0)
      away = %{10 => player_at(40.0)}

      {c, nil, [], []} = CreatureAwareness.tick(c, away, @origin, 1_000)
      assert CreatureAwareness.aware?(c)

      {c, nil, [], [^blue]} = CreatureAwareness.tick(c, away, @origin, 1_000 + CreatureAwareness.grace_ms())
      refute CreatureAwareness.aware?(c)
    end

    test "the eye is cast again before it runs out" do
      {blue, _red} = CreatureAwareness.eyes()

      config(grow_ms: 60_000)

      players = %{10 => player_at(16.0)}
      {c, nil, [_], []} = CreatureAwareness.tick(creature(), players, @origin, 0)

      {_c, nil, [{1, %{spell4_id: ^blue}}], []} =
        CreatureAwareness.tick(c, players, @origin, CreatureAwareness.refresh_ms())
    end

    test "a look a few ms early still acts: the eye does not run out before the next" do
      config(grow_ms: 60_000)
      players = %{10 => player_at(19.5)}
      {c, nil, [_], []} = CreatureAwareness.tick(creature(), players, @origin, 0)
      assert {_, nil, [_], []} = CreatureAwareness.tick(c, players, @origin, CreatureAwareness.refresh_ms() - 5)
    end

    test "a scripted creature is its script's business" do
      assert {_c, nil, [], []} = CreatureAwareness.tick(creature(scripted: true), %{10 => player_at(16.0)}, @origin, 0)
    end
  end
end
