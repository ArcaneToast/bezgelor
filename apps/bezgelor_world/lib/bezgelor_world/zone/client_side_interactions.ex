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

  @doc "The cast request for a unit's CSI activate spell."
  def request(spell4_id, unit_id),
    do: %{spell4_id: spell4_id, target_id: unit_id, user_initiated: false, csi_unit: unit_id}
end
