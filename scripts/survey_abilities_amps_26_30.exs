# Survey of the abilities and AMPs of levels 26 to 30, as markdown on stdout.
#   cd apps/bezgelor_world && MIX_ENV=test mix run ../../scripts/survey_abilities_amps_26_30.exs
# Feeds docs/design/abilities-amps-26-30.md; nothing in it is typed by hand. For each class and
# level: the AMP power and tier points, the SpellLevel rows of the level (granted without the AMP,
# gate, effect verdict) and what the AMPs of the class offer at that power.
alias BezgelorData.{Amps, Names, Store, Abilities}
alias BezgelorProtocol.AbilityPackets
alias BezgelorWorld.Spell.EffectCoverage

classes = %{
  1 => "Warrior",
  2 => "Engineer",
  3 => "Esper",
  4 => "Medic",
  5 => "Stalker",
  7 => "Spellslinger"
}

levels = 26..30

proxied = fn
  %{dataBits08: 1} = e ->
    base = Map.get(e, :dataBits00, 0)

    case Enum.find(
           Store.list(:spells),
           &(&1.base_spell_id == base and Map.get(&1, :tier, 1) == 1)
         ) do
      nil -> nil
      s -> s.id
    end

  e ->
    Map.get(e, :dataBits00, 0)
end

# [{type, outcome}] of a spell and of its Proxy children (up to 3 deep)
collect = fn collect, id, depth, seen ->
  for e <- Store.get_spell4_effects(id), reduce: [] do
    acc ->
      type = Map.get(e, :effectType, 0)
      row = {type, EffectCoverage.outcome(e)}

      kids =
        with 26 <- type,
             child when is_integer(child) and child > 0 <- proxied.(e),
             true <- depth < 3 and child not in seen do
          collect.(collect, child, depth + 1, [child | seen])
        else
          _ -> []
        end

      acc ++ [row | kids]
  end
end

amp_name = fn amp ->
  case Amps.get(amp) do
    {:ok, a} ->
      Names.text(a.localizedTextIdTitle) ||
        with {:ok, sp} <- Store.get(:spells, a.spell4IdAugment),
             {:ok, b} <- Store.get_spell4_base(sp.base_spell_id) do
          Names.text(b.localizedTextIdName) || "?"
        else
          _ -> "?"
        end

    _ ->
      "?"
  end
end

gate_amps = fn
  0 ->
    []

  pid ->
    case Store.get_prerequisite(pid) do
      {:ok, p} ->
        for i <- 0..2,
            Map.get(p, :"prerequisiteTypeId#{i}", 0) == 227,
            do: Map.get(p, :"objectId#{i}")

      _ ->
        []
    end
end

witness = fn class, amps ->
  with set when is_list(set) <- BezgelorWorld.AmpWire.cheapest_set(class, amps),
       do: Amps.power_used(set)
end

IO.puts("## Power and points\n")
IO.puts("| Level | AMP power | Tier points |")
IO.puts("|---|---|---|")
for l <- levels, do: IO.puts("| #{l} | #{Abilities.amp_power(l)} | #{Abilities.tier_points(l)} |")

