defmodule BezgelorWorld.Integration.DialogueIntegrationTest do
  use ExUnit.Case, async: false
  @moduletag :no_client_data

  alias BezgelorWorld.Handler.NpcHandler
  alias BezgelorProtocol.Packets.World.{ClientEntityInteract, ServerDialogStart}

  @moduletag :integration

  describe "dialogue system integration" do
    test "full flow: NPC click sends dialog start" do
      test_pid = self()

      connection_pid =
        spawn(fn ->
          receive do
            {:send_packet, packet} -> send(test_pid, {:packet_sent, packet})
          end
        end)

      # TalkTo (0x25) answers ServerDialogStart (NexusForever ClientEntityInteractionHandler)
      packet = %ClientEntityInteract{unit_id: 1000, type: 0x25}
      session_data = %{character_id: 1}

      NpcHandler.handle_interact(connection_pid, packet, session_data)

      assert_receive {:packet_sent, %ServerDialogStart{dialog_unit_id: 1000}}, 1000
    end

    test "NPC click with vendor event does not send dialog start" do
      test_pid = self()

      connection_pid =
        spawn(fn ->
          receive do
            {:send_packet, packet} -> send(test_pid, {:packet_sent, packet})
          after
            100 -> send(test_pid, :timeout)
          end
        end)

      # Type 0x31 = vendor, should not trigger DialogStart
      packet = %ClientEntityInteract{unit_id: 2000, type: 0x31}
      session_data = %{character_id: 1}

      NpcHandler.handle_interact(connection_pid, packet, session_data)

      # Should not receive DialogStart for vendor event
      refute_receive {:packet_sent, %ServerDialogStart{}}, 200
    end
  end
end
