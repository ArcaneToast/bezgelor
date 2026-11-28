defmodule BezgelorWorld.E2E.CharacterSelectSlotsTest do
  @moduledoc """
  Character select on a Signature account, over the wire through the real world listener
  (`BezgelorWorld.TestClient`; every packet is checked by the real client's parser when it
  is available).

  The client counts the account's slots as the base 2 plus the BaseCharacterSlots
  entitlement (12) it is sent, and shows 'Unlock additional character slots' while the most
  a tier can reach, 14, is above that (CharacterSelect.lua `bCanGetNewSlot`; the 14 is
  RewardPropertyPremiumModifier rows 117 and 118 as WildStar64.exe 0x140436310 builds them,
  see `CharacterListHandler.character_slots/1`). So a Signature account is sent 12, and
  character creation allows as many characters as the client shows slots.
  """
  # Changes the realm id in application env and the account's roles: not async.
  use BezgelorDb.DataCase, async: false

  alias BezgelorDb.{Accounts, Authorization, Characters}
  alias BezgelorDb.Authorization.Sync
  alias BezgelorProtocol.{PacketReader, TcpListener}
  alias BezgelorWorld.DayOne.Wire
  alias BezgelorWorld.TestClient

  @moduletag timeout: 120_000

  # CharacterCreation 470: a Novice Medic (class 4), Exile Human.
  @medic_novice 470
  @base_character_slots 12
  # ServerCharacterCreate result: 3 success, 0x09 CreateFailed_AccountFull.
  @created 3

  setup_all do
    {:ok, _} =
      TcpListener.start_link(
        port: 0,
        handler: BezgelorProtocol.Connection,
        handler_opts: [connection_type: :world],
        name: :e2e_character_select_listener
      )

    on_exit(fn -> TcpListener.stop(:e2e_character_select_listener) end)
    {:ok, port: TcpListener.get_port(:e2e_character_select_listener)}
  end

  setup do
    ExUnit.CaptureIO.capture_io(fn -> Sync.run() end)

    # The character list and creation count the configured realm's characters.
    realm = ensure_realm()
    previous = Application.get_env(:bezgelor_realm, :realm_id)
    Application.put_env(:bezgelor_realm, :realm_id, realm.id)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_realm, :realm_id, previous),
        else: Application.delete_env(:bezgelor_realm, :realm_id)
    end)

    email = "slots#{System.unique_integer([:positive])}@test.com"
    {:ok, account} = Accounts.create_account(email, "password123")
    session_key = :crypto.strong_rand_bytes(16)
    {:ok, account} = Accounts.update_session_key(account, Base.encode16(session_key))

    {:ok, account: account, email: email, session_key: session_key, realm: realm}
  end

  # A new account holds the Player role, whose account.signature makes it Signature.
  defp signature!(account),
    do: assert(Authorization.has_permission?(account.id, "account.signature"))

  defp free!(account) do
    Authorization.remove_role(account, Authorization.get_role_by_name("Player"))
    refute Authorization.has_permission?(account.id, "account.signature")
  end

  defp characters!(ctx, n) do
    for _ <- 1..n//1 do
      {:ok, _} =
        Characters.create_character(
          ctx.account.id,
          character_attrs(%{realm_id: ctx.realm.id}),
          %{}, max_characters: 99)
    end
  end

  defp log_in(ctx) do
    ctx.port
    |> TestClient.connect()
    |> TestClient.hello_realm(ctx.account.id, ctx.session_key, ctx.email)
    |> TestClient.send_packet(:client_character_list, <<>>)
  end

  # ServerAccountEntitlements: count u32, then {EntitlementId u32, Count u32} each.
  defp entitlements(data) do
    {:ok, n, r} = PacketReader.read_uint32(PacketReader.new(data))

    {pairs, _} =
      Enum.map_reduce(1..n//1, r, fn _, r ->
        {:ok, id, r} = PacketReader.read_bits(r, 32)
        {:ok, count, r} = PacketReader.read_bits(r, 32)
        {{id, count}, r}
      end)

    Map.new(pairs)
  end

  defp create(client, name) do
    client =
      TestClient.send_packet(
        client,
        :client_character_create,
        Wire.character_create(@medic_novice, name, 0)
      )

    {client, data} = TestClient.expect(client, :server_character_create)
    {_id, _world, result} = Wire.character_created(data)
    {client, result}
  end

  defp name, do: "Slot#{rem(System.unique_integer([:positive]), 100_000_000)}"

  test "a Signature account holding one stored slot grant is still sent all 12 BaseCharacterSlots",
       ctx do
    signature!(ctx.account)
    # One BaseCharacterSlots grant (a store voucher, an admin's change): it used to replace
    # the tier's 12, so the client counted 3 slots and offered to sell the other 11.
    :ok = BezgelorDb.Entitlements.set_account(ctx.account.id, @base_character_slots, 1)

    client = log_in(ctx)
    {client, sent} = TestClient.expect(client, :server_account_entitlements)
    {client, tier} = TestClient.expect(client, :server_account_tier)
    {client, _} = TestClient.expect(client, :server_character_list)

    ents = entitlements(sent)
    assert ents[@base_character_slots] == 12
    # The two race and class combinations sold separately (Chua Warrior, Aurin Engineer).
    assert ents[61] == 1 and ents[62] == 1
    assert <<1, _::bits>> = tier
    TestClient.close(client)
  end

  test "each character list logs the tier, the slots and the classes the creation screen offers", ctx do
    level = Logger.level()
    Logger.configure(level: :info)
    on_exit(fn -> Logger.configure(level: level) end)

    log =
      ExUnit.CaptureLog.capture_log([level: :info], fn ->
        client = log_in(ctx)
        {client, _} = TestClient.expect(client, :server_character_list)
        TestClient.close(client)
      end)

    assert log =~ "[CharacterList] account #{ctx.account.id}: tier 1, slots 14 (base 2 + BaseCharacterSlots 12"
    # Every class has a Novice row, and the gated combinations are held.
    assert log =~ "novice classes [1, 2, 3, 4, 5, 7]"
    assert log =~ "held back []"
  end

  test "a Signature account creates its 13th and 14th characters (a Medic) and is refused a 15th",
       ctx do
    signature!(ctx.account)
    characters!(ctx, 12)

    client = log_in(ctx)
    {client, _} = TestClient.expect(client, :server_character_list)

    {client, result} = create(client, name())
    assert result == @created, "the 13th character was refused (result #{result})"
    {client, result} = create(client, name())
    assert result == @created, "the 14th character was refused (result #{result})"

    # Every slot the client shows is taken: CreateFailed_AccountFull.
    {client, result} = create(client, name())
    assert result != @created
    assert Characters.count_characters(ctx.account.id, ctx.realm.id) == 14
    TestClient.close(client)
  end

  test "a free account has the 2 slots the client shows", ctx do
    free!(ctx.account)
    characters!(ctx, 2)

    client = log_in(ctx)
    {client, sent} = TestClient.expect(client, :server_account_entitlements)
    {client, _} = TestClient.expect(client, :server_character_list)
    assert entitlements(sent)[@base_character_slots] == 0

    {client, result} = create(client, name())
    assert result != @created
    assert Characters.count_characters(ctx.account.id, ctx.realm.id) == 2
    TestClient.close(client)
  end
end
