defmodule BezgelorWorld.DayOne.SpellTraceTest do
  @moduledoc """
  The per-cast trace of the day-one bot's SpellSuccess objectives: the units a ServerSpellGo hit
  (`BezgelorWorld.DayOne.Wire.spell_go/1`, read from the bytes the server's own writer makes) and what
  one cast did (`BezgelorWorld.DayOne.Bot.cast_trace_of/3`): our spells started, the units they hit and
  the refusals of the press.
  """
  use ExUnit.Case, async: true

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerSpellGo
  alias BezgelorWorld.DayOne.{Bot, Wire}

  @me 500
  @press 7

  defp spell_go(server_id, targets) do
    {:ok, writer} =
      ServerSpellGo.write(
        %ServerSpellGo{server_unique_id: server_id, primary_destination: {1.0, 2.0, 3.0}, target_infos: targets},
        PacketWriter.new()
      )

    {:server_spell_go, PacketWriter.to_binary(writer)}
  end

  defp target(unit, effects \\ []), do: %{unit_id: unit, effects: effects}

  defp damage_effect(id),
    do: %{spell4_effect_id: id, effect_unique_id: id, damage: %{raw_damage: 50, adjusted_damage: 40}}

  defp plain_effect(id), do: %{spell4_effect_id: id, effect_unique_id: id}

  # ServerSpellStart's head: server cast id, Spell4 18, root 18, parent 18, caster.
  defp spell_start(server_id, spell, caster, root \\ 0),
    do: {:server_spell_start, Wire.bits([{server_id, 32}, {spell, 18}, {root, 18}, {0, 18}, {caster, 32}, {0, 8}])}

  defp confirm(client_id, server_id), do: {:server_spell_confirm_cast, <<client_id::little-32, server_id::little-32, 0::32>>}

  defp cast_result(client_id, spell, code),
    do: {:server_spell_cast_result, Wire.bits([{client_id, 32}, {spell, 18}, {code, 9}, {0, 5}])}

  describe "Wire.spell_go/1" do
    test "reads the server cast id and every unit hit, past effects with and without results" do
      {_, data} =
        spell_go(42, [
          target(1001, [damage_effect(1), plain_effect(2)]),
          target(1002),
          target(1003, [plain_effect(3)])
        ])

      assert Wire.spell_go(data) == {42, [1001, 1002, 1003]}
    end

    test "a cast that hit nothing" do
      {_, data} = spell_go(9, [])
      assert Wire.spell_go(data) == {9, []}
    end
  end

  describe "Bot.cast_trace_of/3" do
    test "the hits of our casts, a Proxy's child among them, not of other units' casts" do
      packets = [
        confirm(@press, 70),
        spell_start(70, 30_283, @me),
        spell_start(71, 46_291, @me, 30_283),
        spell_start(80, 999, 600),
        spell_go(70, [target(@me)]),
        spell_go(71, [target(2001, [plain_effect(5)]), target(2002)]),
        spell_go(80, [target(3001)])
      ]

      trace = Bot.cast_trace_of(packets, @me, @press)

      assert trace.spells == [30_283, 46_291]
      assert trace.hits == [@me, 2001, 2002]
      assert trace.refused == []
    end

    test "a refused press shows its codes and no hits" do
      trace = Bot.cast_trace_of([cast_result(@press, 34_435, 0x0F), cast_result(@press + 1, 1, 0x0E)], @me, @press)

      assert trace == %{spells: [], hits: [], refused: [0x0F]}
    end

    test "a confirmed cast without a ServerSpellStart of ours still gives its hits" do
      trace = Bot.cast_trace_of([confirm(@press, 90), spell_go(90, [target(4001)])], @me, @press)

      assert trace.hits == [4001]
    end
  end
end
