defmodule BezgelorProtocol.PacketRegistryTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.PacketRegistry

  describe "lookup/1" do
    test "returns handler for known opcode" do
      # ServerHello has no client handler (server-only packet)
      assert PacketRegistry.lookup(:server_hello) == nil

      # These are client packets that need handlers
      assert PacketRegistry.lookup(:client_hello_auth) != nil
    end

    test "returns nil for unknown opcode" do
      assert PacketRegistry.lookup(:nonexistent_opcode) == nil
    end
  end

  describe "register/2" do
    test "registers custom handler" do
      defmodule TestHandler do
        def handle(_payload, _state), do: {:ok, %{}}
      end

      :ok = PacketRegistry.register(:test_opcode, TestHandler)
      assert PacketRegistry.lookup(:test_opcode) == TestHandler
    end
  end

  describe "register_many/1 and unregister/1" do
    test "registers a batch, visible to every process, and removes entries" do
      :ok = PacketRegistry.register_many([{:test_batch_a, ModA}, {:test_batch_b, ModB}])

      assert Task.async(fn -> PacketRegistry.lookup(:test_batch_a) end) |> Task.await() == ModA
      assert PacketRegistry.all()[:test_batch_b] == ModB

      :ok = PacketRegistry.unregister(:test_batch_a)
      :ok = PacketRegistry.unregister(:test_batch_b)
      assert PacketRegistry.lookup(:test_batch_a) == nil
      assert PacketRegistry.lookup(:test_batch_b) == nil
      # Defaults are untouched.
      assert PacketRegistry.lookup(:client_hello_auth) != nil
    end
  end
end
