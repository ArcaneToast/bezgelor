defmodule BezgelorProtocol.AbilityPacketsTest do
  use ExUnit.Case, async: true

  alias BezgelorProtocol.AbilityPackets

  @warrior %{id: 1, class: 1, level: 1}

  test "a level 1 Warrior knows its LAS abilities and class spells (Spell4Base ids)" do
    abilities = AbilityPackets.abilities(@warrior)

    # Relentless Strikes, Rampage, Kick (SpellLevel, level 1)
    for base <- [18309, 37968, 38017], do: assert(base in abilities)
    # Stances (innate active/passive), Sword Strike (primary attack), Punch (unarmed)
    for base <- [30828, 30978, 29035, 29041, 35927, 12928, 12929], do: assert(base in abilities)
    assert abilities == Enum.uniq(abilities)
  end

  test "default action set puts the level 1 abilities in slots 0..2" do
    assert AbilityPackets.default_action_set(@warrior) == %{0 => 18309, 1 => 37968, 2 => 38017}
  end

  test "initial packets: one item per ability, then book, points, 4 action sets, 4 amp lists, cooldowns" do
    packets = AbilityPackets.initial_packets(@warrior)
    opcodes = Enum.map(packets, &elem(&1, 0))
    item_count = length(AbilityPackets.abilities(@warrior))

    assert Enum.take(opcodes, item_count) == List.duplicate(:server_item_add, item_count)

    assert Enum.drop(opcodes, item_count) ==
             [:server_ability_book, :server_ability_points] ++
               List.duplicate(:server_action_set, 4) ++
               List.duplicate(:server_amp_list, 4) ++ [:server_cooldown_list]
  end
end
