defmodule BezgelorWorld.SocialCase do
  @moduledoc """
  Helpers for testing the social services with real database characters and
  fake connections: a "connection" is a process that forwards the packets cast
  to it to the test, so the tests can compare them with the encoded structs.
  """

  alias BezgelorDb.{Accounts, Characters, Realms}
  alias BezgelorWorld.Social
  alias BezgelorWorld.Social.{Chat, Friends, Presence}

  @doc """
  Check out a shared database connection for the test and, when it ends, take
  everyone offline before the connection goes (the services write to the
  database when a player logs out).
  """
  def start_db do
    owner = Ecto.Adapters.SQL.Sandbox.start_owner!(BezgelorDb.Repo, shared: true)

    ExUnit.Callbacks.on_exit(fn ->
      for %{character_id: id} <- Presence.all(), do: Presence.offline(id)
      settle()
      Ecto.Adapters.SQL.Sandbox.stop_owner(owner)
    end)

    reset_chat()
    :ok
  end

  @doc "Create an account with a character (race 1, Dominion, level 5); unique names."
  def create_character(prefix, attrs \\ %{}) do
    n = System.unique_integer([:positive])
    {:ok, account} = Accounts.create_account("socialcase#{n}@test.com", "password123")

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Test", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    # Letters only (names can't hold digits), unique per run.
    suffix = n |> Integer.to_string() |> String.to_charlist() |> Enum.map(&(&1 + 49)) |> to_string()

    {:ok, character} =
      Characters.create_character(
        account.id,
        Map.merge(
          %{
            name: prefix <> suffix,
            sex: 0,
            race: 1,
            class: 1,
            level: 5,
            realm_id: realm.id,
            faction_id: 166,
            world_id: 1,
            world_zone_id: 100
          },
          attrs
        )
      )

    character
  end

  @doc "A fake connection: packets cast to it arrive as `{tag, opcode, payload}` in the test process."
  def connection(tag) do
    test = self()

    spawn(fn ->
      loop = fn loop ->
        receive do
          {:"$gen_cast", {:send_packet, opcode, data}} -> send(test, {tag, opcode, data})
        end

        loop.(loop)
      end

      loop.(loop)
    end)
  end

  @doc "Put a character online (as the zone does when it enters a world). Returns the connection pid."
  def login(character, tag \\ nil, attrs \\ %{}) do
    tag = tag || character.id
    pid = connection(tag)

    Presence.online(
      Map.merge(
        %{
          character_id: character.id,
          account_id: character.account_id,
          name: character.name,
          faction: character.faction_id,
          race: character.race,
          class: character.class,
          sex: character.sex,
          path: 0,
          level: character.level,
          world_id: character.world_id || 1,
          instance_id: 1,
          world_zone_id: character.world_zone_id || 100,
          guid: character.id + 1_000_000,
          connection: pid
        },
        attrs
      )
    )

    settle()
    pid
  end

  @doc "Take a character offline (logout)."
  def logout(character, pid) do
    Presence.offline(character.id, pid)
    settle()
  end

  @doc "Let every service handle what was cast to it so far."
  def settle do
    Presence.sync()
    Friends.sync()
    Chat.sync()
    Presence.sync()
    :ok
  end

  @doc "All packets that arrived for `tag` within `ms`, as `[{opcode, payload}]`."
  def packets(tag, ms \\ 150) do
    receive do
      {^tag, opcode, data} -> [{opcode, data} | packets(tag, ms)]
    after
      ms -> []
    end
  end

  @doc "Wait for a packet of `opcode` for `tag`; returns its payload (other packets are kept out of the way)."
  def expect(tag, opcode, ms \\ 1000) do
    receive do
      {^tag, ^opcode, data} -> data
      {^tag, _other, _data} -> expect(tag, opcode, ms)
    after
      ms -> raise ExUnit.AssertionError, message: "no #{opcode} for #{inspect(tag)}"
    end
  end

  @doc "Is a packet of `opcode` among those received (and consumed up to the wait)?"
  def received?(tag, opcode, ms \\ 150) do
    Enum.any?(packets(tag, ms), fn {op, _} -> op == opcode end)
  end

  @doc "The encoded form of a packet struct, to compare payloads with."
  defdelegate encode(packet), to: Social

  @doc "Reset the in-memory chat state to what the (sandboxed) database holds."
  def reset_chat, do: Chat.reload()
end
