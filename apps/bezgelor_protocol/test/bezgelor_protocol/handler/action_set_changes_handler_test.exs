defmodule BezgelorProtocol.Handler.ActionSetChangesHandlerTest do
  use ExUnit.Case, async: false

  alias BezgelorDb.{Accounts, ActionSets, Characters, Realms, Repo}
  alias BezgelorProtocol.{PacketReader, PacketWriter}
  alias BezgelorProtocol.Handler.ActionSetChangesHandler
  alias BezgelorProtocol.Packets.World.ClientRequestActionSetChanges

  @relentless 18309
  @rampage 37968
  @kick 38017

  # NexusForever's layout: 4-bit count + uint32 actions, 3-bit index,
  # 5-bit count + (18-bit action, uint8 tier), 7-bit count + uint16 AMPs.
  defp request(actions, index, tiers \\ [], amps \\ []) do
    w = PacketWriter.new() |> PacketWriter.write_bits(length(actions), 4)
    w = Enum.reduce(actions, w, &PacketWriter.write_uint32(&2, &1))
    w = w |> PacketWriter.write_bits(index, 3) |> PacketWriter.write_bits(length(tiers), 5)

    w =
      Enum.reduce(tiers, w, fn {a, t}, w ->
        w |> PacketWriter.write_bits(a, 18) |> PacketWriter.write_bits(t, 8)
      end)

    w = PacketWriter.write_bits(w, length(amps), 7)
    w |> then(&Enum.reduce(amps, &1, fn amp, w -> PacketWriter.write_uint16(w, amp) end)) |> PacketWriter.to_binary()
  end

  test "reads NexusForever's ClientRequestActionSetChanges" do
    bytes = request([@kick, 0, @relentless], 2, [{@kick, 3}], [77])

    assert {:ok,
            %ClientRequestActionSetChanges{
              actions: [@kick, 0, @relentless],
              action_set_index: 2,
              action_tiers: [{@kick, 3}],
              amps: [77]
            }, _} = ClientRequestActionSetChanges.read(PacketReader.new(bytes))
  end

  test "slots keep known abilities in their UI slots and drop empties and unknown ones" do
    assert ActionSetChangesHandler.slots([@kick, 0, 99_999, @relentless], [@relentless, @kick]) ==
             %{0 => @kick, 3 => @relentless}
  end

  describe "with the database" do
    @describetag :database

    setup do
      :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)

      {:ok, account} =
        Accounts.create_account("las#{System.unique_integer([:positive])}@test.com", "password123")

      realm =
        List.first(Realms.list_realms()) ||
          elem(Realms.create_realm(%{name: "R", address: "127.0.0.1", port: 24000, type: :pve}), 1)

      {:ok, character} =
        Characters.create_character(account.id, %{
          realm_id: realm.id,
          name: "Lasser#{System.unique_integer([:positive])}",
          sex: 0,
          race: 1,
          class: 1,
          faction_id: 167,
          world_id: 426,
          world_zone_id: 1
        })

      {:ok, character: character}
    end

    test "an edit is saved, answered with ServerActionSet, and sent at the next login", %{
      character: character
    } do
      state = %{session_data: %{character_id: character.id, abilities: [@relentless, @rampage, @kick]}}

      {:ok, state} = ActionSetChangesHandler.handle(request([@kick, @relentless], 0), state)
      assert_received {:send_packet, :server_action_set, _}
      assert state.session_data.action_sets[0] == %{0 => @kick, 1 => @relentless}
      assert ActionSets.get(character.id) == %{0 => %{0 => @kick, 1 => @relentless}}

      # Login uses the saved set.
      assert BezgelorProtocol.AbilityPackets.action_set(%{id: character.id, class: 1, level: 3}, 0) ==
               %{0 => @kick, 1 => @relentless}

      # Saving again replaces it.
      {:ok, _} = ActionSetChangesHandler.handle(request([@rampage], 0), state)
      assert ActionSets.get(character.id) == %{0 => %{0 => @rampage}}
    end
  end
end
