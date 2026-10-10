defmodule BezgelorProtocol.ClientOracle.PregamePacketsTest do
  @moduledoc "Character-select and storefront packets, checked against the client's parser."
  use ExUnit.Case, async: true

  @moduletag :client_oracle

  alias BezgelorProtocol.ClientOracle

  alias BezgelorProtocol.Packets.World.{
    ServerAccountCurrencySet,
    ServerAccountEntitlements,
    ServerAccountTier,
    ServerGenericUnlockAccountList,
    ServerMaxCharacterLevelAchieved,
    ServerRewardPropertySet,
    ServerStoreFinalise,
    ServerStoreOffers
  }

  # The packets CharacterListHandler and StorefrontRequestHandler send.
  cases = [
    {:server_account_currency_set, ServerAccountCurrencySet,
     quote(do: %ServerAccountCurrencySet{currencies: []})},
    {:server_generic_unlock_account_list, ServerGenericUnlockAccountList,
     quote(do: %ServerGenericUnlockAccountList{unlock_ids: []})},
    {:server_account_entitlements, ServerAccountEntitlements,
     quote(
       do: %ServerAccountEntitlements{
         entitlements: [%ServerAccountEntitlements.Entitlement{type: 12, count: 10}]
       }
     )},
    {:server_account_tier, ServerAccountTier, quote(do: %ServerAccountTier{tier: 1})},
    {:server_reward_property_set, ServerRewardPropertySet,
     quote(do: ServerRewardPropertySet.with_character_slots(12))},
    {:server_max_character_level_achieved, ServerMaxCharacterLevelAchieved,
     quote(do: %ServerMaxCharacterLevelAchieved{level: 50})},
    {:server_store_offers, ServerStoreOffers, quote(do: %ServerStoreOffers{offer_groups: []})},
    {:server_store_finalise, ServerStoreFinalise, quote(do: %ServerStoreFinalise{})}
  ]

  for {opcode, module, packet} <- cases do
    test "#{opcode}" do
      assert :ok =
               ClientOracle.accepts?(
                 unquote(opcode),
                 ClientOracle.encode(unquote(module), unquote(packet))
               )
    end
  end
end
