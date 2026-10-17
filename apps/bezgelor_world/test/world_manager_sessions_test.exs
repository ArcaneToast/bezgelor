defmodule BezgelorWorld.WorldManagerSessionsTest do
  use ExUnit.Case, async: false
  @moduletag :no_client_data

  alias BezgelorWorld.WorldManager

  setup do
    # Start WorldManager for tests
    case WorldManager.start_link() do
      {:ok, pid} ->
        on_exit(fn -> Process.exit(pid, :normal) end)

      {:error, {:already_started, _}} ->
        :ok
    end

    :ok
  end

  describe "register_session/4" do
    test "stores character_name in session" do
      :ok = WorldManager.register_session(1, 100, "TestChar", self())

      session = WorldManager.get_session(1)
      assert session.character_name == "TestChar"
      assert session.character_id == 100
      assert session.connection_pid == self()
    end

    test "allows nil character_name" do
      :ok = WorldManager.register_session(2, 200, nil, self())

      session = WorldManager.get_session(2)
      assert session.character_name == nil
    end
  end

  describe "find_session_by_name/1" do
    test "finds session by exact name" do
      :ok = WorldManager.register_session(10, 100, "PlayerOne", self())

      result = WorldManager.find_session_by_name("PlayerOne")

      assert {10, session} = result
      assert session.character_name == "PlayerOne"
    end

    test "finds session case-insensitively" do
      :ok = WorldManager.register_session(11, 110, "PlayerTwo", self())

      assert {11, _} = WorldManager.find_session_by_name("playertwo")
      assert {11, _} = WorldManager.find_session_by_name("PLAYERTWO")
      assert {11, _} = WorldManager.find_session_by_name("PlAyErTwO")
    end

    test "returns nil when not found" do
      result = WorldManager.find_session_by_name("NonexistentPlayer")
      assert result == nil
    end

    test "returns nil for nil name queries" do
      :ok = WorldManager.register_session(12, 120, nil, self())

      # Searching for a name should not find a session with nil name
      result = WorldManager.find_session_by_name("SomeName")
      assert result == nil
    end
  end
end
