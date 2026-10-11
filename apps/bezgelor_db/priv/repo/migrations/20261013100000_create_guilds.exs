defmodule BezgelorDb.Repo.Migrations.CreateGuilds do
  @moduledoc """
  Guilds, circles, communities, war parties and arena teams as NexusForever
  stores them (`guild`, `guild_guild_data`, `guild_rank`, `guild_member`,
  `guild_achievement` and `character.guildAffiliation`), plus what the port
  adds (see docs/research/2026-10-11-guilds.md and docs/design/designed-values.md):

    * `guilds`: NexusForever's columns. A disbanded guild keeps its row
      (`deleted_at`, `original_name`, `original_leader_id`; the name is freed).
      Names are unique per type, case-insensitively, among living guilds.
    * `guild_data`: motd, info and holomark (NexusForever keeps these for guilds
      only; here every guild has a row) and the columns NexusForever never
      persisted: influence and the bank's money, war coins, bank tab names,
      classification, recruitment settings and the PvP record.
    * `guild_ranks`: ten at most per guild; lower index = higher rank. Limits of
      -1 mean unlimited (the wire says all ones).
    * `guild_members`: rank and note, the community plot, and today's
      withdrawals (the day they count for resets them).
    * `guild_perks`: unlocked perks and when an activated one ends.
    * `guild_events`: the event log and the bank logs (money, repairs, one per
      tab), told apart by `type` the way the client does.
    * `guild_bank_items`: items in the bank tabs, snapshots like mail
      attachments (an item in the bank belongs to nobody).
    * `guild_achievements`: guild achievement progress (NexusForever's layout).
    * `characters.guild_affiliation`: the guild shown on the nameplate.

  Replaces the invented guild tables dropped by the F1 cleanup. Reversible.
  """
  use Ecto.Migration

  def change do
    create table(:guilds) do
      # GuildType: 1 guild, 2 circle, 3 war party, 4-6 arena teams, 7 community
      add :type, :smallint, null: false
      add :name, :string, size: 30
      # GuildFlag: 1 taxes, 2 recruiting, 4 mercenary, 8 forced rename, 0x10 private community
      add :flags, :integer, null: false, default: 0
      add :leader_id, :bigint
      add :deleted_at, :utc_datetime_usec
      add :original_name, :string, size: 30
      add :original_leader_id, :bigint

      timestamps(type: :utc_datetime_usec)
    end

    create unique_index(:guilds, [:type, "lower(name)"],
             where: "deleted_at IS NULL",
             name: :guilds_type_name_index
           )

    create index(:guilds, [:leader_id])

    create table(:guild_data, primary_key: false) do
      add :guild_id, references(:guilds, on_delete: :delete_all), primary_key: true
      add :motd, :string, size: 200, null: false, default: ""
      add :additional_info, :string, size: 400, null: false, default: ""
      add :background_part_id, :integer, null: false, default: 0
      add :foreground_part_id, :integer, null: false, default: 0
      add :scan_lines_part_id, :integer, null: false, default: 0
      add :influence, :integer, null: false, default: 0
      # Influence that earns double until it is used up; refilled each day
      add :bonus_influence, :integer, null: false, default: 0
      add :bonus_day, :date
      # The bank's credits (copper)
      add :money, :bigint, null: false, default: 0
      add :war_coins, :integer, null: false, default: 0
      add :bank_tab_names, {:array, :string}, null: false, default: []
      # GuildClassification 0-5
      add :classification, :smallint, null: false, default: 0
      add :recruit_description, :string, size: 200, null: false, default: ""
      add :recruit_min_level, :integer, null: false, default: 0
      # 12 demand levels: class x (assault, support), as the wire carries them
      add :recruit_demands, {:array, :integer}, null: false, default: []
      add :pvp_wins, :integer, null: false, default: 0
      add :pvp_losses, :integer, null: false, default: 0
      add :pvp_draws, :integer, null: false, default: 0
      add :pvp_rating, :integer, null: false, default: 0
    end

    create table(:guild_ranks, primary_key: false) do
      add :guild_id, references(:guilds, on_delete: :delete_all), primary_key: true
      add :index, :smallint, primary_key: true
      add :name, :string, size: 16, null: false, default: ""
      # GuildRankPermission mask (32 bits; bit n = GuildPermission row n)
      add :permissions, :bigint, null: false, default: 0
      # 6 bits per bank tab: withdraw limit - 1 (3), visible 8, deposit 16, authenticator 32
      add :bank_permissions, :bigint, null: false, default: 0
      add :money_withdrawal_limit, :bigint, null: false, default: 0
      add :repair_limit, :bigint, null: false, default: 0
    end

    create table(:guild_members, primary_key: false) do
      add :guild_id, references(:guilds, on_delete: :delete_all), primary_key: true
      add :character_id, :bigint, primary_key: true
      add :rank, :smallint, null: false, default: 9
      add :note, :string, size: 32, null: false, default: ""
      add :community_plot_reservation, :integer, null: false, default: -1
      add :recruitment_availability, :integer, null: false, default: 0
      # Today's withdrawals; they count for `withdraw_day` and restart on the next one
      add :withdraw_day, :date
      add :money_withdrawn, :bigint, null: false, default: 0
      add :repair_money, :bigint, null: false, default: 0
      add :tab_withdrawals, {:array, :integer}, null: false, default: []
      add :joined_at, :utc_datetime_usec, null: false, default: fragment("now()")
    end

    create index(:guild_members, [:character_id])

    create table(:guild_perks, primary_key: false) do
      add :guild_id, references(:guilds, on_delete: :delete_all), primary_key: true
      add :perk_id, :integer, primary_key: true
      add :unlocked_at, :utc_datetime_usec, null: false
      add :active_until, :utc_datetime_usec
    end

    create table(:guild_events) do
      add :guild_id, references(:guilds, on_delete: :delete_all), null: false
      # GuildEventType: 0-6 news; 1000/1001 money in/out; 2000 repairs;
      # 100000 + 1000 * tab + (0 deposit, 1 withdrawal) bank tab log
      add :type, :integer, null: false
      # Slot 0: the character (or the perk or achievement for news of those)
      add :character_id, :bigint, null: false, default: 0
      # Slot 1: item2 id, or the old rank
      add :item_id, :bigint, null: false, default: 0
      # Slot 2: amount (copper or stack size), or the new rank
      add :amount, :bigint, null: false, default: 0
      add :extra, :bigint, null: false, default: 0
      add :at, :utc_datetime_usec, null: false
    end

    create index(:guild_events, [:guild_id, :type, :id])

    create table(:guild_bank_items) do
      add :guild_id, references(:guilds, on_delete: :delete_all), null: false
      add :tab, :smallint, null: false
      add :slot, :integer, null: false
      add :item_id, :integer, null: false
      add :quantity, :integer, null: false, default: 1
      add :max_stack, :integer, null: false, default: 1
      add :durability, :integer, null: false, default: 100
      add :max_durability, :integer, null: false, default: 100
      add :bound, :boolean, null: false, default: false
      add :charges, :integer
      add :random_seed, :bigint
      add :enchant_id, :integer
      add :gem_ids, {:array, :integer}, null: false, default: []
    end

    create unique_index(:guild_bank_items, [:guild_id, :tab, :slot])

    create table(:guild_achievements, primary_key: false) do
      add :guild_id, references(:guilds, on_delete: :delete_all), primary_key: true
      add :achievement_id, :integer, primary_key: true
      add :data0, :integer, null: false, default: 0
      add :data1, :integer, null: false, default: 0
      add :completed_at, :utc_datetime_usec
    end

    alter table(:characters) do
      add :guild_affiliation, :bigint
    end
  end
end
