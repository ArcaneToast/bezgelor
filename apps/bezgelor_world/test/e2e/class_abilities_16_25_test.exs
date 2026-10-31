defmodule BezgelorWorld.E2E.ClassAbilities16To25Test do
  @moduledoc """
  The survey of the abilities past level 15 (docs/research/*-abilities-16-30.md): a level 25
  Warrior, Engineer, Esper, Medic, Stalker and Spellslinger log in, enter Northern Wilds and
  cast every ability SpellLevel grants them at levels 16-25 (`AbilityPackets.abilities/1`:
  the rows with no prerequisite) at a yeti, with full resources, as
  `class_abilities_test.exs` does for levels 1-6. Each ability should start
  (ServerSpellStart); the outcome of every cast is printed
  (`mix test ... --include sweep --include database`) for the research note.

  A survey, not a gate: the test reports every ability's outcome and asserts only that the
  class cast something, so a gap shows in the report instead of stopping the run. Excluded
  from the default suite with the `:sweep` tag (`test/test_helper.exs`), and by `:database`
  when PostgreSQL is absent.
  """
  use BezgelorDb.DataCase

  alias BezgelorData.Store
  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorProtocol.{AbilityPackets, PacketReader, PacketWriter, TcpListener}
  alias BezgelorWorld.TestClient

  @moduletag :sweep
  @moduletag timeout: 1_800_000

  @position {4150.8, -724.1, -5382.8}
  @yetis [11945, 11948, 51126]

  # Resources to top up before each cast: Resource1 (Kinetic Energy, Psi
  # Points, Volatility, Actuators), Suit Power (8), Spell Power (9), Focus
  # (15), each clamped to the class's maximum. Resource1 fills completely:
  # Rampage needs 250 Kinetic Energy, which +100 only reached when Relentless
  # Strikes had landed before it, so a deflected strike failed the run.
  @resources [{6, 1000}, {8, 100}, {9, 100}, {15, 1000}]

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        # An ephemeral port: parallel test runs on one machine never collide.
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_class_16_25_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_class_16_25_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_class_16_25_listener)}
  end

  setup do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :gm_commands_for_all) end)

    email = "e2eclass25#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "E2E", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {:ok, account: account, email: email, session_key: session_key, realm: realm}
  end

  defp create(ctx, class) do
    {x, y, z} = @position

    {:ok, character} =
      Characters.create_character(ctx.account.id, %{
        realm_id: ctx.realm.id,
        name: "Kl25ss#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: class,
        level: 25,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 647,
        location_x: x,
        location_y: y,
        location_z: z
      })

    character
  end

  defp log_in(ctx, character) do
    client =
      ctx.port
      |> TestClient.connect()
      |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
      # Creatures moving send ServerEntityCommand faster than the oracle checks
      # them over a long session; they're oracle-tested on their own (Gate's
      # SetPosition included: spell_effects oracle test).
      |> TestClient.skip_oracle([:server_entity_command])
      |> TestClient.send_packet(:client_character_list, <<>>)
      |> TestClient.expect(:server_character_list)
      |> elem(0)

    select = PacketWriter.new() |> PacketWriter.write_uint64(character.id) |> PacketWriter.to_binary()
    client = TestClient.send_packet(client, :client_character_select, select)
    {client, _} = TestClient.expect(client, :server_player_create, 120_000)
    client = TestClient.send_packet(client, :client_entered_world, <<647::little-16>>)
    {client, _} = TestClient.expect(client, :server_player_entered_world, 180_000)
    client
  end

  defp chat(client, text) do
    payload =
      PacketWriter.new()
      |> PacketWriter.write_bits(1, 14)
      |> PacketWriter.write_uint64(0)
      |> PacketWriter.write_wide_string(text)
      |> PacketWriter.write_bits(0, 5)
      |> PacketWriter.write_uint16(0)
      |> PacketWriter.to_binary()

    TestClient.send_packet(client, :client_chat, payload)
  end

  # ClientCastSpell: cast id u32, bag index u16, target u32, ButtonPressed bit.
  defp cast_packet(client_cast_id, bag_index, target, pressed?) do
    PacketWriter.new()
    |> PacketWriter.write_uint32(client_cast_id)
    |> PacketWriter.write_uint16(bag_index)
    |> PacketWriter.write_uint32(target)
    |> PacketWriter.write_bits(if(pressed?, do: 1, else: 0), 1)
    |> PacketWriter.to_binary()
  end

  # The yeti closest to us, moved 4 units in front of the player and made
  # durable (it would die long before the last ability).
  defp yeti_in_front(character) do
    zone = {426, 1}
    player = BezgelorCore.EntityId.player(character.id)
    {:ok, entity} = BezgelorWorld.Zone.Instance.get_entity(zone, player)
    {x, y, z} = entity.position
    yaw = case entity.rotation do
      {yaw, _, _} when is_number(yaw) -> yaw
      _ -> 0.0
    end

    front = {x - :math.sin(yaw) * 4.0, y, z - :math.cos(yaw) * 4.0}

    yeti =
      BezgelorWorld.CreatureManager.get_creatures_in_range(426, @position, 150.0)
      |> Enum.find(&(&1.entity.creature_id in @yetis))

    :ok =
      BezgelorWorld.Zone.Instance.update_creature(zone, yeti.entity.guid, fn c ->
        %{
          c
          | entity: %{c.entity | position: front, health: 1_000_000, max_health: 1_000_000},
            ai: BezgelorCore.AI.new(front, wander_enabled: false)
        }
      end)

    yeti.entity.guid
  end

  # Abilities from SpellLevel (levels 16-25) as Spell4Base ids, with their bag
  # index (position in the ability list the server gave the client).
  defp class_abilities(character) do
    known = AbilityPackets.abilities(character)

    character.class
    |> Store.get_class_spell_levels()
    |> Enum.filter(&(&1.characterLevel in 16..25 and &1.prerequisiteId == 0))
    |> Enum.flat_map(fn entry ->
      with {:ok, spell4} <- Store.get(:spells, entry.spell4Id),
           index when is_integer(index) <- Enum.find_index(known, &(&1 == spell4.base_spell_id)) do
        [{spell4.base_spell_id, spell4, index}]
      else
        _ -> []
      end
    end)
    |> Enum.uniq_by(&elem(&1, 0))
  end

  defp cast_result(payload) do
    reader = PacketReader.new(payload)
    {:ok, client_id, reader} = PacketReader.read_uint32(reader)
    {:ok, spell4, reader} = PacketReader.read_bits(reader, 18)
    {:ok, result, _} = PacketReader.read_bits(reader, 9)
    {client_id, spell4, result}
  end

  defp charge_release?(spell4), do: BezgelorWorld.Spell.CastMethod.of(spell4) == 7

  # Cast every ability; returns [{base, spell4_id, description, outcome, ops, hits}]: `hits` the
  # Spell4 ids of the damage and deflect combat-log entries from the player to the yeti.
  # A class that dies mid-run becomes a ghost, and a ghost's casts get no answer
  # (Zone.Instance.update_caster/3), so every later ability would time out after
  # 180 s (as in kit_auras_test). Before each cast the player wakes up if dead
  # and is back at full health.
  defp keep_alive(player) do
    zone = {426, 1}

    case BezgelorWorld.Zone.Instance.get_entity(zone, player) do
      {:ok, %{health: 0}} ->
        # ClientResurrectAccept 0x01: Wake Here.
        BezgelorWorld.Zone.Instance.resurrect(zone, player, 0x01)

        BezgelorWorld.TestHelpers.wait_until(
          fn -> match?({:ok, %{health: h}} when h > 0, BezgelorWorld.Zone.Instance.get_entity(zone, player)) end,
          5_000
        )

      _ ->
        :ok
    end

    :ok = BezgelorWorld.Zone.Instance.update_entity(zone, player, &%{&1 | health: &1.max_health})
  end

  defp cast_all(client, character, target, abilities \\ nil) do
    (abilities || class_abilities(character))
    |> Enum.with_index(1)
    |> Enum.map_reduce(client, fn {{base, spell4, index}, n}, client ->
      keep_alive(BezgelorCore.EntityId.player(character.id))

      client =
        Enum.reduce(@resources, client, fn {vital, amount}, client ->
          chat(client, "!character resource #{vital} #{amount}")
        end)

      client = TestClient.send_packet(client, :client_cast_spell, cast_packet(n, index, target, true))

      # The oracle checks every packet (creatures moving send many), so the
      # client lags the server: wait for this cast's own answer.
      {client, outcome} = await_cast(client, n, spell4.id, now_ms() + 180_000)

      {client, charged} =
        if outcome == :started and charge_release?(spell4) do
          {client, _} = TestClient.expect(client, :server_spell_threshold_start, 120_000)
          {client, _} = TestClient.expect(client, :server_spell_threshold_update, 120_000)

          {TestClient.send_packet(client, :client_cast_spell, cast_packet(n, index, target, false)),
           [:server_spell_threshold_start, :server_spell_threshold_update]}
        else
          {client, []}
        end

      # What follows from it (pulses, phases, proxies): 3.5 s of game time.
      Process.sleep(3_500)
      {client, packets} = TestClient.collect(client, 2_000)
      # `{:started, spell4_id}` for every ServerSpellStart (the cast's own, its proxies) and
      # for the ServerSpellConfirmCast of this press (the pressed spell itself, #393).
      # (The inbox holds everything since the last cast: await_cast/4 doesn't clear it.)
      # In arrival order, so the press's own confirmation comes before its proxies' starts.
      started =
        for packet <- packets,
            id <-
              (case packet do
                 {:server_spell_start, payload} -> [start_spell(payload)]
                 {:server_spell_confirm_cast, <<^n::little-32, _::binary>>} -> [spell4.id]
                 _ -> []
               end),
            do: {:started, id}
      ops = charged ++ Enum.map(packets, &elem(&1, 0)) ++ started
      hits = []
      {{base, spell4.id, spell4.description, outcome, ops, hits}, TestClient.clear(client)}
    end)
  end

  defp now_ms, do: System.monotonic_time(:millisecond)

  # Until a ServerSpellStart for `spell4_id` (uint32 cast id, then the Spell4
  # id in 18 bits), the ServerSpellConfirmCast of client cast `n` (the client's own
  # object for the press, #393) or a ServerSpellCastResult for client cast `n`.
  defp await_cast(client, n, spell4_id, deadline) do
    {client, packets} = TestClient.collect(client, 500)

    started? =
      Enum.any?(packets, fn
        {:server_spell_start, payload} -> start_spell(payload) == spell4_id
        {:server_spell_confirm_cast, <<client_cast_id::little-32, _::binary>>} -> client_cast_id == n
        _ -> false
      end)

    results =
      for {:server_spell_cast_result, payload} <- packets,
          {^n, _spell, result} <- [cast_result(payload)],
          do: result

    cond do
      started? -> {client, :started}
      results != [] -> {client, {:rejected, results}}
      now_ms() > deadline -> {client, {:rejected, :timeout}}
      true -> await_cast(client, n, spell4_id, deadline)
    end
  end

  defp start_spell(payload) do
    reader = PacketReader.new(payload)
    {:ok, _cast_id, reader} = PacketReader.read_uint32(reader)
    {:ok, spell4, _} = PacketReader.read_bits(reader, 18)
    spell4
  end

  defp report(class_name, outcomes) do
    IO.puts("\n#{class_name}:")

    for {base, id, description, outcome, ops, _hits} <- outcomes do
      extra =
        [:server_spell_go, :server_spell_finish, :server_spell_threshold_start, :server_spell_threshold_update,
         :server_spell_threshold_clear, :server_spell_ability_charges, :server_combat_log,
         :server_entity_stat_update_float, :server_player_health_update, :server_entity_command]
        |> Enum.map(fn op -> {op, Enum.count(ops, &(&1 == op))} end)
        |> Enum.reject(&(elem(&1, 1) == 0))
        |> Enum.map_join(" ", fn {op, n} -> "#{op |> Atom.to_string() |> String.replace("server_", "")}x#{n}" end)

      IO.puts("  #{base}/#{id} #{description}: #{inspect(outcome)} #{extra}")
    end
  end

  defp run_class(ctx, class, name) do
    character = create(ctx, class)
    client = log_in(ctx, character)
    {client, _packets} = TestClient.collect(client, 1_500)
    client = TestClient.clear(client)

    target = yeti_in_front(character)
    {outcomes, client} = cast_all(client, character, target)
    TestClient.close(client)
    report(name, outcomes)
    outcomes
  end

  # -- the AMP-gated abilities ------------------------------------------------------------------
  #
  # SpellLevel rows of level 16 gated on an AMP (Prerequisite type 227). A level 25 character
  # with power to spare logs in without the AMPs, commits them over the wire (ClientCommitAmpSpec)
  # and casts what the server added to its spell book then.

  # [{spell4_id, amp_id}] of the class's AMP-gated rows
  defp gated_rows(class) do
    for entry <- Store.get_class_spell_levels(class),
        entry.prerequisiteId != 0,
        {:ok, %{prerequisiteTypeId0: 227, objectId0: amp}} <- [Store.get_prerequisite(entry.prerequisiteId)],
        do: {entry.spell4Id, amp}
  end

  # The gated AMPs plus enough AMPs of their categories' lower rings to open the rings they sit in.
  defp amp_list(class, gated_amps) do
    categories =
      for amp <- gated_amps do
        {:ok, row} = BezgelorData.Amps.get(amp)
        row.eldanAugmentationCategoryId
      end

    fillers =
      for category <- Enum.uniq(categories) do
        candidates =
          class
          |> BezgelorData.Amps.catalog()
          |> Enum.filter(
            &(&1.eldanAugmentationCategoryId == category and &1.categoryTier <= 1 and
                &1.eldanAugmentationIdRequired == 0 and &1.item2IdUnlock == 0 and &1.id not in gated_amps)
          )
          |> Enum.sort_by(&{&1.categoryTier, &1.id})

        Enum.reduce_while(candidates, [], fn amp, acc ->
          if BezgelorData.Amps.category_power(acc, category, 1) >= 11, do: {:halt, acc}, else: {:cont, [amp.id | acc]}
        end)
      end

    List.flatten(fillers) ++ gated_amps
  end

  defp commit_packet(amps) do
    amps
    |> Enum.reduce(PacketWriter.new() |> PacketWriter.write_bits(length(amps), 7), &PacketWriter.write_uint16(&2, &1))
    |> PacketWriter.to_binary()
  end

  for {class, name} <- [{1, "Warrior"}, {2, "Engineer"}, {3, "Esper"}, {4, "Medic"}, {5, "Stalker"}, {7, "Spellslinger"}] do
    test "#{name} at level 25 casts the AMP-gated abilities once the AMPs are committed", ctx do
      class = unquote(class)
      character = create(ctx, class)
      gated = gated_rows(class)
      assert length(gated) == 3
      amps = amp_list(class, Enum.map(gated, &elem(&1, 1)))
      assert :ok = BezgelorData.Amps.validate(amps, %{class: class, level: 25, bonus_power: 100, unlocked: []})

      # power beyond the level's, so the rings open (the character page's admin does the same)
      state = %{BezgelorDb.ActionSets.new_state() | bonus_power: 100}
      :ok = BezgelorWorld.Ability.Persistence.save(character.id, state)
      on_exit(fn -> BezgelorWorld.Ability.Persistence.reset(character.id) end)

      client = log_in(ctx, character)
      {client, _packets} = TestClient.collect(client, 1_500)
      client = TestClient.clear(client)

      # Not in the spell book at entry
      at_entry = AbilityPackets.abilities(character, [])
      gated_bases = for {spell4, _amp} <- gated, do: AbilityPackets.spell4_base(spell4)
      assert Enum.all?(gated_bases, &(&1 not in at_entry))

      client = TestClient.send_packet(client, :client_commit_amp_spec, commit_packet(amps))
      {client, packets} = TestClient.collect(client, 4_000)
      names = Enum.map(packets, &elem(&1, 0))
      assert :server_amp_list in names
      # one ability item and spell update per gated ability, from the next Ability slot on
      assert Enum.count(names, &(&1 == :server_item_add)) == 3
      assert Enum.count(names, &(&1 == :server_spell_update)) == 3
      client = TestClient.clear(client)

      grown = AbilityPackets.abilities(character, amps)
      added = grown -- at_entry
      assert Enum.sort(added) == Enum.sort(gated_bases)

      abilities =
        for {spell4_id, _amp} <- gated do
          {:ok, spell4} = Store.get(:spells, spell4_id)
          # the session's list is the entry list with the new ones appended, in grant order
          index = length(at_entry) + Enum.find_index(added, &(&1 == spell4.base_spell_id))
          {spell4.base_spell_id, spell4, index}
        end

      target = yeti_in_front(character)
      {outcomes, client} = cast_all(client, character, target, abilities)
      TestClient.close(client)
      report(unquote(name) <> " (AMP-gated)", outcomes)

      assert length(outcomes) == 3
      assert Enum.all?(outcomes, &(elem(&1, 3) == :started)), inspect(outcomes)
    end
  end

  for {class, name} <- [{1, "Warrior"}, {2, "Engineer"}, {3, "Esper"}, {4, "Medic"}, {5, "Stalker"}, {7, "Spellslinger"}] do
    test "#{name} at level 25", ctx do
      outcomes = run_class(ctx, unquote(class), unquote(name))
      assert outcomes != []
      started = Enum.count(outcomes, &(elem(&1, 3) == :started))
      IO.puts("#{unquote(name)}: #{started} of #{length(outcomes)} started")
    end
  end
end
