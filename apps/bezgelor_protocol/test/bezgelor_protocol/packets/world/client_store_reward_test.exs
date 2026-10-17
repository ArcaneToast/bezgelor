defmodule BezgelorProtocol.Packets.World.ClientStoreRewardTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.{ClientReward, ClientStorefront}

  defp body(w, opts \\ []) do
    w
    |> PacketWriter.write_bits(Keyword.get(opts, :offer, 85), 32)
    |> PacketWriter.write_bits(7, 5)
    |> PacketWriter.write_float32(12.5)
    |> PacketWriter.write_bits(31, 14)
    |> PacketWriter.write_bits(1, 32)
    |> PacketWriter.write_bits(1, 14)
    |> PacketWriter.write_bits(Keyword.get(opts, :character, 0), 64)
    |> PacketWriter.write_bits(0, 32)
  end

  defp bin(w), do: PacketWriter.to_binary(w)

  test "ClientStorefrontRequestCatalog is 14 bits" do
    assert {:ok, %{unknown: 5}} =
             ClientStorefront.read(:client_storefront_request_catalog, bin(PacketWriter.write_bits(PacketWriter.new(), 5, 14)))
  end

  test "ClientStorefrontPurchaseCharacter: the purchase body" do
    payload = PacketWriter.new() |> body(character: 77) |> bin()

    assert {:ok, %{offer_id: 85, currency_id: 7, price: 12.5, category_id: 31, quantity: 1, character_id: 77}} =
             ClientStorefront.read(:client_storefront_purchase_character, payload)

    assert {:error, _} = ClientStorefront.read(:client_storefront_purchase_character, binary_part(payload, 0, 20))
  end

  test "ClientStorefrontPurchaseAccount: body, u32, friend Identity and gift name" do
    payload =
      PacketWriter.new()
      |> body()
      |> PacketWriter.write_bits(0, 32)
      |> PacketWriter.write_bits(1, 14)
      |> PacketWriter.write_bits(9, 64)
      |> PacketWriter.write_wide_string("Tester")
      |> bin()

    assert {:ok, %{offer_id: 85, friend_id: 9, gift_name: "Tester"}} =
             ClientStorefront.read(:client_storefront_purchase_account, payload)
  end

  test "ClientStorefrontRequestHistory has no payload" do
    assert {:ok, %{}} = ClientStorefront.read(:client_storefront_request_history, <<>>)
  end

  test "reward messages" do
    claim = PacketWriter.new() |> PacketWriter.write_bits(276, 14) |> PacketWriter.write_bits(2, 32) |> bin()
    assert {:ok, %{rewards_id: 276, choice: 2}} = ClientReward.read(:client_reward_track_claim_reward_point, claim)
    assert {:error, _} = ClientReward.read(:client_reward_track_claim_reward_point, binary_part(claim, 0, 3))

    choose = PacketWriter.new() |> PacketWriter.write_bits(10, 14) |> bin()
    assert {:ok, %{track_id: 10}} = ClientReward.read(:client_reward_track_choose_track, choose)

    rot = PacketWriter.new() |> PacketWriter.write_bits(2, 32) |> bin()
    assert {:ok, %{content_type: 2}} = ClientReward.read(:client_reward_rotations_request_update, rot)

    assert {:ok, %{}} = ClientReward.read(:client_daily_login_rewards_request, <<>>)
  end
end
