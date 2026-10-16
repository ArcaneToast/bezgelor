defmodule BezgelorWorld.Zone.ClientSideInteractions do
  @moduledoc """
  Units whose activate spell is a ClientSideInteraction (Spell4Base castMethod
  5: a yes/no prompt, a keypad, a memory or rapid-tap minigame; 1,011
  Creature2 rows, the New Player Experience's Departures Terminals among
  them).

  The client's flow (decompiled; docs/research/2026-10-11-npe.md):

    1. right-click: ClientActivateUnitCast {cast id, unit id};
    2. the server starts the activate spell as the player's cast: only
       ServerSpellStart opens the CSI window (0x1405a51a0 -> 0x14053dd00, castMethod 5,
       caster = the player);
    3. the player answers: ClientSpellClientSideInteraction {server cast id,
       response u3, base spell + 1};
    4. the server finishes the cast; on success the activation counts (quest
       objectives such as SucceedCSI, scripts' `on_activate`), otherwise the
       cast fails (ClientSideInteractionFail).

  Before this, the activation counted at step 1 and the window never opened.
  `config :bezgelor_world, :client_side_interactions, false` restores that
  (a fallback while the flow awaits client verification).

  Response 2 is success (NexusForever: "value of 2 or 0"; the client's yes/no
  window calls `CSIsLib.CSIProcessInteraction(true | false)`).
  """

  alias BezgelorData.Store
  alias BezgelorWorld.Spell.CastMethod
  alias BezgelorWorld.Zone.Creatures

  @client_side_interaction 5
  @success 2

  @doc "Is the CSI flow on (config, default true)?"
  def enabled?, do: Application.get_env(:bezgelor_world, :client_side_interactions, true)

  @doc "The response code of a successful interaction."
  def success?(response), do: response == @success

  @doc "The unit's CSI activate spell (Spell4 id), or nil (not a creature, no CSI spell, flow off)."
  @spec spell(Creatures.t(), non_neg_integer()) :: non_neg_integer() | nil
  def spell(zone_creatures, unit_id) do
    with true <- enabled?(),
         %{entity: %{creature_id: creature_id}} when is_integer(creature_id) <- zone_creatures.creatures[unit_id],
         {:ok, creature} <- Store.get_creature_full(creature_id) do
      Enum.find_value(0..3, fn i ->
        id = Map.get(creature, String.to_atom("spell4IdActivate0#{i}")) || 0
        if id > 0 and csi_spell?(id), do: id
      end)
    else
      _ -> nil
    end
  end

  defp csi_spell?(spell4_id) do
    case Store.get(:spells, spell4_id) do
      {:ok, spell4} -> CastMethod.of(spell4) == @client_side_interaction
      _ -> false
    end
  end

  @doc """
  The unit's first activate spell (Spell4 id) when it is a normal cast worth
  casting on activation, or nil. A unit whose activate spell is a normal cast
  (the Hoverboard Projector's 86744, castMethod 0) is cast by the player on
  activation, so its effects run (the hoverboard's SummonMount proxy grants
  and summons the board).

  Spells carrying a QuestAdvanceObjective effect (a mine's Disarm spell) are
  excluded: the activation path (PlayerQuests.activated, once per player,
  with the unit hidden once used) owns objective credit, and casting would
  credit the objective twice.
  """
  @spec any_spell(Creatures.t(), non_neg_integer()) :: non_neg_integer() | nil
  def any_spell(zone_creatures, unit_id) do
    with %{entity: %{creature_id: creature_id}} when is_integer(creature_id) <-
           zone_creatures.creatures[unit_id],
         {:ok, creature} <- Store.get_creature_full(creature_id),
         id when id != nil <- first_activate_spell(creature),
         false <- quest_crediting_spell?(id) do
      id
    else
      _ -> nil
    end
  end

  defp first_activate_spell(creature) do
    Enum.find_value(0..3, fn i ->
      id = Map.get(creature, String.to_atom("spell4IdActivate0#{i}")) || 0
      if id > 0, do: id
    end)
  end

  # QuestAdvanceObjective is 0x2A: the spell credits a quest objective itself.
  defp quest_crediting_spell?(spell4_id) do
    Store.get_spell4_effects(spell4_id)
    |> Enum.any?(&((Map.get(&1, :effectType) || 0) == 0x2A))
  end

  @doc "The cast request for a unit's CSI activate spell."
  def request(spell4_id, unit_id),
    do: %{spell4_id: spell4_id, target_id: unit_id, user_initiated: false, csi_unit: unit_id}
end
