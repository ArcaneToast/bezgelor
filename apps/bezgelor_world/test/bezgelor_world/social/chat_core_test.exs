defmodule BezgelorWorld.Social.Chat.CoreTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorProtocol.Packets.World.Chat.ServerPackets, as: P
  alias BezgelorWorld.Social.Chat.Core

  @alice %{id: 1, name: "Alice"}
  @bob %{id: 2, name: "Bob"}
  @carol %{id: 3, name: "Carol"}

  # A state with the channel "Tanks" (id 10) created by Alice, and Bob, Carol joined.
  defp channel_state(opts \\ []) do
    state = Core.add_channel(Core.new(), %{id: 10, type: 18, name: "Tanks", password: opts[:password]})
    {:ok, state, _} = Core.join_channel(state, Core.channel(state, 10), @alice, opts[:password] || "", 1)
    {:ok, state, _} = Core.join_channel(state, Core.channel(state, 10), @bob, opts[:password] || "", 2)
    {:ok, state, _} = Core.join_channel(state, Core.channel(state, 10), @carol, opts[:password] || "", 3)
    state
  end

  defp sends(effects, cid), do: for({:send, ^cid, packet} <- effects, do: packet)
  defp db(effects), do: for({:db, op} <- effects, do: op)

  describe "join" do
    test "a channel that doesn't exist yet has to be created" do
      assert :create = Core.join(Core.new(), @alice, 18, "Tanks", "", 1, 20)
    end

    test "bad names and passwords are refused before creating" do
      assert {:error, :bad_name} = Core.join(Core.new(), @alice, 18, "", "", 1, 20)
      assert {:error, :bad_name} = Core.join(Core.new(), @alice, 18, "no!", "", 1, 20)
      assert {:error, :bad_name} = Core.join(Core.new(), @alice, 18, String.duplicate("a", 33), "", 1, 20)
      assert {:error, :bad_password} = Core.join(Core.new(), @alice, 18, "Tanks", String.duplicate("a", 40), 1, 20)
    end

    test "only custom channels are joined this way" do
      assert {:error, :throttled} = Core.join(Core.new(), @alice, 11, "Trade", "", 1, 20)
    end

    test "the first member owns the channel" do
      state = Core.add_channel(Core.new(), %{id: 10, type: 18, name: "Tanks"})
      {:ok, state, effects} = Core.join_channel(state, Core.channel(state, 10), @alice, "", 4)

      assert Core.channel(state, 10).owner == 1
      assert %{flags: 1, position: 4} = Core.channel(state, 10).members[1]

      assert [{:add_member, 10, 1, 1, 4}, {:update_channel, 10, %{owner_character_id: 1}}] == db(effects)
      assert [%P.Join{channel_id: 18, chat_id: 10, name: "Tanks", member_count: 1, flags: 1, order: 4}] =
               sends(effects, 1)
    end

    test "later members are plain members; the join tells them the member count and their flags" do
      state = channel_state()
      assert Core.channel(state, 10).members[2].flags == 0
      packet = Core.join_packet(Core.channel(state, 10), 2)
      assert %P.Join{member_count: 3, flags: 0, order: 2} = packet
    end

    test "joining twice, a wrong password, and the channel limit" do
      state = channel_state()
      assert {:error, :already_member} = Core.join_channel(state, Core.channel(state, 10), @bob, "", 1)

      locked = channel_state(password: "secret")
      newcomer = %{id: 9, name: "Dave"}
      assert {:error, :bad_password} = Core.join_channel(locked, Core.channel(locked, 10), newcomer, "nope", 1)
      assert {:ok, _, _} = Core.join_channel(locked, Core.channel(locked, 10), newcomer, "secret", 1)

      assert {:error, :too_many_custom_channels} = Core.join(state, @alice, 18, "Another", "", 1, 1)
    end

    test "channels are found by name regardless of case" do
      state = channel_state()
      assert Core.find(state, 18, "tANKS").id == 10
      assert {:ok, _, _} = Core.join(state, %{id: 9, name: "Dave"}, 18, "tanks", "", 1, 20)
    end
  end

  describe "leave" do
    test "a member leaves and is told" do
      {:ok, state, effects} = Core.leave(channel_state(), 2, 10)
      refute Map.has_key?(Core.channel(state, 10).members, 2)
      assert [{:remove_member, 10, 2}] = db(effects)
      assert [%P.Leave{channel_id: 18, chat_id: 10, reason: 0}] = sends(effects, 2)
      assert Core.channels_of(state, 2) == []
    end

    test "the owner leaving passes the channel to a moderator first, else the lowest member" do
      state = channel_state()
      {:ok, state, _} = Core.set_moderator(state, 1, 10, "Carol", true)
      {:ok, state, effects} = Core.leave(state, 1, 10)
      assert Core.channel(state, 10).owner == 3
      assert Core.channel(state, 10).members[3].flags == 3
      assert {:update_channel, 10, %{owner_character_id: 3}} in db(effects)
      assert {:set_flags, 10, 3, 3} in db(effects)

      {:ok, state, _} = Core.leave(state, 3, 10)
      assert Core.channel(state, 10).owner == 2
    end

    test "the last member leaving deletes the channel" do
      {:ok, state, _} = Core.leave(channel_state(), 2, 10)
      {:ok, state, _} = Core.leave(state, 3, 10)
      {:ok, state, effects} = Core.leave(state, 1, 10)
      assert Core.channel(state, 10) == nil
      assert Core.find(state, 18, "Tanks") == nil
      assert {:delete_channel, 10} in db(effects)
    end

    test "leaving a channel you are not in, or that does not exist" do
      assert {:error, :not_member} = Core.leave(channel_state(), 99, 10)
      assert {:error, :doesnt_exist} = Core.leave(channel_state(), 1, 77)
    end
  end

  describe "kick" do
    test "the owner and moderators kick; everyone hears the action; the target is told it was kicked" do
      state = channel_state()
      {:ok, state, effects} = Core.kick(state, 1, 10, "bob")

      refute Map.has_key?(Core.channel(state, 10).members, 2)
      assert [%P.Action{action: 6}, %P.Leave{reason: 1}] = sends(effects, 2)

      for cid <- [1, 3] do
        assert [%P.Action{action: 6, actor: "Alice", acted_on: "Bob", channel_id: 18, chat_id: 10}] =
                 sends(effects, cid)
      end
    end

    test "a plain member can't, nor can one kick oneself or a stranger" do
      state = channel_state()
      assert {:error, :no_permissions} = Core.kick(state, 2, 10, "Carol")
      assert {:error, :invalid_character_name} = Core.kick(state, 1, 10, "Alice")
      assert {:error, :not_member} = Core.kick(state, 1, 10, "Nobody")
      assert {:error, :not_member} = Core.kick(state, 99, 10, "Bob")
    end

    test "a moderator can kick" do
      {:ok, state, _} = Core.set_moderator(channel_state(), 1, 10, "Bob", true)
      assert {:ok, _, _} = Core.kick(state, 2, 10, "Carol")
    end
  end

  describe "ownership, moderators, mutes, password" do
    test "passing the owner" do
      {:ok, state, effects} = Core.pass_owner(channel_state(), 1, 10, "Bob")
      assert Core.channel(state, 10).owner == 2
      assert Core.channel(state, 10).members[1].flags == 0
      assert Core.channel(state, 10).members[2].flags == 1
      assert [%P.Action{action: 1} | _] = sends(effects, 3)
      assert {:error, :no_permissions} = Core.pass_owner(state, 1, 10, "Carol")
      assert {:error, :invalid_character_name} = Core.pass_owner(state, 2, 10, "Bob")
    end

    test "only the owner makes moderators" do
      state = channel_state()
      {:ok, state, effects} = Core.set_moderator(state, 1, 10, "Bob", true)
      assert Core.channel(state, 10).members[2].flags == 2
      assert [%P.Action{action: 2}, %P.Flag{flags: 2}] = sends(effects, 2)
      assert {:error, :no_permissions} = Core.set_moderator(state, 2, 10, "Carol", true)

      {:ok, state, effects} = Core.set_moderator(state, 1, 10, "Bob", false)
      assert Core.channel(state, 10).members[2].flags == 0
      assert [%P.Action{action: 3} | _] = sends(effects, 3)
    end

    test "a muted member can't speak" do
      state = channel_state()
      assert {:ok, _channel} = Core.can_speak(state, 2, 10)

      {:ok, state, effects} = Core.set_muted(state, 1, 10, "Bob", true)
      assert [%P.Action{action: 4}, %P.Flag{flags: 4}] = sends(effects, 2)
      assert {:error, :no_speaking} = Core.can_speak(state, 2, 10)
      assert {:error, :not_member} = Core.can_speak(state, 99, 10)
      assert {:error, :doesnt_exist} = Core.can_speak(state, 1, 77)

      {:ok, state, _} = Core.set_muted(state, 1, 10, "Bob", false)
      assert {:ok, _} = Core.can_speak(state, 2, 10)
      assert {:error, :no_permissions} = Core.set_muted(state, 2, 10, "Carol", true)
    end

    test "the password" do
      state = channel_state()
      {:ok, state, effects} = Core.set_password(state, 1, 10, "hunter2")
      assert Core.channel(state, 10).password == "hunter2"
      assert {:update_channel, 10, %{password: "hunter2"}} in db(effects)
      assert [%P.Action{action: 8, acted_on: ""}] = sends(effects, 2)

      {:ok, state, effects} = Core.set_password(state, 1, 10, "")
      assert Core.channel(state, 10).password == nil
      assert [%P.Action{action: 9}] = sends(effects, 2)

      assert {:error, :no_permissions} = Core.set_password(state, 2, 10, "x")
      assert {:error, :invalid_password_text} = Core.set_password(state, 1, 10, String.duplicate("a", 40))
    end

    test "list shows names and flags to a member only" do
      state = channel_state()
      {:ok, ^state, effects} = Core.list(state, 2, 10)
      assert [%P.MemberList{channel_id: 18, chat_id: 10, members: [{"Alice", 1}, {"Bob", 0}, {"Carol", 0}]}] =
               sends(effects, 2)

      assert {:error, :not_member} = Core.list(state, 99, 10)
    end
  end

  describe "forget" do
    test "removes a character from all its channels without telling it" do
      {state, effects} = Core.forget(channel_state(), 2)
      refute Map.has_key?(Core.channel(state, 10).members, 2)
      assert sends(effects, 2) == []
      assert {:remove_member, 10, 2} in db(effects)
    end
  end

  test "result codes are the client's ChatResult values" do
    assert Core.result_code(:ok) == 0
    assert Core.result_code(:bad_password) == 2
    assert Core.result_code(:no_permissions) == 3
    assert Core.result_code(:no_speaking) == 4
    assert Core.result_code(:already_member) == 12
    assert Core.result_code(:not_member) == 14
    assert Core.result_code(:gm_muted) == 21
    assert Core.result_code(:too_many_custom_channels) == 23
  end
end