for {cid, cname} <- Enum.sort(classes) do
  IO.puts("\n## #{cname} (class #{cid})\n")

  IO.puts("### Abilities (SpellLevel rows, levels 26 to 30)\n")

  IO.puts(
    "| Level | Spell4 | Spell4Base | Name | Gate | Granted with no AMP | Granted with gate AMP | Effects (type:outcome) |"
  )

  IO.puts("|---|---|---|---|---|---|---|---|")

  for entry <- Store.get_class_spell_levels(cid), entry.characterLevel in levels do
    {:ok, s4} = Store.get(:spells, entry.spell4Id)
    base = s4.base_spell_id

    name =
      case Store.get_spell4_base(base) do
        {:ok, b} -> Names.text(b.localizedTextIdName) || "?"
        _ -> "?"
      end

    gates = gate_amps.(Map.get(entry, :prerequisiteId, 0))
    char = %{class: cid, level: entry.characterLevel, id: nil}
    plain = base in AbilityPackets.abilities(char, [])
    with_amps = base in AbilityPackets.abilities(char, gates)

    gate =
      cond do
        Map.get(entry, :prerequisiteId, 0) == 0 -> "none"
        gates == [] -> "prereq #{entry.prerequisiteId} (not an AMP)"
        true -> Enum.map_join(gates, ", ", &"AMP #{&1} #{amp_name.(&1)}")
      end

    effects =
      collect.(collect, entry.spell4Id, 0, [entry.spell4Id])
      |> Enum.map_join(" ", fn {t, o} -> "#{t}:#{o}" end)

    IO.puts(
      "| #{entry.characterLevel} | #{entry.spell4Id} | #{base} | #{name} | #{gate} | #{plain} | #{with_amps} | #{effects} |"
    )
  end

  IO.puts("\n### AMPs on offer by level\n")
  catalog = Enum.filter(Amps.catalog(cid), &(&1.powerCost > 0))
  witnesses = Map.new(catalog, &{&1.id, witness.(cid, [&1.id])})

  unhandled = fn amp ->
    amp.spell4IdAugment > 0 and
      Enum.any?(
        Store.get_spell4_effects(amp.spell4IdAugment),
        &(EffectCoverage.outcome(&1) == :unhandled)
      )
  end

  IO.puts(
    "| Level | Power | AMPs takeable at that power (witness cost <= power) | with an augment spell | whose augment has an unhandled effect row |"
  )

  IO.puts("|---|---|---|---|---|")

  for l <- levels do
    p = Abilities.amp_power(l)
    ok = Enum.filter(catalog, fn a -> (w = witnesses[a.id]) != nil and w <= p end)

    IO.puts(
      "| #{l} | #{p} | #{length(ok)} of #{length(catalog)} | #{Enum.count(ok, &(&1.spell4IdAugment > 0))} | #{Enum.count(ok, unhandled)} |"
    )
  end

  # AMPs a level 30 character (power 27) can take whose augment spell has a row nothing runs
  IO.puts(
    "\nAMPs takeable at power 27 whose augment spell has an unhandled effect row (AMP id name: effect types):\n"
  )

  for a <- catalog,
      a.spell4IdAugment > 0,
      (w = witnesses[a.id]) != nil and w <= Abilities.amp_power(30),
      types =
        for(
          e <- Store.get_spell4_effects(a.spell4IdAugment),
          EffectCoverage.outcome(e) == :unhandled,
          do: Map.get(e, :effectType)
        ),
      types != [] do
    IO.puts(
      "* #{a.id} #{amp_name.(a.id)} (power #{w}): #{types |> Enum.frequencies() |> inspect()}"
    )
  end

  # AMPs not takeable at the top of the band: no legal set found, or one costing more than the power
  top = Abilities.amp_power(30)
  none = Enum.count(catalog, &(witnesses[&1.id] == nil))
  over = Enum.count(catalog, &(witnesses[&1.id] != nil and witnesses[&1.id] > top))
  needs_item = Enum.count(catalog, &(&1.item2IdUnlock != 0))

  IO.puts(
    "\nNot takeable at power #{top}: #{none} with no legal set found (#{needs_item} of the catalog need an inlaid item), #{over} whose cheapest set found costs more than #{top}.\n"
  )

  IO.puts("### The AMP-gated abilities: cheapest legal set found, and the first level it fits\n")

  IO.puts("| AMP | Name | Ring | Witness power | First level it fits |")
  IO.puts("|---|---|---|---|---|")

  for entry <- Store.get_class_spell_levels(cid),
      amp <- gate_amps.(Map.get(entry, :prerequisiteId, 0)) do
    {:ok, a} = Amps.get(amp)
    w = witnesses[amp] || witness.(cid, [amp])
    first = if w, do: Enum.find(1..50, &(Abilities.amp_power(&1) >= w)), else: nil

    IO.puts(
      "| #{amp} | #{amp_name.(amp)} | #{a.categoryTier + 1} | #{w || "n/a"} | #{first || "n/a"} |"
    )
  end

  all_gates =
    for entry <- Store.get_class_spell_levels(cid),
        amp <- gate_amps.(Map.get(entry, :prerequisiteId, 0)),
        do: amp

  joint = witness.(cid, all_gates)
  first = if joint, do: Enum.find(1..50, &(Abilities.amp_power(&1) >= joint))

  pairs =
    for [a, b] <- [
          Enum.take(all_gates, 2),
          Enum.drop(all_gates, 1),
          [Enum.at(all_gates, 0), Enum.at(all_gates, 2)]
        ],
        do: {a, b}

  IO.puts("\nTwo gate AMPs together (witness power; the power at level 30 is #{top}):\n")

  for {a, b} <- pairs do
    w = witness.(cid, [a, b])
    first = if w, do: Enum.find(1..50, &(Abilities.amp_power(&1) >= w))

    IO.puts(
      "* #{amp_name.(a)} + #{amp_name.(b)}: #{w || "n/a"}, first level it fits #{first || "n/a"}"
    )
  end

  IO.puts(
    "\nAll #{length(all_gates)} gate AMPs together: witness power #{joint || "n/a"}, first level it fits #{first || "n/a"}."
  )
end
