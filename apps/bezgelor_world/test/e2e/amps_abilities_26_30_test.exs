defmodule BezgelorWorld.E2E.AmpsAbilities26To30Test do
  @moduledoc """
  Levels 26 to 30 of the six classes in both factions, one level at a time over the real wire
  (docs/design/abilities-amps-26-30.md). The band grants no new ability (SpellLevel has no row at
  levels 26 to 30), so what is checked is the level-up path, the AMP power and the AMP-gated pair:

    * a level 25 character is raised to 26, 27, 28, 29 and 30 with the GM `character level` command;
      at each level the tier points and the AMP power update are the formula's and no ability arrives;
    * at each level a set of AMPs spending exactly the level's power is accepted, one power over refused;
    * at level 28 (power 25) a set holding two of the three AMP-gated abilities (26 power) is refused;
      at level 29 (power 26) it is accepted, both abilities arrive (two `ServerItemAdd`) and are in the
      zone's list, and all three together (39 power) stay refused;
    * at level 30 both gated abilities are cast at a yeti, and the pair set grown to 27 is accepted.

  Excluded from the default suite with `:sweep` (and by `:database` when PostgreSQL is absent):
  `mix test test/e2e/amps_abilities_26_30_test.exs --include sweep`.
  """

  use BezgelorDb.DataCase

  alias BezgelorData.{Abilities, Amps, Store}
  alias BezgelorDb.{Accounts, Inventory, Realms}
  alias BezgelorProtocol.{AbilityPackets, PacketWriter, TcpListener}
  alias BezgelorWorld.{TestClient, Zone}

  import BezgelorWorld.AmpWire

  @moduletag :sweep
  @moduletag timeout: 1_800_000

  @classes [
    {1, "Warrior"},
    {2, "Engineer"},
    {3, "Esper"},
    {4, "Medic"},
    {5, "Stalker"},
    {7, "Spellslinger"}
  ]
  @factions [{166, "Exile"}, {167, "Dominion"}]

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_amps_26_30_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_amps_26_30_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_amps_26_30_listener)}
  end

  setup do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)
    # the database holds the action sets and the credits (the zone tests use the memory store)
    Application.put_env(:bezgelor_world, :ability_store, :db)

    on_exit(fn ->
      Application.delete_env(:bezgelor_world, :gm_commands_for_all)
      Application.put_env(:bezgelor_world, :ability_store, :memory)
    end)

    email = "amps2630#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    realm =
      List.first(Realms.list_realms()) ||
        elem(
          Realms.create_realm(%{name: "E2E", address: "127.0.0.1", port: 24000, type: :pve}),
          1
        )

    {:ok, account: account, email: email, session_key: session_key, realm: realm}
  end

  # -- helpers -------------------------------------------------------------------------------------

  defp zone_info(character) do
    pid = GenServer.whereis(Zone.Instance.via_tuple(426, 1))
    :sys.get_state(pid).player_info[BezgelorCore.EntityId.player(character.id)]
  end

  defp credits(character), do: Inventory.money(character.id)[1]

  # Everything the server sends for one request: wait for `opcode`, then a moment for the rest.
  # Returns the client (inbox cleared) and the packets, the awaited one included.
  defp settle(client, opcode) do
    {client, payload} = TestClient.expect(client, opcode, 60_000)
    {client, rest} = TestClient.collect(client, 1_500)
    {TestClient.clear(client), [{opcode, payload} | rest]}
  end

  defp count(packets, opcode), do: Enum.count(packets, &(elem(&1, 0) == opcode))
  defp payload(packets, opcode), do: for({^opcode, data} <- packets, do: data) |> List.last()

  defp level_to(client, level) do
    {client, packets} = settle(chat(client, "!character level #{level}"), :server_ability_points)
    {client, packets}
  end

  defp commit(client, amps) do
    client = TestClient.send_packet(client, :client_commit_amp_spec, commit_packet(amps))
    {client, packets} = settle(client, :server_amp_list)
    {0, listed} = decode_amp_list(payload(packets, :server_amp_list))
    {client, packets, listed}
  end

  defp respec(client, type, value) do
    bits =
      PacketWriter.new()
      |> PacketWriter.write_bits(0, 3)
      |> PacketWriter.write_bits(type, 3)
      |> PacketWriter.write_uint32(value)

    client = TestClient.send_packet(client, :client_respec_amps, PacketWriter.to_binary(bits))
    settle(client, :server_amp_list)
  end

  # The AMPs the bot would take with the power it has: cheapest ring first, any that is legal and
  # fits, so a set that grows with the level. The class's gate AMPs are left out (they grant
  # abilities), as are AMPs without an augment spell or that need an inlaid item.
  defp spend(class, level, taken) do
    gates = for {_spell4, amp} <- gated_rows(class), do: amp
    ctx = %{class: class, level: level, bonus_power: 0, unlocked: []}

    class
    |> Amps.catalog()
    |> Enum.filter(
      &(&1.powerCost > 0 and &1.spell4IdAugment != 0 and &1.item2IdUnlock == 0 and
          &1.id not in gates)
    )
    |> Enum.sort_by(&{&1.categoryTier, &1.powerCost, &1.id})
    |> Enum.reduce(taken, fn amp, taken ->
      if amp.id in taken or Amps.validate(taken ++ [amp.id], ctx) != :ok,
        do: taken,
        else: taken ++ [amp.id]
    end)
  end

  # An AMP that would take the set one power over the level's, otherwise legal.
  defp over_power(class, level, taken) do
    ctx = %{class: class, level: level, bonus_power: 0, unlocked: []}

    class
    |> Amps.catalog()
    |> Enum.filter(&(&1.powerCost > 0 and &1.item2IdUnlock == 0 and &1.id not in taken))
    |> Enum.find_value(fn amp ->
      case Amps.validate(taken ++ [amp.id], ctx) do
        {:error, :not_enough_power, nil} -> taken ++ [amp.id]
        _ -> nil
      end
    end)
  end

  defp base_of(spell4_id), do: AbilityPackets.spell4_base(spell4_id)

  # The Spell4 ids of the lasting augment spells a set should put on the player: the AMPs' own, less
  # the abilities that five gate AMPs name as their augment (the player casts those).
  defp augment_spells(class, amps) do
    abilities = for {spell4, _amp} <- gated_rows(class), do: spell4
    BezgelorWorld.Zone.SpecHooks.amp_spells(amps) -- abilities
  end

  # What the server holds for the player after a step; asserts the zone's view against the rules.
  defp check_state(character, class, level, amps) do
    info = zone_info(character)
    assert info.spec.sets[0].amps == amps
    gated = for {spell4, amp} <- gated_rows(class), do: {base_of(spell4), amp}

    # the ability list (slots removed by an AMP are nil, the rest keep their place)
    expected = AbilityPackets.abilities(%{class: class, level: level, id: nil}, amps)
    assert Enum.sort(AbilityPackets.present(info.spells.abilities)) == Enum.sort(expected)

    for {base, amp} <- gated do
      assert base in expected == amp in amps,
             "gate AMP #{amp}: ability #{base} in list #{inspect(base in expected)}"
    end

    info
  end

  defp assert_auras(info, class, _level, amps) do
    on_player = info.auras |> Map.values() |> Enum.map(& &1.spell4_id)

    for spell4 <- augment_spells(class, amps) do
      effects = Store.get_spell4_effects(spell4)

      # A lasting property modifier (0x0B) must be on the player; the others are reported.
      if Enum.any?(effects, &(Map.get(&1, :effectType) == 0x0B)),
        do: assert(spell4 in on_player, "augment spell #{spell4} is not on the player")
    end
  end

  # the ungated abilities SpellLevel grants at a level (Spell4Base ids)
  defp new_at(class, level) do
    for e <- Store.get_class_spell_levels(class),
        e.characterLevel == level,
        e.prerequisiteId == 0,
        uniq: true,
        do: base_of(e.spell4Id)
  end

  # a level step: points, power update, and the abilities that arrive
  defp step(client, character, class, level, amps) do
    {client, packets} = level_to(client, level)
    points = Abilities.tier_points(level)

    assert {^points, ^points} =
             packets |> payload(:server_ability_points) |> decode_ability_points()

    assert 0 = packets |> payload(:server_amp_power_update) |> decode_amp_power()
    assert Abilities.amp_power(level) == level - 3
    new = new_at(class, level)
    assert count(packets, :server_item_add) == length(new)
    assert count(packets, :server_spell_update) == length(new)
    info = check_state(character, class, level, amps)

    if new != [],
      do: assert(Enum.take(info.spells.abilities, -length(new)) |> Enum.sort() == Enum.sort(new))

    {client, info}
  end

  # a set spending exactly the level's power: accepted, no charge, auras on the player; one over: refused
  defp spend_all(client, character, class, level, from) do
    full = spend(class, level, from)
    power = Abilities.amp_power(level)

    assert Amps.power_used(full) == power,
           "greedy set spends #{Amps.power_used(full)} of #{power}"

    before = credits(character)
    {client, packets, listed} = commit(client, full)
    assert Enum.sort(listed) == Enum.sort(full)
    assert credits(character) == before, "growing the set is free"
    assert count(packets, :server_item_add) == 0
    info = check_state(character, class, level, full)
    assert_auras(info, class, level, full)

    {client, _packets, listed} = commit(client, over_power(class, level, full))
    assert listed == full
    check_state(character, class, level, full)
    {client, full}
  end

  defp run_class(ctx, class, name, faction) do
    gated = gated_rows(class)
    assert length(gated) == 3
    [{s1, g1}, {s2, g2}, {_s3, g3}] = gated
    pair = cheapest_set(class, [g1, g2])
    triple = cheapest_set(class, [g1, g2, g3])
    assert Amps.power_used(pair) == 26
    assert Amps.power_used(triple) == 39

    character = create(ctx, class, level: 25, faction: faction)
    {:ok, _} = Inventory.modify_currency(character.id, :gold, 1_000_000)

    client = log_in(ctx, character)
    {client, login} = TestClient.collect(client, 2_000)
    assert {16, 16} = login |> payload(:server_ability_points) |> decode_ability_points()
    client = TestClient.clear(client)
    check_state(character, class, 25, [])

    # no row of the band grants an ability
    for level <- 26..30, do: assert(new_at(class, level) == [])

    # ---- levels 26 and 27: power 23 and 24, points 17 and 18; the set grows to the level's power ------
    {client, _} = step(client, character, class, 26, [])
    {client, held} = spend_all(client, character, class, 26, [])
    {client, _} = step(client, character, class, 27, held)
    {client, held} = spend_all(client, character, class, 27, held)

    # ---- level 28: power 25; the pair (26) is one over and refused, no ability arrives -----------------------
    {client, _} = step(client, character, class, 28, held)
    {client, held} = spend_all(client, character, class, 28, held)
    {client, packets, listed} = commit(client, pair)
    assert listed == held
    assert count(packets, :server_item_add) == 0
    check_state(character, class, 28, held)

    # ---- level 29: power 26; the pair is accepted, both abilities arrive and sit in the list ----------------
    {client, _} = step(client, character, class, 29, held)
    before = credits(character)
    {client, packets, listed} = commit(client, pair)
    assert Enum.sort(listed) == Enum.sort(pair)
    assert count(packets, :server_item_add) == 2
    info = check_state(character, class, 29, pair)
    assert base_of(s1) in info.spells.abilities
    assert base_of(s2) in info.spells.abilities
    # replacing a set is a respec of the old one: charged, or free when it only adds (no check on price)
    assert credits(character) <= before
    {client, held} = spend_all(client, character, class, 29, pair)
    assert held == pair

    # all three together are far over the power
    {client, packets, listed} = commit(client, triple)
    assert Enum.sort(listed) == Enum.sort(pair)
    assert count(packets, :server_item_add) == 0
    check_state(character, class, 29, pair)

    # ---- level 30: power 27, points 21; the pair set grows by one power; both abilities are cast ----------
    {client, _} = step(client, character, class, 30, pair)
    {client, full} = spend_all(client, character, class, 30, pair)
    assert Amps.power_used(full) == 27
    {client, _} = TestClient.collect(client, 500)
    client = TestClient.clear(client)
    info = check_state(character, class, 30, full)

    abilities =
      for {spell4_id, _amp} <- [{s1, g1}, {s2, g2}],
          {:ok, spell4} <- [Store.get(:spells, spell4_id)],
          index = Enum.find_index(info.spells.abilities, &(&1 == spell4.base_spell_id)),
          is_integer(index),
          do: {spell4.base_spell_id, spell4, index}

    assert length(abilities) == 2
    target = yeti_in_front(character)
    {outcomes, client} = cast_all(client, character, target, abilities)
    TestClient.close(client)

    IO.puts("\n#{name} (#{faction}):")

    for {base, id, description, outcome, _ops, _hits} <- outcomes,
        do: IO.puts("  #{base}/#{id} #{description}: #{inspect(outcome)}")

    assert Enum.all?(outcomes, &(elem(&1, 3) == :started)), inspect(outcomes)
  end

  for {class, name} <- @classes, {faction, faction_name} <- @factions do
    test "#{name} (#{faction_name}) from level 25 to 30, one level at a time", ctx do
      run_class(ctx, unquote(class), unquote(name), unquote(faction))
    end
  end
end
