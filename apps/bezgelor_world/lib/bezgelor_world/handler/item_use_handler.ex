defmodule BezgelorWorld.Handler.ItemUseHandler do
  @moduledoc """
  ClientItemUse (0x0943), NexusForever `ClientItemUseHandler`: the player uses an
  item. Quest items, path items, mount items and consumables all go through the
  same steps:

    1. the item at the packet's location (any container the player may reach)
       and its ItemSpecial (`BezgelorData.Store.get_item_special/1`, Item2's
       itemSpecialId00); an item or special that isn't there, or a special that
       casts nothing on use, is answered with a refused cast (ServerSpellCastResult,
       "spell unknown", carrying the client's CastingId so it drops the cast it made);
    2. the special's prerequisite (`BezgelorWorld.Spell.Prerequisite`), checked in
       the player's zone; not met is NexusForever's GenericError UnlockItemFailed;
    3. the item is used up as NexusForever `Inventory.ItemUse` does
       (`BezgelorWorld.Inventory.use_item/2`: a charge or one of the stack; an item
       with neither, a quest clicky, costs nothing), and its Spell4IdOnActivate is
       cast through the zone's normal cast path (`Zone.Instance.use_item/4`) at the
       packet's target. A cast the caster refuses (still on cooldown, global cooldown,
       costs) consumes nothing and is answered by the caster with ServerSpellCastResult.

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
            {:error, :no_special} -> {:error, cast_result(use, 0)}
            {:error, reason} -> {:ignore, reason}
          end
        end)

      {:error, reason} ->
        {:error, reason}
    end
  end

  defp find(model, use) do
    with %{} = item <- Inventory.get_item(model, use.location.location, use.location.bag_index),
         %{spell4IdOnActivate: spell} = special when spell > 0 <- BezgelorData.Store.get_item_special(item.item_id) do
      {:ok, item, special}
    else
      _ -> {:error, :no_special}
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
      position: use.position
    }

    zone = {session[:world_id], session[:instance_id] || 1}

    case ZoneInstance.use_item(zone, session[:entity_guid], request, special.prerequisiteIdGeneric00) do
      :started ->
        {:ok, model} = Inventory.use_item(model, item)
        {:ok, model}

      :prerequisite ->
        {:error, %ServerGenericError{error: @unlock_item_failed}}

      # The caster has told the client why (ServerSpellCastResult).
      :refused ->
        {:ignore, :cast_refused}

      :not_found ->
        {:ignore, :not_in_zone}
    end
  end

  defp cast_result(use, spell4_id) do
    %ServerSpellCastResult{
      client_spell_cast_unique_id: use.casting_id,
      spell4_id: spell4_id,
      cast_result: Caster.cast_results().spell_unknown
    }
  end
end
