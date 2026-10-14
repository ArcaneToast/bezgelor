defmodule BezgelorPortalWeb.Admin.CharacterSpellsLiveTest do
  @moduledoc """
  The character page's Spells tab: an online character's auras, resources and
  cooldowns read from its zone, the GM "Clear auras" action (audit logged),
  and the effect telemetry table.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  @moduletag permissions: ["characters.view", "characters.modify_spells"]

  alias BezgelorCore.Entity
  alias BezgelorDb.{Accounts, Characters}
  alias BezgelorWorld.WorldManager
  alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

  # A world id with no creature spawns, so the instance starts empty and fast.
  @world_id 59_998
  @guid 0x2000_7001

  setup do
    {:ok, account} = Accounts.create_account("spells#{System.unique_integer([:positive])}@test.local", "password")

    realm =
      List.first(BezgelorDb.Realms.list_realms()) ||
        elem(BezgelorDb.Realms.create_realm(%{name: "SpellRealm", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "Auric#{rem(System.unique_integer([:positive]), 100_000)}",
        sex: 0,
        race: 1,
        class: 7,
        faction_id: 166,
        world_id: 426,
        world_zone_id: 1
      })

    {:ok, _pid} = InstanceSupervisor.start_instance(@world_id, 1, %{id: @world_id, name: "Spell Test Zone"})
    on_exit(fn -> InstanceSupervisor.stop_instance(@world_id, 1) end)
    {:ok, character: character}
  end

  defp go_online(character) do
    entity = %Entity{
      guid: @guid,
      type: :player,
      name: character.name,
      level: 6,
      position: {0.0, 0.0, 0.0},
      rotation: {0.0, 0.0, 0.0},
      health: 100,
      max_health: 100
    }

    :ok =
      Instance.enter({@world_id, 1}, entity, %{id: character.id, name: character.name, race: 1, sex: 0, class: 7, level: 6, faction_id: 166}, self())

    :ok = WorldManager.register_session(character.account_id, character.id, character.name, self())
    :ok = WorldManager.set_entity_guid(character.account_id, @guid)
    :ok = WorldManager.update_session_zone(character.account_id, @world_id, 1)
    on_exit(fn -> WorldManager.unregister_session(character.account_id) end)
  end

  test "an offline character's tab says so and shows the effect telemetry", %{conn: conn, character: character} do
    {:ok, view, _html} = live(conn, ~p"/admin/characters/#{character.id}")
    html = view |> element("button[phx-value-tab='spells']") |> render_click()
    assert html =~ "Offline"
    assert html =~ "Spell effects run since start"
  end

  test "an online character's auras show, and Clear auras removes them (audit logged)",
       %{conn: conn, character: character, admin: admin} do
    go_online(character)

    # Spell Surge (47273) puts its buff (47439) on the Spellslinger.
    Instance.cast_spell({@world_id, 1}, @guid, %{spell4_id: 47273})
    assert eventually(fn -> match?({:ok, %{auras: [_ | _]}}, BezgelorWorld.Portal.character_spell_state(character.id)) end)

    {:ok, view, _html} = live(conn, ~p"/admin/characters/#{character.id}")
    html = view |> element("button[phx-value-tab='spells']") |> render_click()
    assert html =~ "Spellslinger - Spell Surge - Buff"
    assert html =~ "until removed"

    html = view |> element("button", "Clear auras") |> render_click()
    assert html =~ "Cleared"
    assert {:ok, %{auras: []}} = BezgelorWorld.Portal.character_spell_state(character.id)

    assert Enum.any?(BezgelorDb.Authorization.get_account_audit_history(admin), &(&1.action == "character.clear_auras"))
  end

  test "an online character's Endurance, Dash and movement mode show", %{conn: conn, character: character} do
    go_online(character)

    # Sprint mode out of combat: Sprint - Tier 2 (Zone.Mobility).
    Instance.mobility({@world_id, 1}, @guid, {:move_speed, 2})

    assert eventually(fn ->
             match?({:ok, %{mobility: %{mode: 2}, auras: [_ | _]}}, BezgelorWorld.Portal.character_spell_state(character.id))
           end)

    {:ok, view, _html} = live(conn, ~p"/admin/characters/#{character.id}")
    html = view |> element("button[phx-value-tab='spells']") |> render_click()
    assert html =~ "Endurance"
    assert html =~ "Dash"
    assert html =~ "Movement mode"
    assert html =~ "Sprint  - Tier 2"
  end

  defp eventually(fun, tries \\ 40) do
    cond do
      fun.() -> true
      tries == 0 -> false
      true -> Process.sleep(50) && eventually(fun, tries - 1)
    end
  end
end
