defmodule BezgelorWorld.Appearance.Admin do
  @moduledoc """
  What the admin portal does with the account layer, costumes, dyes and pets
  (`BezgelorWorld.Portal` delegates here). Reads are plain views with names from
  the client's tables. Changes go through the same rules as the game (so a
  currency can't go negative, an entitlement can't pass its maximum) and, when the
  account or character is online, the resulting packets are pushed to its client at
  once (`BezgelorWorld.Account.Delivery`); an offline player sees the change at the
  next login. The LiveViews write the audit log; the currency trail
  (`account_currency_transactions`) also records who changed a balance.
  """

  alias BezgelorData.Store
  alias BezgelorDb.{AccountCurrencies, AccountItems, Collections, Costumes, GenericUnlocks, PetCustomisations}
  alias BezgelorWorld.Account.{Currencies, Delivery, Entitlements, Items, Unlocks}
  alias BezgelorWorld.WorldManager
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  require Logger

  # -- account: currencies ------------------------------------------------------------

  @doc "Every account currency with the account's balance: `[%{id, name, balance}]`."
  @spec currencies(integer()) :: [map()]
  def currencies(account_id) do
    balances = Currencies.balances(account_id)

    for %{id: id, name_text_id: text} <- Currencies.definitions() do
      %{id: id, name: text(text, "Currency #{id}"), balance: Map.get(balances, id, 0)}
    end
  end

  @doc "The latest currency changes of an account (newest first)."
  @spec currency_log(integer(), pos_integer()) :: [map()]
  def currency_log(account_id, limit \\ 15), do: AccountCurrencies.transactions(account_id, limit: limit)

  @doc """
  Grant, revoke or set a currency. `op` is `:grant | :revoke | :set`; `actor`
  names the admin for the currency trail.
  """
  @spec change_currency(integer(), integer(), :grant | :revoke | :set, integer(), String.t()) ::
          {:ok, non_neg_integer()} | {:error, atom()}
  def change_currency(account_id, currency_id, op, amount, actor) do
    opts = [actor: actor]

    result =
      case op do
        :grant -> Currencies.grant(account_id, currency_id, amount, "admin_portal", opts)
        :revoke -> Currencies.spend(account_id, currency_id, amount, "admin_portal", opts)
        :set -> Currencies.set(account_id, currency_id, amount, "admin_portal", opts)
      end

    case result do
      {:ok, balance, packets} ->
        Delivery.push_to_account(account_id, packets)
        {:ok, balance}

      {:error, reason} ->
        {:error, reason}
    end
  end

  # -- account: entitlements ---------------------------------------------------------

  @doc """
  Entitlement counts for an account and, optionally, one of its characters:
  `[%{id, name, scope, max, count}]` for every entitlement that has a count.
  """
  @spec entitlements(integer(), integer() | nil) :: [map()]
  def entitlements(account_id, character_id \\ nil) do
    counts = Entitlements.counts(%{account_id: account_id, character_id: character_id})

    for %{id: id, scope: scope, max: max, name_text_id: text} <- Entitlements.definitions(),
        count = Map.get(Map.fetch!(counts, scope), id),
        count != nil do
      %{id: id, name: text(text, "Entitlement #{id}"), scope: scope, max: max, count: count}
    end
  end

  @doc "All of Entitlement.tbl, for the 'add' form: `[%{id, name, scope, max}]`."
  @spec entitlement_definitions() :: [map()]
  def entitlement_definitions do
    for %{id: id, scope: scope, max: max, name_text_id: text, disabled?: false} <- Entitlements.definitions(),
        do: %{id: id, name: text(text, "Entitlement #{id}"), scope: scope, max: max}
  end

  @doc "Set an entitlement's count (`:set`) or add to it (`:add`); pushes the client update."
  @spec change_entitlement(integer(), integer() | nil, integer(), :add | :set, integer()) ::
          {:ok, non_neg_integer()} | {:error, atom()}
  def change_entitlement(account_id, character_id, id, op, n) do
    ctx = %{account_id: account_id, character_id: character_id}

    result =
      case op do
        :add -> Entitlements.add(ctx, id, n)
        :set -> Entitlements.set(ctx, id, n)
      end

    case result do
      {:ok, count, packets} ->
        if Entitlements.scope(id) == :character and character_id,
          do: Delivery.push_to_character(character_id, packets),
          else: Delivery.push_to_account(account_id, packets)

        {:ok, count}

      {:error, reason} ->
        {:error, reason}
    end
  end

  # -- account: items ------------------------------------------------------------------

  @doc "The account inventory and pending items, described: `%{items: [...], pending: [...]}`."
  @spec account_items(integer()) :: %{items: [map()], pending: [map()]}
  def account_items(account_id) do
    %{
      items: Enum.map(AccountItems.list(account_id), &describe_item(&1.id, &1.account_item_id, &1.character_id)),
      pending:
        Enum.map(AccountItems.pending(account_id), fn row ->
          row.id |> describe_item(row.account_item_id, nil) |> Map.put(:transaction_id, row.transaction_id)
        end)
    }
  end

  @doc "AccountItem.tbl rows that grant something an admin would pick: `[%{id, label}]`."
  @spec account_item_choices() :: [map()]
  def account_item_choices do
    for item <- Store.list(:account_items) |> Enum.sort_by(& &1.id),
        label = grant_label(item),
        label != "",
        do: %{id: item.id, label: label}
  end

  @doc "Give an account an item, to its inventory (`:inventory`) or pending list (`:pending`)."
  @spec grant_account_item(integer(), integer(), :inventory | :pending) :: :ok | {:error, atom()}
  def grant_account_item(account_id, account_item_id, kind) do
    result =
      if kind == :pending,
        do: Items.grant_pending(account_id, account_item_id),
        else: Items.grant(account_id, account_item_id)

    case result do
      {:ok, packets} ->
        Delivery.push_to_account(account_id, packets)
        :ok

      {:error, reason} ->
        {:error, reason}
    end
  end

  @doc "Remove an item from the account inventory or pending list."
  @spec remove_account_item(integer(), :inventory | :pending, String.t() | integer()) :: :ok | {:error, :not_found}
  def remove_account_item(account_id, :inventory, row_id) do
    case AccountItems.take(account_id, row_id) do
      nil ->
        {:error, :not_found}

      _row ->
        Delivery.push_to_account(account_id, [%BezgelorProtocol.Packets.World.ServerAccountItemRemove{id: row_id}])
        :ok
    end
  end

  def remove_account_item(account_id, :pending, transaction_id) do
    if AccountItems.delete_pending(account_id, transaction_id) > 0 do
      Delivery.push_to_account(account_id, [
        %BezgelorProtocol.Packets.World.ServerPendingAccountItemRemove{transaction_id: transaction_id, redeemed: false}
      ])

      :ok
    else
      {:error, :not_found}
    end
  end

  # -- character: costumes, dyes, pets ---------------------------------------------------

  @doc """
  A character's wardrobe: `%{slots, active, costumes: [%{index, worn?, mask, pieces: [%{slot, item, dye}]}],
  unlocked_items}`.
  """
  @spec wardrobe(map(), non_neg_integer()) :: map()
  def wardrobe(character, cap) do
    active = Costumes.active_index(character.id)

    %{
      slots: cap,
      active: active,
      unlocked_items: Costumes.unlock_count(character.account_id),
      costumes:
        for costume <- Costumes.list(character.id) do
          %{
            index: costume.index,
            worn?: costume.index == active,
            mask: costume.visibility_mask,
            pieces:
              for {slot, piece} <- Enum.sort(costume.items), piece.item2_id > 0 or piece.dye_data != 0 do
                %{
                  slot: slot_name(slot),
                  item: item_name(piece.item2_id),
                  item_id: piece.item2_id,
                  dye: BezgelorProtocol.Appearance.unpack_dye_data(piece.dye_data)
                }
              end
          }
        end
    }
  end

  @doc "Delete all of a character's costumes; an online player sees itself change at once."
  @spec clear_costumes(integer()) :: non_neg_integer()
  def clear_costumes(character_id) do
    count = Costumes.delete_all(character_id)
    refresh_visuals(character_id)
    count
  end

  @doc "The account's unlocked dyes: `[%{entry_id, ramp_id, name}]`."
  @spec dyes(integer()) :: [map()]
  def dyes(account_id) do
    for id <- GenericUnlocks.list(account_id),
        {:ok, entry} <- [Store.get_generic_unlock_entry(id)] do
      %{entry_id: id, ramp_id: entry.unlockObject, name: text(entry.localizedTextIdDescription, "Dye #{id}")}
    end
  end

  @doc "How many dyes the client's table has."
  def dye_count, do: length(Store.list(:generic_unlock_entries))

  @doc "Unlock a dye by entry id (`:all` for every dye)."
  @spec unlock_dye(integer(), integer() | :all) :: non_neg_integer()
  def unlock_dye(account_id, :all) do
    packets = Unlocks.unlock_all(account_id)
    Delivery.push_to_account(account_id, packets)
    length(packets)
  end

  def unlock_dye(account_id, entry_id) do
    {status, packets} = Unlocks.unlock(account_id, entry_id)
    Delivery.push_to_account(account_id, packets)
    if status == :ok, do: 1, else: 0
  end

  @doc "Take a dye away; the client forgets it at the next login."
  @spec revoke_dye(integer(), integer()) :: boolean()
  def revoke_dye(account_id, entry_id), do: Unlocks.remove(account_id, entry_id)

  @doc "The character's vanity pets, flair and named pets."
  @spec pets(map()) :: map()
  def pets(character) do
    %{
      vanity: for(spell4_id <- Collections.get_character_pets(character.id), do: describe_pet(spell4_id)),
      flair: PetCustomisations.flairs(character.id),
      customisations: PetCustomisations.customisations(character.id)
    }
  end

  @doc "Teach a vanity pet spell (an online player learns it at once)."
  @spec grant_pet(map(), integer()) :: :ok | {:error, :unknown_spell | :not_a_vanity_pet}
  def grant_pet(character, spell4_id) do
    effects = Store.get_spell4_effects(spell4_id)

    cond do
      Store.get(:spells, spell4_id) == :error ->
        {:error, :unknown_spell}

      not Enum.any?(effects, &(Map.get(&1, :effectType) == 0x89)) ->
        {:error, :not_a_vanity_pet}

      true ->
        case online_zone(character.id) do
          {zone, guid} ->
            ZoneInstance.appearance_effect(zone, guid, :unlock_vanity_pet, spell4_id)

          nil ->
            Collections.unlock_character_pet(character.id, spell4_id, "admin")
        end

        :ok
    end
  end

  @doc "Make a character forget a vanity pet spell (the client forgets it at the next login)."
  @spec revoke_pet(integer(), integer()) :: boolean()
  def revoke_pet(character_id, spell4_id), do: Collections.remove_character_pet(character_id, spell4_id) > 0

  @doc "Unlock a pet flair (an online player learns it at once)."
  @spec grant_flair(map(), integer()) :: :ok | {:error, atom()}
  def grant_flair(character, flair_id) do
    case online_zone(character.id) do
      {zone, guid} ->
        if Store.get_pet_flair(flair_id) == :error,
          do: {:error, :unknown_flair},
          else: (ZoneInstance.appearance_effect(zone, guid, :unlock_pet_flair, flair_id) && :ok)

      nil ->
        case BezgelorWorld.Appearance.Pets.unlock_flair(character.id, flair_id) do
          {:ok, _} -> :ok
          {:error, reason} -> {:error, reason}
        end
    end
  end

  # -- helpers -------------------------------------------------------------------------

  defp refresh_visuals(character_id) do
    case online_zone(character_id) do
      {zone, guid} -> ZoneInstance.refresh_visuals(zone, guid)
      nil -> :ok
    end
  end

  defp online_zone(character_id) do
    case WorldManager.get_session_by_character(character_id) do
      %{zone_id: zone_id, instance_id: instance_id, entity_guid: guid}
      when not is_nil(zone_id) and not is_nil(guid) ->
        {{zone_id, instance_id || 1}, guid}

      _ ->
        nil
    end
  end

  defp describe_item(id, account_item_id, character_id) do
    case Store.get_account_item(account_item_id) do
      {:ok, item} ->
        %{id: id, account_item_id: account_item_id, label: grant_label(item), character_id: character_id}

      :error ->
        %{id: id, account_item_id: account_item_id, label: "unknown account item", character_id: character_id}
    end
  end

  # What an AccountItem row grants, in words.
  defp grant_label(item) do
    [
      if(item.item2Id != 0, do: item_name(item.item2Id)),
      if(item.entitlementId != 0, do: "entitlement #{item.entitlementId} x#{item.entitlementCount}"),
      if(item.accountCurrencyEnum != 0, do: "currency #{item.accountCurrencyEnum} x#{item.accountCurrencyAmount}"),
      if(item.genericUnlockSetId != 0, do: "unlock set #{item.genericUnlockSetId}")
    ]
    |> Enum.reject(&is_nil/1)
    |> Enum.join(" + ")
  end

  defp describe_pet(spell4_id) do
    creature =
      Enum.find_value(Store.get_spell4_effects(spell4_id), fn e ->
        if Map.get(e, :effectType) == 0x89, do: Map.get(e, :dataBits00)
      end)

    name =
      with id when is_integer(id) <- creature,
           {:ok, c} <- Store.get(:creatures, id) do
        text(Map.get(c, :name_text_id, 0), "Creature #{id}")
      else
        _ -> "Pet spell #{spell4_id}"
      end

    %{spell4_id: spell4_id, creature_id: creature, name: name}
  end

  defp slot_name(slot), do: Enum.at(~w(Chest Legs Head Shoulder Feet Hands Weapon), slot)

  defp item_name(0), do: "(none)"

  defp item_name(item_id) do
    case Store.get(:items, item_id) do
      {:ok, item} -> "#{text(Map.get(item, :name_text_id, 0), "Item")} (#{item_id})"
      :error -> "Item #{item_id}"
    end
  end

  defp text(0, default), do: default
  defp text(nil, default), do: default

  defp text(id, default) do
    case BezgelorData.get_text(id) do
      {:ok, ""} -> default
      {:ok, text} -> text
      :error -> default
    end
  end
end
