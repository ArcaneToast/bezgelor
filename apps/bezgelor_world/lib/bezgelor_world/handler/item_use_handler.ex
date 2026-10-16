defmodule BezgelorWorld.Handler.ItemUseHandler do
  @moduledoc """
  ClientItemUse (0x0943), NexusForever `ClientItemUseHandler`: the player uses an
  item. Quest items, path items, mount items and consumables all go through the
  same steps:

    1. the item at the packet's location (any container the player may reach)
       and its ItemSpecial (`BezgelorData.Store.get_item_special/1`, Item2's
       itemSpecialId00); an item or special that isn't there, a special that
       casts nothing on use, or an item with nothing left is answered with a
       refused cast (ServerSpellCastResult, "spell unknown", carrying the client's
       CastingId so it drops the cast it made);
    2. the special's prerequisite (`BezgelorWorld.Spell.Prerequisite`), checked in
       the player's zone; not met is NexusForever's GenericError UnlockItemFailed
       plus the refused cast;
    3. the Spell4IdOnActivate is cast through the zone's normal cast path
       (`Zone.Instance.use_item/5`) at the packet's target. A cast the caster refuses
       (still on cooldown, global cooldown, costs) is answered by the caster with
       ServerSpellCastResult; a second press while a cast of the same item is going
       is refused the same way (it would cancel and restart the cast).
    4. the item is used up (`BezgelorWorld.ItemUse`, NexusForever `Inventory.ItemUse`:
       a charge or one of the stack; an item with neither, a quest clicky, costs
       nothing) when the cast executes, not when it starts: a cast that is
       cancelled or interrupted (the player moves) first costs nothing.

  An item that starts a quest (Item2 `quest2IdActivation`; "Use to start quest" in its tooltip)
  has no special: the client builds the offer from its own tables (there is no quest-offer
  message; `DialogSys.IsItemQuestGiver` marks the dialog) and accepting it sends ClientQuestAccept
  with the item's location (`BezgelorWorld.Zone.PlayerQuests.accept/5`). A ClientItemUse for it
  is ignored, not refused, so the client has no cast to cancel.

  The cooldown is the cast spell's own (Spell4.cooldown); ItemSpecial has no cooldown
  or charge columns.
  """
  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.{ClientItemUse, ServerGenericError, ServerSpellCastResult}
  alias BezgelorWorld.Bank.Access
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Inventory
  alias BezgelorWorld.Spell.Caster
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  # NexusForever GenericError.UnlockItemFailed (its handler's "confirm right error message" TODO).
  @unlock_item_failed 0x51

  @impl true
  def handle(payload, state) do
    case ClientItemUse.read(PacketReader.new(payload)) do
      {:ok, %ClientItemUse{} = use, _reader} ->
        session = state.session_data
        gate = Access.check(session, [use.location])

        InventoryHandler.run(state, "ClientItemUse", fn model ->
          with :ok <- gate,
               {:ok, item, special} <- find(model, use),
               :ok <- check_usable(model, item) do
            cast(model, item, special, use, session)
          else
            {:error, reason} when reason in [:no_special, :nothing_left] -> {:error, cast_result(use, 0, :spell_unknown)}
            {:error, reason} -> {:ignore, reason}
          end
        end)

      {:error, reason} ->
        {:error, reason}
    end
  end

  defp find(model, use) do
    case Inventory.get_item(model, use.location.location, use.location.bag_index) do
      %{item_id: item_id} = item ->
        case BezgelorData.Store.get_item_special(item_id) do
          %{spell4IdOnActivate: spell} = special when spell > 0 -> {:ok, item, special}
          # An item that starts a quest (Item2 quest2IdActivation) casts nothing: the client opens the
          # quest dialog itself and answers with ClientQuestAccept (an item location).
          _ -> if BezgelorData.Store.item_quest_activation(item_id) > 0, do: {:error, :quest_item}, else: {:error, :no_special}
        end

      _ ->
        {:error, :no_special}
    end
  end

  # NexusForever Inventory.ItemUse returns false when nothing is left; nothing is cast then.
  defp check_usable(model, item) do
    case Inventory.use_item(model, item) do
      {:ok, _} -> :ok
      {:error, reason} -> {:error, reason}
    end
  end

  defp cast(model, item, special, use, session) do
    request = %{
      spell4_id: special.spell4IdOnActivate,
      tier: 1,
      target_id: use.target_unit_id,
      client_cast_id: use.casting_id,
      position: use.position,
      item_use: %{
        guid: item.id,
        character_id: session[:character_id],
        zone: {session[:world_id], session[:instance_id] || 1},
        entity_guid: session[:entity_guid]
      }
    }

    zone = {session[:world_id], session[:instance_id] || 1}
    prerequisite = special.prerequisiteIdGeneric00

    case ZoneInstance.use_item(zone, session[:entity_guid], request, prerequisite, unit_extra(prerequisite, session)) do
      # Used up when the cast executes (BezgelorWorld.ItemUse).
      :started ->
        {:ok, model}

      :prerequisite ->
        {:error, [%ServerGenericError{error: @unlock_item_failed}, cast_result(use, special.spell4IdOnActivate, :spell_unknown)]}

      # A cast of this item is going on: the same answer as a spell still on cooldown.
      :in_flight ->
        {:error, cast_result(use, special.spell4IdOnActivate, :spell_cooldown)}

      # The caster has told the client why (ServerSpellCastResult).
      :refused ->
        {:ignore, :cast_refused}

      :not_found ->
        {:error, cast_result(use, special.spell4IdOnActivate, :spell_unknown)}
    end
  end

  # What a prerequisite reads that the zone's unit doesn't hold: completed achievements and owned titles.
  defp unit_extra(0, _session), do: %{}

  defp unit_extra(_prerequisite, session) do
    case BezgelorWorld.Progress.state(session[:character_id]) do
      {:ok, engine} ->
        %{
          achievements: MapSet.new(for({id, %{completed_at: %DateTime{}}} <- engine.achievements.rows, do: id)),
          titles: MapSet.new(for({id, title} <- engine.titles.titles, not Map.get(title, :revoked, false), do: id))
        }

      _ ->
        %{}
    end
  end

  defp cast_result(use, spell4_id, result) do
    %ServerSpellCastResult{
      client_spell_cast_unique_id: use.casting_id,
      spell4_id: spell4_id,
      cast_result: Map.fetch!(Caster.cast_results(), result)
    }
  end
end
