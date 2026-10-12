defmodule BezgelorDb.Repo.Migrations.CreateStorefrontAndRewardTracks do
  use Ecto.Migration

  # The storefront (F6 follow-up, Wave D), the reward tracks and the daily login reward.
  #
  # The catalog itself is derived from the client tables at boot (BezgelorWorld.Storefront.Catalog);
  # the database holds what staff changed (`store_offer_settings`) and what players bought
  # (`store_purchases`). The earlier invented `store_items` / `store_purchases` tables were dropped
  # by 20261011000000_drop_invented_system_tables.
  def change do
    create table(:store_offer_settings, primary_key: false) do
      # The offer id (= the AccountItem id for single-item offers).
      add :offer_id, :integer, primary_key: true
      # nil = the catalog's default
      add :active, :boolean
      add :premium_price, :integer
      add :alternative_price, :integer
      # StoreDisplayFlag bits (1 new, 2 recommended, 4 popular, 8 limited time); nil = default
      add :display_flags, :integer
      add :note, :string
      add :updated_by, :string

      timestamps(type: :utc_datetime)
    end

    create table(:store_purchases) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      # the character that was playing (nil: an admin or system purchase)
      add :character_id, :integer
      add :offer_id, :integer, null: false
      add :offer_name, :string, null: false
      add :category_id, :integer
      add :quantity, :integer, null: false, default: 1
      add :currency_id, :smallint, null: false
      # what was charged, and the list price in that currency (they differ in :free mode)
      add :price, :bigint, null: false
      add :list_price, :bigint, null: false
      # "paid" or "free": the storefront_mode at the time
      add :mode, :string, null: false
      add :status, :string, null: false, default: "completed"
      add :account_item_ids, {:array, :integer}, null: false, default: []
      # a gift: the recipient's account and the character name the buyer typed
      add :gift_to_account_id, references(:accounts, on_delete: :nilify_all)
      add :gift_to_character, :string
      # the character an item was bound to ("for an alt")
      add :bound_character_id, :integer
      add :loyalty_points, :integer, null: false, default: 0

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create index(:store_purchases, [:account_id, :inserted_at])
    create index(:store_purchases, [:offer_id])
    create index(:store_purchases, [:inserted_at])

    create table(:reward_track_states) do
      add :account_id, references(:accounts, on_delete: :delete_all), null: false
      # nil for the account-wide Loyalty tracks
      add :character_id, references(:characters, on_delete: :delete_all)
      add :track_id, :integer, null: false
      add :points, :bigint, null: false, default: 0
      # bit i set: reward point i (the i-th cost) is claimed
      add :claimed, :integer, null: false, default: 0
      add :active, :boolean, null: false, default: false

      timestamps(type: :utc_datetime)
    end

    create unique_index(:reward_track_states, [:account_id, :track_id], where: "character_id IS NULL", name: :reward_track_states_account_index)
    create unique_index(:reward_track_states, [:character_id, :track_id], where: "character_id IS NOT NULL", name: :reward_track_states_character_index)

    create table(:account_daily_logins, primary_key: false) do
      add :account_id, references(:accounts, on_delete: :delete_all), primary_key: true
      add :total_days, :integer, null: false, default: 0
      add :streak_days, :integer, null: false, default: 0
      add :last_login_on, :date
      # days 1..claimed_through have been claimed
      add :claimed_through, :integer, null: false, default: 0
      timestamps(type: :utc_datetime)
    end
  end
end
