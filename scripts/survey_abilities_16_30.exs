# Survey of the SpellLevel rows at levels 16-30, as markdown on stdout.
#   cd apps/bezgelor_world && mix run ../../scripts/survey_abilities_16_30.exs
# Feeds docs/research/*-abilities-16-30.md; nothing in it is typed by hand.
alias BezgelorData.{Names, Store}
alias BezgelorWorld.Spell.EffectCoverage

classes = %{1 => "Warrior", 2 => "Engineer", 3 => "Esper", 4 => "Medic", 5 => "Stalker", 7 => "Spellslinger"}

# Proxy (26): dataBits00 is the proxied Spell4 (dataBits08 == 1: a Spell4Base at tier 1).
proxied = fn
  %{dataBits08: 1} = e ->
    base = Map.get(e, :dataBits00, 0)

    case Enum.find(Store.list(:spells), &(&1.base_spell_id == base and Map.get(&1, :tier, 1) == 1)) do
      nil -> nil
      s -> s.id
    end

  e ->
    Map.get(e, :dataBits00, 0)
end

# [{type, outcome, depth}] for a spell and its Proxy children (depth up to 3).
collect = fn collect, id, depth, seen ->
  for e <- Store.get_spell4_effects(id), reduce: [] do
    acc ->
      type = Map.get(e, :effectType, 0)
      row = {type, EffectCoverage.outcome(e), depth}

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

fmt = fn rows ->
  own = for {t, o, 0} <- rows, do: "#{t}:#{o}"
  kids = for {t, o, d} <- rows, d > 0, do: "#{t}:#{o}"
  {Enum.join(own, " "), Enum.join(kids, " ")}
end

amp_gate = fn
  0 ->
    nil

  pid ->
    case Store.get_prerequisite(pid) do
      {:ok, p} ->
        found =
          for i <- 0..2, Map.get(p, String.to_atom("prerequisiteTypeId#{i}"), 0) == 227 do
            amp = Map.get(p, String.to_atom("objectId#{i}"), 0)

            title =
              case Store.get_eldan_augmentation(amp) do
                {:ok, a} ->
                  Names.text(a.localizedTextIdTitle) ||
                    case Store.get(:spells, a.spell4IdAugment) do
                      {:ok, sp} ->
                        case Store.get_spell4_base(sp.base_spell_id) do
                          {:ok, b} -> Names.text(b.localizedTextIdName) || "?"
                          _ -> "?"
                        end

                      _ ->
                        "?"
                    end

                _ ->
                  "?"
              end

            "AMP #{amp} #{title}"
          end

        if found == [], do: "prereq #{pid} (not 227)", else: Enum.join(found, ", ")

      _ ->
        "prereq #{pid} (missing)"
    end
end

all =
  for {cid, cname} <- classes,
      entry <- Store.get_class_spell_levels(cid),
      entry.characterLevel in 16..30 do
    {:ok, s4} = Store.get(:spells, entry.spell4Id)
    base = s4.base_spell_id

    name =
      case Store.get_spell4_base(base) do
        {:ok, b} -> Names.text(b.localizedTextIdName) || "?"
        _ -> "?"
      end

    rows = collect.(collect, entry.spell4Id, 0, [entry.spell4Id])

    %{
      class: cid,
      cname: cname,
      level: entry.characterLevel,
      spell4: entry.spell4Id,
      base: base,
      name: name,
      gate: amp_gate.(Map.get(entry, :prerequisiteId, 0)),
      rows: rows,
      unhandled?: Enum.any?(rows, &(elem(&1, 1) == :unhandled))
    }
  end

for {cid, cname} <- Enum.sort(classes) do
  IO.puts("\n### #{cname} (class #{cid})\n")
  IO.puts("| Level | Spell4 | Spell4Base | Name | Gate | Effects (type:outcome) | Proxy children |")
  IO.puts("|---|---|---|---|---|---|---|")

  for a <- all, a.class == cid do
    {own, kids} = fmt.(a.rows)
    IO.puts("| #{a.level} | #{a.spell4} | #{a.base} | #{a.name} | #{a.gate || "none"} | #{own} | #{kids} |")
  end
end

IO.puts("\n<!-- SUMMARY -->")

for lv <- [16..20, 21..25, 26..30] do
  rs = Enum.filter(all, &(&1.level in lv))

  IO.puts(
    "levels #{inspect(lv)}: rows #{length(rs)}, ungated #{Enum.count(rs, &is_nil(&1.gate))}, gated #{Enum.count(rs, & &1.gate)}, " <>
      "unhandled(any) #{Enum.count(rs, & &1.unhandled?)}, unhandled among ungated #{Enum.count(rs, &(is_nil(&1.gate) and &1.unhandled?))}"
  )
end

IO.puts("total rows #{length(all)}")

IO.puts(
  "unhandled types: " <>
    inspect(for(a <- all, {t, :unhandled, _} <- a.rows, do: t) |> Enum.frequencies())
)

IO.puts("unhandled rows detail:")

for a <- all, a.unhandled? do
  IO.puts("  #{a.cname} L#{a.level} #{a.name} gate=#{a.gate || "none"} " <> inspect(for({t, :unhandled, d} <- a.rows, do: {t, d})))
end

IO.puts(
  "distinct base ungated 16-25: " <>
    "#{all |> Enum.filter(&(is_nil(&1.gate) and &1.level <= 25)) |> Enum.uniq_by(&{&1.class, &1.base}) |> length()}"
)
