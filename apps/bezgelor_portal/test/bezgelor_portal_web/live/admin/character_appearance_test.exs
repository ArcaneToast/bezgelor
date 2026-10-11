defmodule BezgelorPortalWeb.Admin.CharacterAppearanceTest do
  @moduledoc """
  The Costumes and Pets tabs of the character page: what they show, what an admin
  can change (and that it is audited), and the player's own read-only view.
  """
  use BezgelorPortalWeb.AdminLiveCase, async: false

  alias BezgelorDb.{Accounts, Authorization, Characters, Collections, Costumes, GenericUnlocks, PetCustomisations, Realms}

  @moduletag permissions: ["characters.view", "collections.grant_costumes", "collections.grant_mounts"]

  # Chest armour (ItemSlot 1); Spell4 78178 summons a vanity pet.
  @chest 1
  @pet_spell 78_178

  defp character(account \\ nil) do
    account =
      account ||
        elem(Accounts.create_account("owner#{System.unique_integer([:positive])}@test.local", "password"), 1)

    realm =
      List.first(Realms.list_realms()) ||
        elem(Realms.create_realm(%{name: "Portal", address: "127.0.0.1", port: 24000, type: :pve}), 1)

    {:ok, character} =
      Characters.create_character(account.id, %{
        realm_id: realm.id,
        name: "App#{System.unique_integer([:positive])}",
        sex: 0,
        race: 1,
        class: 1,
        level: 3,
        faction_id: 167,
        world_id: 426,
        world_zone_id: 647
      })

    character
  end

  defp open(conn, character, tab) do
    {:ok, view, _html} = live(conn, ~p"/admin/characters/#{character.id}")
    html = view |> element("button[role=tab]", tab) |> render_click()
    {view, html}
  end

  # (sorted: entries made in the same second have no defined order)
  defp audit_actions(admin), do: Authorization.list_audit_log(admin_id: admin.id) |> Enum.map(& &1.action) |> Enum.sort()

  describe "costumes" do
    test "shows the slots, the saved costumes with their pieces, and the unlocked count", %{conn: conn} do
      character = character()
      Costumes.unlock_item(character.account_id, @chest)
      dye = BezgelorProtocol.Appearance.pack_dye_data([6, 0, 0])
      {:ok, _} = Costumes.save(character.id, 1, 0xFFFFFFFF, %{0 => %{item2_id: @chest, dye_data: dye}})
      Costumes.set_active(character.id, 1)

      {view, html} = open(conn, character, "Costumes")

      assert html =~ "Costume slots"
      assert has_element?(view, "#costume-slots", "4")
      assert has_element?(view, "#costume-count", "1")
      assert has_element?(view, "#unlocked-items", "1")
      assert has_element?(view, "#costume-1", "Costume 2")
      assert has_element?(view, "#costume-1 .badge", "worn")
      assert has_element?(view, "#costume-1", "Chest")
      assert has_element?(view, "#costume-1", "dye ramps 6/0/0")
    end

    test "clearing the costumes deletes them and is audited", %{conn: conn, admin: admin} do
      character = character()
      {:ok, _} = Costumes.save(character.id, 0, 0xFFFFFFFF, %{})
      {:ok, _} = Costumes.save(character.id, 1, 0xFFFFFFFF, %{})
      Costumes.set_active(character.id, 0)
      {view, _} = open(conn, character, "Costumes")

      html = view |> element("#clear-costumes") |> render_click()

      assert html =~ "Deleted 2 costumes"
      assert has_element?(view, "#no-costumes")
      assert Costumes.list(character.id) == []
      assert Costumes.active_index(character.id) == -1
      assert audit_actions(admin) == ["character.costume_clear"]
    end

    test "dyes: unlock one, unlock all, revoke", %{conn: conn, admin: admin} do
      character = character()
      {view, _} = open(conn, character, "Costumes")
      assert has_element?(view, "#dye-count", "0 of 251")

      view |> form("#dye-form", %{"entry_id" => "1"}) |> render_submit()
      assert GenericUnlocks.list(character.account_id) == [1]
      assert has_element?(view, "#dye-1")

      view |> element("#dye-1 button") |> render_click()
      assert GenericUnlocks.list(character.account_id) == []

      view |> element("#unlock-all-dyes") |> render_click()
      assert length(GenericUnlocks.list(character.account_id)) == 251
      assert has_element?(view, "#dye-count", "251 of 251")

      assert audit_actions(admin) == ["account.dye_revoke", "account.dye_unlock", "account.dye_unlock"]
    end

    test "an unknown dye entry is refused", %{conn: conn, admin: admin} do
      character = character()
      {view, _} = open(conn, character, "Costumes")
      html = view |> form("#dye-form", %{"entry_id" => "99999"}) |> render_submit()
      assert html =~ "is not a dye"
      assert audit_actions(admin) == []
    end

    @tag permissions: ["characters.view"]
    test "without the permission it is read only", %{conn: conn, admin: admin} do
      character = character()
      {:ok, _} = Costumes.save(character.id, 0, 0xFFFFFFFF, %{})
      {view, html} = open(conn, character, "Costumes")

      assert html =~ "Read only (needs collections.grant_costumes)"
      refute has_element?(view, "#clear-costumes")
      refute has_element?(view, "#unlock-all-dyes")
      assert audit_actions(admin) == []
    end
  end

  describe "pets" do
    test "lists vanity pets with their names, flair and named pets", %{conn: conn} do
      character = character()
      {:ok, _} = Collections.unlock_character_pet(character.id, @pet_spell, "test")
      PetCustomisations.unlock_flair(character.id, 5)
      PetCustomisations.rename(character.id, 0, 7, "Beep")
      {view, _} = open(conn, character, "Pets")

      assert has_element?(view, "#pet-count", "1")
      assert has_element?(view, "#pet-#{@pet_spell}")
      assert has_element?(view, "#flair-count", "1 of 336")
      assert has_element?(view, "#flair-list", "5")
      assert has_element?(view, "#customisations", "Beep")
    end

    test "teach and forget a vanity pet, audited (offline: stored)", %{conn: conn, admin: admin} do
      character = character()
      {view, _} = open(conn, character, "Pets")

      view |> form("#pet-form", %{"spell4_id" => "#{@pet_spell}"}) |> render_submit()
      assert Collections.get_character_pets(character.id) == [@pet_spell]
      assert has_element?(view, "#pet-#{@pet_spell}")

      view |> element("#pet-#{@pet_spell} button", "Forget") |> render_click()
      assert Collections.get_character_pets(character.id) == []

      assert audit_actions(admin) == ["character.pet_grant", "character.pet_revoke"]
    end

    test "a spell that isn't a vanity pet is refused", %{conn: conn, admin: admin} do
      character = character()
      {view, _} = open(conn, character, "Pets")
      html = view |> form("#pet-form", %{"spell4_id" => "2823"}) |> render_submit()
      assert html =~ "not_a_vanity_pet"
      assert Collections.get_character_pets(character.id) == []
      assert audit_actions(admin) == []
    end

    test "unlock flair", %{conn: conn, admin: admin} do
      character = character()
      {view, _} = open(conn, character, "Pets")

      view |> form("#flair-form", %{"flair_id" => "12"}) |> render_submit()
      assert PetCustomisations.flairs(character.id) == [12]
      html = view |> form("#flair-form", %{"flair_id" => "99999"}) |> render_submit()
      assert html =~ "unknown_flair"
      assert audit_actions(admin) == ["character.pet_flair_grant"]
    end

    @tag permissions: ["characters.view"]
    test "without the permission it is read only", %{conn: conn} do
      character = character()
      {view, html} = open(conn, character, "Pets")
      assert html =~ "Read only (needs collections.grant_mounts)"
      refute has_element?(view, "#pet-form")
      refute has_element?(view, "#flair-form")
    end
  end

  describe "the player's own page" do
    test "costumes and pets are shown read-only", %{conn: conn, admin: admin} do
      mine = character(admin)
      Costumes.unlock_item(admin.id, @chest)
      {:ok, _} = Costumes.save(mine.id, 0, 0xFFFFFFFF, %{0 => %{item2_id: @chest, dye_data: 0}})
      {:ok, _} = Collections.unlock_character_pet(mine.id, @pet_spell, "test")
      GenericUnlocks.unlock(admin.id, [1])

      {:ok, view, _html} = live(conn, ~p"/characters/#{mine.id}")

      html = view |> element(".tab", "Costumes") |> render_click()
      assert has_element?(view, "#costume-0", "Chest")
      assert has_element?(view, "#dye-1")
      refute html =~ "Read only"
      refute has_element?(view, "#clear-costumes")
      refute has_element?(view, "#unlock-all-dyes")
      refute has_element?(view, "#dye-1 button")

      view |> element(".tab", "Pets") |> render_click()
      assert has_element?(view, "#pet-#{@pet_spell}")
      refute has_element?(view, "#pet-form")
      refute has_element?(view, "#pet-#{@pet_spell} button")
    end
  end
end
