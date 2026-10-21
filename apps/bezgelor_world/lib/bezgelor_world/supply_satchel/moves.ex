defmodule BezgelorWorld.SupplySatchel.Moves do
  @moduledoc """
  Moving materials between the bags and the supply satchel (NexusForever
  `ClientItemMoveToSupplySatchelHandler`, `Inventory.ItemMoveToSupplySatchel`,
  `SupplySatchelManager.MoveToInventory`). Each move is one transaction: the
  bag item and the satchel slot change together or not at all.
  """

  alias BezgelorDb.Repo
  alias BezgelorDb.Tradeskills, as: Db
  alias BezgelorWorld.{Inventory, SupplySatchel}

  require Logger

  @doc """
  ClientItemMoveToSupplySatchel: put up to `amount` of a bag stack into the
  satchel (what doesn't fit stays in the bag). `{:ok, packets}` or `{:error, reason}`.
  """
  @spec to_satchel(map(), map()) :: {:ok, [struct()]} | {:error, atom()}
  def to_satchel(%{id: cid} = character, %{item_guid: guid, amount: amount}) do
    result =
      BezgelorDb.WriteBehind.transaction(cid, fn ->
        Db.lock_character!(cid)
        model = Inventory.load(cid)
        satchel = SupplySatchel.load(cid)

        with %{} = item <- Inventory.get_item_by_guid(model, guid) || {:error, :no_item},
             amount = min(max(amount, 0), item.quantity),
             {satchel2, added, _rest} when added > 0 <- SupplySatchel.add(satchel, item.item_id, amount),
             model = take_from_stack(model, item, added),
             {:ok, packets} <- Inventory.commit(model, emit: false) do
          packets ++ SupplySatchel.save(cid, satchel, satchel2)
        else
          {_, 0, _} -> Repo.rollback(:satchel_full_or_not_material)
          {:error, reason} -> Repo.rollback(reason)
        end
      end)

    log(character, :to_satchel, guid, result)
  end

  @doc """
  ClientItemMoveFromSupplySatchel: take `amount` of a material out of the
  satchel into the bags. `{:ok, packets}` or `{:error, reason}`.
  """
  @spec from_satchel(map(), map()) :: {:ok, [struct()]} | {:error, atom()}
  def from_satchel(%{id: cid} = character, %{material_id: material_id, amount: amount}) do
    result =
      BezgelorDb.WriteBehind.transaction(cid, fn ->
        Db.lock_character!(cid)
        model = Inventory.load(cid)
        satchel = SupplySatchel.load(cid)

        with %{item2IdStatRevolution: item_id} when item_id != 0 <-
               BezgelorData.Tradeskills.material(material_id) || {:error, :unknown_material},
             true <- amount > 0 || {:error, :no_amount},
             {:ok, satchel2} <- SupplySatchel.take(satchel, material_id, amount),
             {:ok, model} <- Inventory.create(model, item_id, amount, :satchel_out),
             {:ok, packets} <- Inventory.commit(model, emit: false) do
          packets ++ SupplySatchel.save(cid, satchel, satchel2)
        else
          {:error, reason} -> Repo.rollback(reason)
          _ -> Repo.rollback(:unknown_material)
        end
      end)

    log(character, :from_satchel, material_id, result)
  end

  defp take_from_stack(model, item, n) when n >= item.quantity, do: elem(Inventory.delete(model, {item.location, item.index}, :satchel), 1)
  defp take_from_stack(model, item, n), do: Inventory.set_stack_count(model, item, item.quantity - n, :satchel)

  # Moves between bag and satchel change no total, so no item events.
  defp log(%{id: cid} = character, direction, what, {:ok, packets}) do
    Logger.info("[Satchel] #{character[:name] || cid} moved #{inspect(what)} #{direction}", character_id: cid)
    :telemetry.execute([:bezgelor, :satchel, direction], %{count: 1}, %{})
    {:ok, packets}
  end

  defp log(%{id: cid} = character, direction, what, {:error, reason}) do
    Logger.warning("[Satchel] #{character[:name] || cid} #{direction} #{inspect(what)} refused: #{inspect(reason)}", character_id: cid)
    {:error, if(is_atom(reason), do: reason, else: :failed)}
  end
end
