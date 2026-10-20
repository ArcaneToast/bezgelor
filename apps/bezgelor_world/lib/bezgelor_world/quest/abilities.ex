defmodule BezgelorWorld.Quest.Abilities do
  @moduledoc """
  Quest abilities: the spells a SpellSuccess objective asks the player to cast
  ("Release Saved critters in a safe place": Spell4 34448 "Q6674 Releasing
  Critters").

  For most of them no client table says how the player gets them: of the 28
  SpellSuccess objectives of the level 1-15 quests, 19 have no link at all; 3
  are the Proxy of a spell nothing grants (Moodoo Voodoo's 46291, cast by
  34610), 3 are in an ActionBarShortcutSet, 2 are cast by the quest's own item
  (A Freebot Puzzle: ItemSpecial `spell4IdOnActivate` 25306) and 1 by another
  item (docs/research/2026-10-20-quest-ability-links.md). But the client has a
  message for it: ServerQuestSpellShortcut (0x0176). Its handler
  (0x1403b9fb0) files the spell under (spell, reason, source), fires
  `AddSpellShortcut`, and the quest tracker draws "Use quest ability" with the
  `CastObjectiveAbility` key on the quest (reason 1, source = quest id) or on
  one objective (reason 2, source = QuestObjective id). The key sends
  ClientCastObjectiveAbility (0x009D) naming the Spell4 id. NexusForever has
  both messages but no code for either.

  So the design (docs/design/designed-values.md, "Quest abilities"): while a
  quest is Accepted, every unfinished SpellSuccess objective of it
  (QuestObjectiveType 11, 13, 35, 36; `data` the Spell4 id) is a shortcut on
  that objective (a sequential objective waits until those before it are
  done); the shortcut goes when the objective is done or the quest ends.
  ClientCastObjectiveAbility casts the spell only if it is one of those.

  Pure: `wanted/1` is the set of `{spell4_id, objective_id}` a quest log
  calls for; `packets/2` turns a change of that set into packets.
  """

  alias BezgelorProtocol.Packets.World.ServerQuestSpellShortcut
  alias BezgelorWorld.Quest.{Info, QuestLog}

  @spell_success_types [11, 13, 35, 36]

  @type shortcut :: {spell4_id :: non_neg_integer(), objective_id :: non_neg_integer()}

  @doc "QuestObjectiveTypes whose `data` is a Spell4 id the player must cast."
  def spell_success_types, do: @spell_success_types

  @doc "The shortcuts `log` calls for: unfinished SpellSuccess objectives of Accepted quests."
  @spec wanted(QuestLog.t()) :: MapSet.t(shortcut())
  def wanted(log) do
    accepted = QuestLog.state(:accepted)

    for quest <- QuestLog.active(log),
        quest.state == accepted,
        {:ok, info} <- [Info.get(quest.id)],
        {o, index} <- Enum.with_index(info.objectives),
        o.type in @spell_success_types and o.data > 0,
        Enum.at(quest.objectives, index, 0) < Info.max_progress(o),
        QuestLog.can_update?(quest, info, o, index),
        into: MapSet.new(),
        do: {o.data, o.id}
  end

  @doc "Whether the player may cast quest spell `spell4_id` now."
  @spec allowed?(QuestLog.t(), non_neg_integer()) :: boolean()
  def allowed?(log, spell4_id), do: Enum.any?(wanted(log), fn {spell, _} -> spell == spell4_id end)

  @doc """
  ServerQuestSpellShortcut packets (`{:player, opcode, binary}`, as
  `BezgelorWorld.Zone.PlayerQuests` returns them) for the change from `old` to
  `new`: removals first, then additions.
  """
  @spec packets(MapSet.t(shortcut()), MapSet.t(shortcut())) :: [{:player, atom(), binary()}]
  def packets(old, new) do
    removed = MapSet.difference(old, new) |> Enum.sort()
    added = MapSet.difference(new, old) |> Enum.sort()
    Enum.map(removed, &packet(&1, false)) ++ Enum.map(added, &packet(&1, true))
  end

  @doc "All shortcuts of `log` as add packets (world entry)."
  @spec entry_packets(QuestLog.t()) :: [{atom(), binary()}]
  def entry_packets(log),
    do: for({:player, opcode, data} <- packets(MapSet.new(), wanted(log)), do: {opcode, data})

  defp packet({spell4_id, objective_id}, add) do
    packet = %ServerQuestSpellShortcut{
      spell4_id: spell4_id,
      reason: ServerQuestSpellShortcut.reason_objective(),
      source_id: objective_id,
      add: add
    }

    {:ok, writer} = ServerQuestSpellShortcut.write(packet, BezgelorProtocol.PacketWriter.new())
    {:player, ServerQuestSpellShortcut.opcode(), BezgelorProtocol.PacketWriter.to_binary(writer)}
  end
end
