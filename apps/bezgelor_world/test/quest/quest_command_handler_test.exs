defmodule BezgelorWorld.Quest.QuestCommandHandlerTest do
  @moduledoc """
  `/c quest ...` through the real handlers (the client's ClientCheat, as a tester types it): a logged in
  character, the replies, the quest in the zone's log and the store, and the permission.
  """
  use BezgelorDb.DataCase

  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorProtocol.{Connection, PacketReader, PacketWriter}
  alias BezgelorProtocol.Handler.{CharacterSelectHandler, WorldEntryHandler}
  alias BezgelorWorld.Handler.ClientCheatHandler
  alias BezgelorWorld.Quest.MemoryStore
  alias BezgelorWorld.Zone.InstanceSupervisor

  # A small real world (a World table entry without creature spawns).
  @start_world 625

  setup do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, true)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :gm_commands_for_all) end)

    {:ok, account} =
      Accounts.create_account("qc#{System.unique_integer([:positive])}@test.com", "password123")

    realm =
      List.first(Realms.list_realms()) ||
        elem(
          Realms.create_realm(%{name: "QcRealm", address: "127.0.0.1", port: 24000, type: :pve}),
          1
        )

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Qctester#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        faction_id: 166,
        world_id: @start_world,
        world_zone_id: 0,
        location_x: 10.0,
        location_y: 20.0,
        location_z: 30.0
      })

    on_exit(fn ->
      InstanceSupervisor.stop_instance(@start_world, 1)
      MemoryStore.reset(character.id)
    end)

    state = %Connection{
      connection_type: :world,
      state: :authenticated,
      buffer: <<>>,
      session_data: %{account_id: account.id}
    }

    {:ok, character: character, state: log_in(state, character)}
  end

  defp log_in(state, character) do
    {:reply_multi_world_encrypted, _packets, state} =
      CharacterSelectHandler.handle(<<character.id::little-64>>, state)

    {:reply_multi_world_encrypted, _entry, state} = WorldEntryHandler.handle(<<>>, state)
    state
  end

  defp cheat(text),
    do: PacketWriter.new() |> PacketWriter.write_wide_string(text) |> PacketWriter.to_binary()

  defp run(state, line) do
    {:reply_multi_world_encrypted, packets, state} = ClientCheatHandler.handle(cheat(line), state)
    {packets, state}
  end

  defp texts(packets), do: for({:server_chat, payload} <- packets, do: system_text(payload))

  defp system_text(payload) do
    {:ok, _channel, r} = PacketReader.read_bits(PacketReader.new(payload), 14)
    {:ok, _chat_id, r} = PacketReader.read_bits(r, 64)
    {:ok, _flags, r} = PacketReader.read_bits(r, 3)
    {:ok, _from_realm_id, r} = PacketReader.read_bits(r, 14)
    {:ok, _from_id, r} = PacketReader.read_bits(r, 64)
    {:ok, _from_name, r} = PacketReader.read_wide_string(r)
    {:ok, _from_realm, r} = PacketReader.read_wide_string(r)
    {:ok, _presence, r} = PacketReader.read_bits(r, 3)
    {:ok, text, _r} = PacketReader.read_wide_string(r)
    text
  end

  test "add, list, complete, finish and reset by id", %{state: state, character: character} do
    {packets, state} = run(state, "quest add 5960")
    assert [text] = texts(packets)
    assert text =~ "Gave you 'Skeech Incursion' (quest 5960)."
    assert %{state: 1} = get_in(MemoryStore.dump(character.id), [:quests, 5960])

    {packets, state} = run(state, "quest list")
    assert ["Your active quests:", line] = texts(packets)
    assert line =~ "5960 'Skeech Incursion' - 0%/100%, 0/5"

    {packets, state} = run(state, "quest complete 5960")
    assert [text] = texts(packets)
    assert text =~ "ready to hand in"
    assert %{state: 2} = get_in(MemoryStore.dump(character.id), [:quests, 5960])

    {packets, state} = run(state, "quest finish 5960")
    assert [text] = texts(packets)
    assert text =~ "Handed in 'Skeech Incursion' (quest 5960) with its rewards."
    assert %{state: 3} = get_in(MemoryStore.dump(character.id), [:quests, 5960])

    {packets, _state} = run(state, "quest reset 5960")
    assert [text] = texts(packets)
    assert text =~ "Took 'Skeech Incursion' (quest 5960) out of your quest log and history."
    assert get_in(MemoryStore.dump(character.id), [:quests, 5960]) == nil
  end

  test "title words: a list, then the number picks", %{state: state, character: character} do
    {packets, state} = run(state, "quest add skeech")
    assert [header | lines] = texts(packets)
    assert header == "Several quests match. Type /c quest add <number>:"

    [n] =
      for line <- lines, line =~ "(quest 5960)", [_, n] <- [Regex.run(~r/^(\d)\./, line)], do: n

    assert get_in(MemoryStore.dump(character.id), [:quests, 5960]) == nil

    {packets, state} = run(state, "quest add #{n}")
    assert [text] = texts(packets)
    assert text =~ "Gave you 'Skeech Incursion' (quest 5960)."
    assert %{state: 1} = get_in(MemoryStore.dump(character.id), [:quests, 5960])

    {packets, _state} = run(state, "quest reset skeech incursion")
    assert [text] = texts(packets)
    assert text =~ "Took 'Skeech Incursion'"
  end

  test "prep by title completes the chain and the real accept follows", %{
    state: state,
    character: character
  } do
    {packets, _state} = run(state, "quest prep skeech incursion")
    assert [completed, heard, offered] = texts(packets)
    assert completed =~ ~r/^Completed 8 earlier quests: 5855 '.+', 5856/

    # 5960 is offered only after the Caretaker's call (2624), which the skipped steps of 5959 would have rung.
    assert heard =~ ~r/^Counted as heard the communicator calls .+ 5960 'Skeech Incursion'\.$/
    assert offered =~ "is now offered by The Caretaker"

    for id <- [5857, 5859, 5860, 5959],
        do: assert(%{state: 3} = get_in(MemoryStore.dump(character.id), [:quests, id]))

    assert %{state: 5} = get_in(MemoryStore.dump(character.id), [:quests, 5960])
  end

  test "help and usage name the forms", %{state: state} do
    {packets, state} = run(state, "help")
    assert [help] = texts(packets)

    assert help =~ "/c quest add|prep|complete|finish|reset|info <id or title>" and
             help =~ "/c quest list"

    {packets, _} = run(state, "quest")
    assert [usage] = texts(packets)
    assert usage =~ "/c quest prep <id or title>"
  end

  test "without the permission (and without the dev flag) none of the forms work", %{
    state: state,
    character: character
  } do
    Application.put_env(:bezgelor_world, :gm_commands_for_all, false)

    for line <- [
          "quest add 5960",
          "quest prep 5960",
          "quest complete 5960",
          "quest finish 5960",
          "quest reset 5960",
          "quest list"
        ] do
      {packets, _state} = run(state, line)
      assert [denied] = texts(packets)
      assert denied =~ "You don't have permission to use this command"
    end

    assert get_in(MemoryStore.dump(character.id), [:quests, 5960]) == nil
  end
end
