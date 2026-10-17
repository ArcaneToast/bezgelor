defmodule BezgelorProtocol.Packets.World.ClientAppearanceTest do
  @moduledoc """
  Readers for the client's account, costume and pet messages, on bytes built
  the way the client's pack functions lay them out (bit-packed).
  """
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.{ClientAccount, ClientCostume, ClientPet}

  defp bytes(fun), do: PacketWriter.new() |> fun.() |> PacketWriter.to_binary()
  defp bits(w, value, count), do: PacketWriter.write_bits(w, value, count)

  describe "account messages" do
    test "ClientAccountItemTake (0x0839): UserInventoryId u64" do
      payload = bytes(&bits(&1, 0x1_0000_0007, 64))
      assert {:ok, %{id: 0x1_0000_0007}} = ClientAccount.read(:client_account_item_take, payload)
      assert {:error, _} = ClientAccount.read(:client_account_item_take, binary_part(payload, 0, 7))
    end

    test "ClientPendingAccountItemClaim (0x0233): a wide string" do
      payload = bytes(&PacketWriter.write_wide_string(&1, "89d2a447-df3c-4c3c-a135-d4eb8dfa4fd7"))

      assert {:ok, %{transaction_id: "89d2a447-df3c-4c3c-a135-d4eb8dfa4fd7"}} =
               ClientAccount.read(:client_pending_account_item_claim, payload)

      assert {:error, _} = ClientAccount.read(:client_pending_account_item_claim, binary_part(payload, 0, 10))
    end

    test "ClientAccountItemGiftByIdentity (0x03F2): transaction, then an identity" do
      payload =
        bytes(fn w ->
          w |> PacketWriter.write_wide_string("t-1") |> bits(1, 14) |> bits(4242, 64)
        end)

      assert {:ok, %{transaction_id: "t-1", character_id: 4242}} =
               ClientAccount.read(:client_account_item_gift_by_identity, payload)
    end

    test "ClientAccountItemGiftToAccountFriend (0x03F1)" do
      payload =
        bytes(fn w ->
          w
          |> PacketWriter.write_wide_string("t-2")
          |> bits(99, 64)
          |> bits(0, 32)
          |> bits(1, 14)
          |> bits(5, 64)
        end)

      assert {:ok, %{transaction_id: "t-2", account_friend_id: 99}} =
               ClientAccount.read(:client_account_item_gift_to_account_friend, payload)
    end

    test "ClientItemGenericUnlock (0x0400): an item location (9 + 32 bits)" do
      payload = bytes(&(&1 |> bits(2, 9) |> bits(5, 32)))
      assert {:ok, %{location: 2, bag_index: 5}} = ClientAccount.read(:client_item_generic_unlock, payload)
      assert {:error, _} = ClientAccount.read(:client_item_generic_unlock, binary_part(payload, 0, 3))
    end

    test "an unknown opcode is an error" do
      assert {:error, {:unknown_account_message, :client_chat}} = ClientAccount.read(:client_chat, <<>>)
    end
  end

  describe "costume messages" do
    defp save_payload(opts \\ []) do
      parts =
        Keyword.get(opts, :parts, [
          {81359, [11, 0, 0]},
          {0, [0, 0, 0]},
          {81344, [3, 4, 5]},
          {0, [0, 0, 0]},
          {0, [0, 0, 0]},
          {0, [0, 0, 0]},
          {70001, [0, 0, 9]}
        ])

      bytes(fn w ->
        w = w |> bits(Keyword.get(opts, :index, 2), 32) |> bits(0, 2) |> bits(0, 64)

        w =
          Enum.reduce(parts, w, fn {item, [a, b, c]}, w ->
            w |> bits(item, 18) |> bits(a, 32) |> bits(b, 32) |> bits(c, 32)
          end)

        w |> bits(0x7F, 32) |> bits(Keyword.get(opts, :token, 0), 1)
      end)
    end

    test "ClientCostumeSave (0x0255) is 929 bits" do
      payload = save_payload()
      assert byte_size(payload) == 117
      assert {:ok, save} = ClientCostume.read(:client_costume_save, payload)

      assert save.index == 2
      assert save.type == 0
      assert save.visibility_mask == 0x7F
      refute save.use_service_token
      assert length(save.parts) == 7
      assert Enum.at(save.parts, 0) == %{item2_id: 81359, dye_ramp_ids: [11, 0, 0]}
      assert Enum.at(save.parts, 2) == %{item2_id: 81344, dye_ramp_ids: [3, 4, 5]}
      assert Enum.at(save.parts, 6) == %{item2_id: 70001, dye_ramp_ids: [0, 0, 9]}
    end

    test "ClientCostumeSave with the service token flag" do
      assert {:ok, %{use_service_token: true}} = ClientCostume.read(:client_costume_save, save_payload(token: 1))
    end

    test "a truncated ClientCostumeSave is an error" do
      payload = save_payload()
      assert {:error, _} = ClientCostume.read(:client_costume_save, binary_part(payload, 0, 100))
    end

    test "ClientCostumeSet (0x0256) reads a signed index" do
      assert {:ok, %{index: 3}} = ClientCostume.read(:client_costume_set, bytes(&bits(&1, 3, 32)))
      assert {:ok, %{index: -1}} = ClientCostume.read(:client_costume_set, bytes(&bits(&1, 0xFFFFFFFF, 32)))
    end

    test "ClientCostumeItemForget (0x038B): Item2 id, 18 bits" do
      assert {:ok, %{item2_id: 81359}} = ClientCostume.read(:client_costume_item_forget, bytes(&bits(&1, 81359, 18)))
    end

    test "ClientCostumeItemUnlock (0x090F): an item location" do
      assert {:ok, %{location: 1, bag_index: 12}} =
               ClientCostume.read(:client_costume_item_unlock, bytes(&(&1 |> bits(1, 9) |> bits(12, 32))))
    end
  end

  describe "pet messages" do
    test "ClientPetCustomisation (0x07ED): type, object, slot, flair" do
      payload = bytes(&(&1 |> bits(2, 2) |> bits(38544, 32) |> bits(1, 16) |> bits(300, 14)))

      assert {:ok, %{type: 2, object_id: 38544, slot: 1, flair_id: 300}} =
               ClientPet.read(:client_pet_customisation, payload)

      assert {:error, _} = ClientPet.read(:client_pet_customisation, binary_part(payload, 0, 6))
    end

    test "ClientPathScientistSetScannerName (0x068C): type, object, name" do
      payload = bytes(&(&1 |> bits(0, 2) |> bits(3, 32) |> PacketWriter.write_wide_string("Beep Boop")))

      assert {:ok, %{type: 0, object_id: 3, name: "Beep Boop"}} =
               ClientPet.read(:client_path_scientist_set_scanner_name, payload)
    end

    test "ClientSummonVanityPet (0x082F): Spell4Base id, 18 bits" do
      assert {:ok, %{spell4_base_id: 69027}} = ClientPet.read(:client_summon_vanity_pet, bytes(&bits(&1, 69027, 18)))
    end
  end
end
