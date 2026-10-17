defmodule BezgelorProtocol.OpcodeTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.{Opcode, PacketRegistry}

  describe "to_integer/1" do
    test "returns NexusForever values for canonical opcodes" do
      assert Opcode.to_integer(:server_hello) == 0x0003
      assert Opcode.to_integer(:server_auth_encrypted) == 0x0076
      assert Opcode.to_integer(:client_hello_auth) == 0x0592
      assert Opcode.to_integer(:client_cast_spell) == 0x009A
      assert Opcode.to_integer(:server_spell_start) == 0x07FF
      assert Opcode.to_integer(:server_spell_go) == 0x07F4
      assert Opcode.to_integer(:server_entity_destroy) == 0x0355
    end

    test "resolves legacy aliases" do
      assert Opcode.to_integer(:client_hello_auth_realm) == 0x0592
      assert Opcode.to_integer(:server_world_enter) == 0x00AD
      assert Opcode.to_integer(:server_quest_list) == 0x035F
    end

    test "raises for invented opcodes" do
      assert_raise ArgumentError, fn -> Opcode.to_integer(:server_telegraph) end
      assert Opcode.fetch(:server_telegraph) == :error
      refute Opcode.known?(:client_set_target)
    end
  end

  describe "from_integer/1" do
    test "returns canonical atom" do
      assert Opcode.from_integer(0x0003) == {:ok, :server_hello}
      assert Opcode.from_integer(0x0076) == {:ok, :server_auth_encrypted}
      assert Opcode.from_integer(0x0592) == {:ok, :client_hello_auth}
      assert Opcode.from_integer(0x07DF) == {:ok, :client_realm_select}
    end

    test "returns error for unknown opcode" do
      assert Opcode.from_integer(0xFFFF) == {:error, :unknown_opcode}
    end
  end

  describe "name/1" do
    test "returns NexusForever name" do
      assert Opcode.name(:server_hello) == "ServerHello"
      assert Opcode.name(:client_hello_auth_realm) == "ClientHelloAuth"
      assert Opcode.name(0x07FF) == "ServerSpellStart"
      assert Opcode.name(0xFFFF) == "Unknown(0xFFFF)"
    end
  end

  test "every default handler is registered on a real opcode" do
    for {opcode, handler} <- PacketRegistry.defaults() do
      assert Opcode.known?(opcode), "#{inspect(handler)} registered on unknown opcode #{opcode}"
    end
  end
end
