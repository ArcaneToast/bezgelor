defmodule BezgelorWorld.Account.Login do
  @moduledoc """
  What the account layer, costumes and pet customisation tell the client when
  the player is added to a map (`BezgelorProtocol.MapEntry`, NexusForever
  `Player.SendPacketsAfterAddToMap`), in NexusForever's order:

    * **before ServerPlayerCreate:** the costume list and the unlocked costume
      items (`CostumeManager`, `Account.CostumeManager`);
    * **after it:** the pet flair and customisations (`PetCustomisationManager`),
      the account currencies (`Account.CurrencyManager.SendInitialPackets`), the
      reward properties (`RewardPropertyManager`) and, ours, the account
      inventory and pending items, the reward tracks and the daily login update
      (`BezgelorWorld.Rewards.Login`).

  ServerPlayerCreate itself carries the active costume index and the
  character's entitlements (`character_entitlements/1`).
  """

  alias BezgelorDb.{Costumes, PetCustomisations}

  alias BezgelorProtocol.Packets.World.{
    ServerCostumeItemList,
    ServerCostumeList,
    ServerPetCustomisationList
  }

  alias BezgelorWorld.Account.{Currencies, Entitlements, Items, Rewards, Tier}

  @doc "Packets sent just before ServerPlayerCreate."
  @spec before_player_create(map()) :: [struct()]
  def before_player_create(character) do
    [
      %ServerCostumeList{costumes: Costumes.list(character.id)},
      %ServerCostumeItemList{item2_ids: Costumes.unlocked_items(character.account_id)}
    ]
  end

  @doc "Packets sent after ServerPlayerCreate (and the title and ability packets)."
  @spec after_player_create(map()) :: [struct()]
  def after_player_create(character) do
    ctx = %{account_id: character.account_id, character_id: character.id}

    [pet_customisation_list(character)] ++
      Currencies.initial_packets(character.account_id) ++
      [Rewards.packet(Tier.of(character.account_id), Entitlements.counts(ctx))] ++
      Items.initial_packets(character.account_id) ++
      BezgelorWorld.Rewards.Login.packets(character)
  end

  @doc "The character's entitlement counts, `[{id, count}]`, for ServerPlayerCreate."
  @spec character_entitlements(integer()) :: [{integer(), non_neg_integer()}]
  def character_entitlements(character_id),
    do: character_id |> BezgelorDb.Entitlements.list_character() |> Enum.sort()

  @doc "ServerPetCustomisationList for a character."
  @spec pet_customisation_list(map()) :: ServerPetCustomisationList.t()
  def pet_customisation_list(character) do
    flairs = PetCustomisations.flairs(character.id)

    %ServerPetCustomisationList{
      unlocked_bits: BezgelorWorld.Appearance.Pets.unlock_bits(flairs),
      customisations: PetCustomisations.customisations(character.id)
    }
  end
end
