defmodule BezgelorApi.HandoffDatabaseIdentityTest do
  @moduledoc """
  The database guard rails of the handoff (docs/design/test-world.md, "Guard rails"): the
  disposable marker a test world's database carries, live's database fingerprint in `hello`, and
  the test world's refusal to open its port when the fingerprints match (live's database).
  """
  use BezgelorDb.DataCase
  @moduletag no_client_data: :database

  alias BezgelorDb.DatabaseIdentity

  test "the disposable marker: absent on a database until marked (COMMENT is transactional)" do
    refute DatabaseIdentity.marked_disposable?()
    assert :ok = DatabaseIdentity.mark_disposable()
    assert DatabaseIdentity.marked_disposable?()
  end

  test "the fingerprint is stable, short and does not carry the database name" do
    fp = DatabaseIdentity.fingerprint()
    assert fp == DatabaseIdentity.fingerprint()
    assert fp =~ ~r/\A[0-9a-f]{32}\z/
    refute fp =~ DatabaseIdentity.name()
  end

  test "live's hello carries its database fingerprint (an additive v1 field)" do
    assert {200, %{database: fp, versions: [1], realm: _}} = BezgelorApi.Handoff.hello(%{}, 2)
    assert fp == DatabaseIdentity.fingerprint()
  end

  test "a test world on live's database: the gate refuses; another database or none (an older live) passes" do
    gate = BezgelorWorld.Handoff.Gate
    assert gate.same_database?(DatabaseIdentity.fingerprint())
    refute gate.same_database?(String.duplicate("0", 32))
    refute gate.same_database?(nil)
  end
end
