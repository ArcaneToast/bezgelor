defmodule BezgelorDb.Repo.Migrations.NexusforeverAccountLayerAndAppearance do
  use Ecto.Migration

  # The account layer (F6), costumes (#31), dyes (#32) and vanity pet flair, as
  # NexusForever stores them (Auth database for the account tables, Character
  # database for the character ones).
  #
  # Account:
  #   * account_currencies          NexusForever `account_currency` (CurrencyId, Amount)
  #   * account_currency_transactions  ours: one row per balance change (who/why), the
  #                                 audit trail behind the portal's grant and revoke
  #   * account_entitlements        `account_entitlement` (EntitlementId, Amount)
  #   * account_generic_unlocks     `account_generic_unlock` (GenericUnlockEntry id; all
  #                                 of the client's entries are dyes)
  #   * account_costume_unlocks     `account_costume_unlock` (Item2 id)
  #   * account_items               ours: ServerAccountItems rows (UserInventoryId,
  #                                 AccountItem id); NexusForever has the messages only
  #   * account_pending_items       ours: ServerPendingAccountItemsAdd rows (gifts,
  #                                 purchases waiting to be claimed)
  #
  # Character:
  #   * character_costumes / character_costume_items   `character_costume`,
  #                                 `character_costume_item` (the active costume is
  #                                 `characters.active_costume_index`, which exists)
  #   * character_entitlements      `character_entitlement`
  #   * character_pet_flairs        `character_pet_flair` (PetFlair id)
  #   * character_pet_customisations  `character_pet_customisation` (type, object id,
  #                                 name, four 16-bit flair ids packed in FlairIdMask)
  #
  # `account_collections` (invented account-wide mount/pet unlocks, nothing used
  # them; mounts and vanity pets are character spells in the client) is dropped.
  def up do
    create table(:account_currencies) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      # AccountCurrencyType.tbl id (1-18; the client packs it into 5 bits)
      add :currency_id, :smallint, null: false
      add :amount, :bigint, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:account_currencies, [:account_id, :currency_id])
    create constraint(:account_currencies, :amount_not_negative, check: "amount >= 0")

    create table(:account_currency_transactions) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      add :currency_id, :smallint, null: false
      add :delta, :bigint, null: false
      add :balance, :bigint, null: false
      # "gm", "admin_portal", "account_item", "spend", ...
      add :reason, :string, null: false
      add :actor, :string
      add :details, :map, null: false, default: %{}

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create index(:account_currency_transactions, [:account_id, :inserted_at])

    create table(:account_entitlements) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      # Entitlement.tbl id
      add :entitlement_id, :integer, null: false
      add :amount, :integer, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:account_entitlements, [:account_id, :entitlement_id])

    create table(:account_generic_unlocks) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      # GenericUnlockEntry.tbl id
      add :entry_id, :integer, null: false

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create unique_index(:account_generic_unlocks, [:account_id, :entry_id])

    create table(:account_costume_unlocks) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      # Item2.tbl id
      add :item_id, :integer, null: false

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create unique_index(:account_costume_unlocks, [:account_id, :item_id])

    create table(:account_items) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      # AccountItem.tbl id
      add :account_item_id, :integer, null: false
      # Set when the item was bound to one character (nil: any character may take it)
      add :character_id, references(:characters, on_delete: :nilify_all)

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create index(:account_items, [:account_id])

    create table(:account_pending_items) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      add :account_item_id, :integer, null: false
      # PendingAccountItem.TransactionId (the client names a pending item by it)
      add :transaction_id, :string, null: false
      # PendingItemGroupId: items granted together are claimed together
      add :group_id, :bigint, null: false, default: 0
      # Gifts can't be gifted on (the client's value 6); purchases can
      add :giftable, :boolean, null: false, default: false

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create index(:account_pending_items, [:account_id])
    create unique_index(:account_pending_items, [:account_id, :transaction_id])

    create table(:character_costumes) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      # 0-11 (the client's array has 12 entries; CostumeSlots decides how many are usable)
      add :index, :smallint, null: false
      # Bit n set: costume slot n is shown (uint32, so bigint)
      add :visibility_mask, :bigint, null: false, default: 4_294_967_295

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_costumes, [:character_id, :index])

    create table(:character_costume_items) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :costume_index, :smallint, null: false
      # CostumeItemSlot: 0 Chest, 1 Legs, 2 Head, 3 Shoulder, 4 Feet, 5 Hands, 6 Weapon
      add :slot, :smallint, null: false
      # Item2 id; 0 for an empty slot
      add :item2_id, :integer, null: false, default: 0
      # Packed dye ramps (three 10-bit RampIndex values and a set flag), as sent in ServerCostume
      add :dye_data, :bigint, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_costume_items, [:character_id, :costume_index, :slot])

    create table(:character_entitlements) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :entitlement_id, :integer, null: false
      add :amount, :integer, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_entitlements, [:character_id, :entitlement_id])

    create table(:character_pet_flairs) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      # PetFlair.tbl id
      add :pet_flair_id, :integer, null: false

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create unique_index(:character_pet_flairs, [:character_id, :pet_flair_id])

    create table(:character_pet_customisations) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      # PetType: 0 ScanBot, 1 GroundMount, 2 HoverBoard
      add :type, :smallint, null: false
      add :object_id, :bigint, null: false
      add :name, :string, null: false, default: ""
      # Four PetFlair ids, 16 bits each, slot 0 lowest
      add :flair_id_mask, :bigint, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:character_pet_customisations, [:character_id, :type, :object_id])

    drop table(:account_collections)
  end

  def down do
    create table(:account_collections) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      add :collectible_type, :string, null: false
      add :collectible_id, :integer, null: false
      add :unlock_source, :string

      timestamps(type: :utc_datetime)
    end

    create unique_index(:account_collections, [:account_id, :collectible_type, :collectible_id])
    create index(:account_collections, [:account_id, :collectible_type])

    drop table(:character_pet_customisations)
    drop table(:character_pet_flairs)
    drop table(:character_entitlements)
    drop table(:character_costume_items)
    drop table(:character_costumes)
    drop table(:account_pending_items)
    drop table(:account_items)
    drop table(:account_costume_unlocks)
    drop table(:account_generic_unlocks)
    drop table(:account_entitlements)
    drop table(:account_currency_transactions)
    drop table(:account_currencies)
  end
end
