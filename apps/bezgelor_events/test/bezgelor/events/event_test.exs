defmodule Bezgelor.Events.EventTest do
  use ExUnit.Case, async: true

  alias Bezgelor.Events.{Event, Ip, Taxonomy}

  @at 1_791_700_000_123_456

  test "columns, subject and data" do
    row =
      Event.to_row(
        Taxonomy.fetch(:quest_completed),
        %{character_id: 42, account_id: 7, world_id: 426, instance_id: 1, quest_id: 3480, xp: 152, conn_id: "c1"},
        @at
      )

    assert row.type == "quest.completed"
    assert row.category == "progression"
    assert row.v == Taxonomy.version()
    assert row.character_id == 42 and row.account_id == 7 and row.world_id == 426 and row.instance_id == 1
    assert row.subject_type == "quest" and row.subject_id == 3480
    assert row.data == %{"xp" => 152}
    assert row.conn_id == "c1"
    assert DateTime.to_unix(row.occurred_at, :microsecond) == @at
    assert row.ip == nil and row.ip_hash == nil
  end

  test "participants exclude the actor and are unique" do
    row =
      Event.to_row(Taxonomy.fetch(:combat_kill), %{character_id: 1, participant_character_ids: [3, 1, 2, 3, nil]}, @at)

    assert row.participant_character_ids == [2, 3]
  end

  test "an IP becomes a salted hash and the raw address" do
    row = Event.to_row(Taxonomy.fetch(:session_login), %{account_id: 1, ip: "10.1.2.3"}, @at)
    assert row.ip == %Postgrex.INET{address: {10, 1, 2, 3}}
    assert row.ip_hash == Ip.hash({10, 1, 2, 3})
    assert String.length(row.ip_hash) == 32
    refute row.ip_hash == Ip.hash("10.1.2.4")
    refute Map.has_key?(row.data, "ip")
  end

  test "values that do not fit a column stay in data; data is JSON-safe" do
    row =
      Event.to_row(
        Taxonomy.fetch(:session_teleported),
        %{character_id: 1, instance_id: {3, 1}, kind: :gm, at: {1.0, 2.0}, pid: self()},
        @at
      )

    assert row.instance_id == nil
    assert row.data["instance_id"] == [3, 1]
    assert row.data["kind"] == "gm"
    assert row.data["at"] == [1.0, 2.0]
    assert is_binary(row.data["pid"])
    assert {:ok, _} = Jason.encode(row.data)
  end

  test "debug rows fold the subject and amount into data" do
    row = Event.to_debug_row(Taxonomy.fetch(:combat_cast), %{character_id: 5, spell4_id: 123, target: 9}, @at)
    assert row.type == "combat.cast"
    assert row.data == %{"spell4_id" => 123, "target" => 9}

    row = Event.to_debug_row(Taxonomy.fetch(:combat_damage_dealt), %{character_id: 5, amount: 77}, @at)
    assert row.data["amount"] == 77
    refute Map.has_key?(row, :ip)
  end
end
