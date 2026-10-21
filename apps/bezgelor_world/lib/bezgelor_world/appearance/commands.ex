defmodule BezgelorWorld.Appearance.Commands do
  @moduledoc """
  The GM chat commands of the account layer, costumes, dyes and pets
  (`ClientChatHandler` checks the permission and sends the reply):

      /c account currency list | add <currency> <amount> | remove <currency> <amount> | set <currency> <amount>
      /c account item list | add <accountItemId> [pending] | remove <inventoryId>
      /c account entitlement list | add <id> <n> | set <id> <n>
      /c costume unlock <itemId> | forget <itemId> | list | wear <index|none> | clear
      /c dye unlock <entryId|all> | list
      /c pet flair <petFlairId> | vanity <spell4Id> | summon <creatureId> | dismiss | list

  `<currency>` is an AccountCurrencyType id or name (servicetoken, omnibits,
  ncoins, ...). These stand in for the shop and the item flows that are not
  built yet: master plan decision 3 has game masters grant the currency that
  paid features cost.

  `run/3` returns `{text, packets, effects}`: the reply line, the packets for the
  player's client, and the effects `BezgelorWorld.Appearance.Session.finish/3` carries out.
  """

  alias BezgelorDb.{AccountItems, Collections, Costumes, PetCustomisations}
  alias BezgelorProtocol.AbilityPackets
  alias BezgelorWorld.Account.{Currencies, Entitlements, Items, Unlocks}
  alias BezgelorWorld.Appearance.Costumes, as: Wardrobe
  alias BezgelorWorld.Zone.Instance, as: ZoneInstance

  @currency_names %{
    "credd" => 1,
    "realmtransfer" => 2,
    "characterrename" => 3,
    "essence" => 4,
    "mysticshiny" => 5,
    "omnibits" => 6,
    "ncoins" => 7,
    "loyalty" => 8,
    "servicetoken" => 9,
    "protobucks" => 11,
    "giantpoints" => 12,
    "promotiontoken" => 13,
    "promissorynote" => 14,
    "redessence" => 15,
    "blueessence" => 16,
    "greenessence" => 17,
    "purpleessence" => 18
  }

  @spec run(String.t(), [String.t()], map()) :: {String.t(), [struct()], [atom()]}
  def run(category, args, ctx) do
    do_run(category, args, ctx)
  rescue
    error -> {"#{category} command failed: #{Exception.message(error)}", [], []}
  end

  @doc "The AccountCurrencyType id for a name or number."
  @spec currency_id(String.t()) :: integer() | nil
  def currency_id(text) do
    case Integer.parse(text) do
      {id, ""} -> id
      _ -> Map.get(@currency_names, String.downcase(text))
    end
  end

  # -- /c account ----------------------------------------------------------------------------

  defp do_run("account", ["currency", "list"], ctx) do
    balances = Currencies.balances(ctx.account_id)

    text =
      Currencies.definitions()
      |> Enum.map_join(", ", fn %{id: id} ->
        "#{id} #{name_of(id)}: #{Map.get(balances, id, 0)}"
      end)

    {"Account currencies: " <> text, [], []}
  end

  defp do_run("account", ["currency", action, currency, amount], ctx) when action in ["add", "remove", "set"] do
    with id when is_integer(id) <- currency_id(currency),
         {n, ""} <- Integer.parse(amount) do
      actor = "gm character #{ctx.character_id}"

      result =
        case action do
          "add" -> Currencies.grant(ctx.account_id, id, n, "gm", actor: actor)
          "remove" -> Currencies.spend(ctx.account_id, id, n, "gm", actor: actor)
          "set" -> Currencies.set(ctx.account_id, id, n, "gm", actor: actor)
        end

      case result do
        {:ok, balance, packets} -> {"#{name_of(id)} (#{id}) is now #{balance}.", packets, []}
        {:error, reason} -> {"Refused: #{reason}.", [], []}
      end
    else
      _ -> {"Usage: /c account currency add|remove|set <currency id or name> <amount>", [], []}
    end
  end

  defp do_run("account", ["item", "list"], ctx) do
    items = AccountItems.list(ctx.account_id)
    pending = AccountItems.pending(ctx.account_id)

    {"Account inventory: " <> Enum.map_join(items, ", ", &"#{&1.id}=item #{&1.account_item_id}") <>
       " | pending: " <> Enum.map_join(pending, ", ", &"#{&1.transaction_id}=item #{&1.account_item_id}"), [], []}
  end

  defp do_run("account", ["item", "add", id | rest], ctx) do
    with {item_id, ""} <- Integer.parse(id) do
      result =
        if rest == ["pending"],
          do: Items.grant_pending(ctx.account_id, item_id),
          else: Items.grant(ctx.account_id, item_id)

      case result do
        {:ok, packets} -> {"Granted account item #{item_id}.", packets, []}
        {:error, :unknown_item} -> {"No account item #{item_id} in AccountItem.tbl.", [], []}
      end
    else
      _ -> {"Usage: /c account item add <accountItemId> [pending]", [], []}
    end
  end

  defp do_run("account", ["item", "remove", id], ctx) do
    with {row_id, ""} <- Integer.parse(id) do
      case AccountItems.take(ctx.account_id, row_id) do
        nil ->
          {"No account inventory row #{row_id} (see /c account item list).", [], []}

        _row ->
          {"Removed account inventory row #{row_id}.",
           [%BezgelorProtocol.Packets.World.ServerAccountItemRemove{id: row_id}], []}
      end
    else
      _ -> {"Usage: /c account item remove <inventoryId>", [], []}
    end
  end

  defp do_run("account", ["entitlement", "list"], ctx) do
    counts = Entitlements.counts(ctx)

    text =
      Enum.map_join(Enum.sort(counts.account), ", ", fn {id, n} -> "#{id}=#{n}" end) <>
        " | character: " <> Enum.map_join(Enum.sort(counts.character), ", ", fn {id, n} -> "#{id}=#{n}" end)

    {"Entitlements (account): " <> text, [], []}
  end

  defp do_run("account", ["entitlement", action, id, n], ctx) when action in ["add", "set"] do
    with {entitlement, ""} <- Integer.parse(id),
         {count, ""} <- Integer.parse(n) do
      result =
        if action == "add",
          do: Entitlements.add(ctx, entitlement, count),
          else: Entitlements.set(ctx, entitlement, count)

      case result do
        {:ok, total, packets} -> {"Entitlement #{entitlement} is now #{total}.", packets, []}
        {:error, reason} -> {"Refused: #{reason}.", [], []}
      end
    else
      _ -> {"Usage: /c account entitlement add|set <entitlementId> <count>", [], []}
    end
  end

  defp do_run("account", _, _ctx),
    do:
      {"Usage: /c account currency list|add|remove|set ... | /c account item list|add <id> [pending]|remove <inventoryId> | " <>
         "/c account entitlement list|add|set <id> <n>", [], []}

  # -- /c costume ----------------------------------------------------------------------------

  defp do_run("costume", ["unlock", id], ctx) do
    with {item_id, ""} <- Integer.parse(id) do
      {packets, effects} = Wardrobe.unlock_item_id(ctx, item_id, free: true)
      {"Unlocking item #{item_id} for the wardrobe.", packets, effects}
    else
      _ -> {"Usage: /c costume unlock <itemId>", [], []}
    end
  end

  defp do_run("costume", ["forget", id], ctx) do
    with {item_id, ""} <- Integer.parse(id) do
      {packets, effects} = Wardrobe.forget_item(ctx, item_id)
      {"Forgetting item #{item_id}.", packets, effects}
    else
      _ -> {"Usage: /c costume forget <itemId>", [], []}
    end
  end

  defp do_run("costume", ["list"], ctx) do
    costumes = Costumes.list(ctx.character_id)
    active = Costumes.active_index(ctx.character_id)

    text =
      Enum.map_join(costumes, "; ", fn c ->
        pieces = for {slot, %{item2_id: id}} <- Enum.sort(c.items), id > 0, do: "#{slot}:#{id}"
        "##{c.index}#{if c.index == active, do: "*", else: ""} [#{Enum.join(pieces, " ")}]"
      end)

    {"Costumes (slots #{Wardrobe.cap(ctx)}, * worn): #{text}. Unlocked items: " <>
       "#{Costumes.unlock_count(ctx.account_id)}.", [], []}
  end

  defp do_run("costume", ["wear", index], ctx) do
    index = if index == "none", do: "-1", else: index

    with {n, ""} <- Integer.parse(index) do
      # A GM change skips the swap cooldown.
      case Wardrobe.wear(ctx, n, nil, 0) do
        {:ok, effects} -> {"Wearing costume #{n}. Relog to see the client's own state follow.", [], effects}
        {:error, reason} -> {"Refused: #{reason}.", [], []}
      end
    else
      _ -> {"Usage: /c costume wear <index|none>", [], []}
    end
  end

  defp do_run("costume", ["clear"], ctx) do
    n = Costumes.delete_all(ctx.character_id)
    {"Deleted #{n} costumes. Relog for the client to forget them.", [], [:visuals_changed]}
  end

  defp do_run("costume", _, _ctx),
    do: {"Usage: /c costume unlock <itemId> | forget <itemId> | list | wear <index|none> | clear", [], []}

  # -- /c dye --------------------------------------------------------------------------------

  defp do_run("dye", ["unlock", "all"], ctx) do
    packets = Unlocks.unlock_all(ctx.account_id)
    {"Unlocked #{length(packets)} dyes.", packets, []}
  end

  defp do_run("dye", ["unlock", id], ctx) do
    with {entry, ""} <- Integer.parse(id) do
      {_status, packets} = Unlocks.unlock(ctx.account_id, entry)
      {"Unlocking dye entry #{entry}.", packets, []}
    else
      _ -> {"Usage: /c dye unlock <genericUnlockEntryId|all>", [], []}
    end
  end

  defp do_run("dye", ["list"], ctx) do
    entries = Unlocks.list(ctx.account_id)
    {"Dye entries unlocked (#{length(entries)}): #{entries |> Enum.take(60) |> Enum.join(", ")}", [], []}
  end

  defp do_run("dye", _, _ctx), do: {"Usage: /c dye unlock <entryId|all> | list", [], []}

  # -- /c pet --------------------------------------------------------------------------------

  defp do_run("pet", ["flair", id], ctx), do: zone_effect(ctx, :unlock_pet_flair, id, "Unlocking pet flair")
  defp do_run("pet", ["vanity", id], ctx), do: zone_effect(ctx, :unlock_vanity_pet, id, "Unlocking vanity pet spell")
  defp do_run("pet", ["summon", id], ctx), do: zone_effect(ctx, :summon_vanity_pet, id, "Summoning pet creature")

  defp do_run("pet", ["dismiss"], ctx) do
    with {world_id, guid} <- zone(ctx) do
      ZoneInstance.dismiss_vanity_pet(world_id, guid)
    end

    {"Dismissing your pet.", [], []}
  end

  defp do_run("pet", ["list"], ctx) do
    character = ctx.character
    pets = Collections.get_character_pets(character.id)
    flairs = PetCustomisations.flairs(character.id)

    {"Vanity pet spells (#{length(pets)}): #{Enum.join(Enum.take(pets, 30), ", ")} | flair (#{length(flairs)}): " <>
       Enum.join(Enum.take(flairs, 40), ", ") <> " | pet abilities known: #{length(AbilityPackets.pet_abilities(character))}", [], []}
  end

  defp do_run("pet", _, _ctx),
    do: {"Usage: /c pet flair <petFlairId> | vanity <spell4Id> | summon <creatureId> | dismiss | list", [], []}

  defp do_run(other, _, _ctx), do: {"Unknown command #{other}", [], []}

  # -- helpers -----------------------------------------------------------------------------

  defp zone_effect(ctx, kind, id, label) do
    with {n, ""} <- Integer.parse(id),
         {zone_id, guid} <- zone(ctx) do
      ZoneInstance.appearance_effect(zone_id, guid, kind, n)
      {"#{label} #{n}.", [], []}
    else
      _ -> {"Usage: /c pet flair|vanity|summon <id> (and be in the world)", [], []}
    end
  end

  defp zone(ctx) do
    with world_id when not is_nil(world_id) <- ctx.session[:world_id],
         guid when not is_nil(guid) <- ctx.session[:entity_guid] do
      {{world_id, ctx.session[:instance_id] || 1}, guid}
    else
      _ -> :error
    end
  end

  defp name_of(currency_id) do
    case Enum.find(@currency_names, fn {_name, id} -> id == currency_id end) do
      {name, _} -> name
      nil -> "currency"
    end
  end

  @doc "Currency names the commands accept."
  def known_currency_names, do: @currency_names
end
