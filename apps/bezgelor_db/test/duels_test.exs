defmodule BezgelorDb.DuelsTest do
  use ExUnit.Case

  alias BezgelorDb.{Accounts, Characters, Duels, Repo}

  @moduletag :database

  setup do
    case Repo.start_link([]) do
      {:ok, _pid} -> :ok
      {:error, {:already_started, _pid}} -> :ok
    end

    :ok = Ecto.Adapters.SQL.Sandbox.checkout(Repo)
    Ecto.Adapters.SQL.Sandbox.mode(Repo, {:shared, self()})

    email = "duel_test#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")

    realm =
      List.first(BezgelorDb.Realms.list_realms()) ||
        elem(
          BezgelorDb.Realms.create_realm(%{
            name: "Duel",
            address: "127.0.0.1",
            port: 24000,
            type: :pve
          }),
          1
        )

    [a, b, c] =
      for prefix <- ~w(Ann Bea Cid) do
        {:ok, ch} =
          Characters.create_character(account.id, %{
            realm_id: realm.id,
            name: prefix <> "#{System.unique_integer([:positive])}",
            sex: 0,
            race: 1,
            class: 1,
            faction_id: 167,
            world_id: 426,
            world_zone_id: 647
          })

        ch
      end

    {:ok, a: a, b: b, c: c}
  end

  defp duel(winner, loser, reason \\ "defeated", minutes_ago \\ 0) do
    ended = DateTime.add(DateTime.utc_now(), -minutes_ago * 60, :second)

    {:ok, row} =
      Duels.record(%{
        challenger_id: winner.id,
        opponent_id: loser.id,
        challenger_name: winner.name,
        opponent_name: loser.name,
        winner_id: if(reason == "cancelled", do: nil, else: winner.id),
        loser_id: if(reason == "cancelled", do: nil, else: loser.id),
        reason: reason,
        cause: reason,
        world_id: 426,
        started_at: DateTime.add(ended, -30, :second),
        ended_at: ended,
        duration_ms: 30_000
      })

    row
  end

  test "record, recent (newest first, per character), a character's record", %{a: a, b: b, c: c} do
    duel(a, b, "defeated", 3)
    duel(b, a, "forfeit", 2)
    duel(a, c, "cancelled", 1)
    duel(c, b, "left_area", 0)

    assert [%{reason: "left_area"}, %{reason: "cancelled"} | _] = Duels.recent(10)
    assert length(Duels.recent(10, a.id)) == 3
    assert %{wins: 1, losses: 1, cancelled: 1, total: 3} = Duels.record_for(a.id)
    assert %{wins: 1, losses: 2, cancelled: 0, total: 3} = Duels.record_for(b.id)
  end

  test "standings: most wins first, cancelled duels don't count", %{a: a, b: b, c: c} do
    duel(a, b)
    duel(a, c)
    duel(b, c)
    duel(c, a, "cancelled")

    assert [
             %{character_id: id_a, wins: 2, losses: 0, name: name_a},
             %{wins: 1, losses: 1},
             %{wins: 0, losses: 2}
           ] =
             Duels.standings(10)

    assert id_a == a.id and name_a == a.name
  end

  test "an invalid reason is refused", %{a: a, b: b} do
    assert {:error, changeset} =
             Duels.record(%{
               challenger_name: a.name,
               opponent_name: b.name,
               reason: "won",
               cause: "x",
               started_at: DateTime.utc_now(),
               ended_at: DateTime.utc_now()
             })

    assert changeset.errors[:reason]
  end

  test "Characters.set_flag sets and clears one bit, repeatably", %{a: a} do
    assert {:ok, 8} = Characters.set_flag(a.id, 0x8, true)
    assert {:ok, 8} = Characters.set_flag(a.id, 0x8, true)
    assert {:ok, 0x28} = Characters.set_flag(a.id, 0x20, true)
    assert {:ok, 0x20} = Characters.set_flag(a.id, 0x8, false)
    assert Characters.get_character(a.id).flags == 0x20
    assert {:error, :not_found} = Characters.set_flag(-1, 0x8, true)
  end
end
