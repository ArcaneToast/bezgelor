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

  Before this, the window never opened. The activation counts when the spell
  succeeds on the unit (its Activate effect, `BezgelorWorld.Spell.Caster`), never at step 1.
  `config :bezgelor_world, :client_side_interactions, false` skips the window: a CSI
  unit is then treated as having no castable activate spell and counts when pressed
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

  The cast credits the activation itself when it succeeds (the spell's Activate
  effect, `BezgelorWorld.Spell.Caster`), and a quest-advancing spell (a mine's
  Disarm, QuestAdvanceObjective) counts the unit once with it.
  """
  @spec any_spell(Creatures.t(), non_neg_integer()) :: non_neg_integer() | nil
  def any_spell(zone_creatures, unit_id) do
    with %{entity: %{creature_id: creature_id}} when is_integer(creature_id) <-
           zone_creatures.creatures[unit_id],
         {:ok, creature} <- Store.get_creature_full(creature_id),
         id when id != nil <- first_activate_spell(creature),
         false <- not enabled?() and csi_spell?(id) do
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

  @doc """
  The cast request for a unit's activate spell. `client_cast_id` is the id of the
  client's own spell object (ClientActivateUnitCast's ClientSpellCastUniqueId), so a
  refusal reaches it (ServerSpellCastResult). The activation counts when the cast
  succeeds (`activate_unit`). Using a unit is not a player-pressed ability
  (`user_initiated` false: the global cooldown does not queue it, so freeing
  three survivors in a row works); a re-press of the same unit replaces the cast
  in flight (`Caster.cast/4`).
  """
  def request(spell4_id, unit_id, client_cast_id \\ 0),
    do: %{
      spell4_id: spell4_id,
      target_id: unit_id,
      user_initiated: false,
      activate_unit: unit_id,
      client_cast_id: client_cast_id
    }

  @doc """
  The unit's OTHER activate spell - not the ClientSideInteraction window one
  - when it is a normal cast worth showing: a yes to the window decides the
  action, the second spell's cast plays what the unit does (the Bramble Trap's
  break: window 33673, break 56669, a 4 s cast whose property-modifier effect
  is the animation the client plays; bez-nek). Its own Activate effect credits
  nothing new - the unit is already used, once per player.
  """
  @spec follow_up_spell(Creatures.t(), non_neg_integer()) :: non_neg_integer() | nil
  def follow_up_spell(zone_creatures, unit_id) do
    with %{entity: %{creature_id: creature_id}} when is_integer(creature_id) <-
           zone_creatures.creatures[unit_id],
         {:ok, creature} <- Store.get_creature_full(creature_id) do
      ids =
        for i <- 0..3,
            id = Map.get(creature, String.to_atom("spell4IdActivate0#{i}")) || 0,
            id > 0,
            do: id

      ids
      |> Enum.reject(&csi_spell?/1)
      |> Enum.find(&normal_cast?/1)
    else
      _ -> nil
    end
  end

  defp normal_cast?(spell4_id) do
    case Store.get(:spells, spell4_id) do
      {:ok, spell4} -> CastMethod.of(spell4) == CastMethod.normal()
      :error -> false
    end
  end
end
