defmodule BezgelorDb.Repo.Migrations.DropInventedSystemTables do
  @moduledoc """
  F1 cleanup (docs/plans/2026-10-10-master-plan.md): drop the tables of systems
  that were designed without the client and whose code is gone (mail, guilds,
  friends and ignores, housing, tradeskills and crafting, public events and
  world bosses, dungeon saves and lockouts, the group finder, Mythic+, PvP
  (battlegrounds, arenas, warplots, ratings, seasons), pets, titles,
  reputation, storefront purchases/promotions/daily deals, loot history, and
  the unused account currency and active mount tables).

  Nothing references them any more; every one was empty on the dev database
  when this was written. Future ports (mail, friends, guilds, housing...)
  create their own schemas from the real protocol.

  `down/0` recreates them exactly from
  `priv/repo/sql/20261011000000_invented_system_tables.sql` (a schema-only
  pg_dump taken from a database migrated from scratch before this migration).
  """
  use Ecto.Migration

  @tables ~w(
    account_currencies account_titles active_mounts active_pets
    arena_team_members arena_teams battleground_queue character_tradeskills
    daily_deals event_completions event_instances event_participations
    event_schedules friends group_finder_groups group_finder_queue
    guild_bank_items guild_members guild_ranks guilds housing_decor
    housing_fabkits housing_neighbors housing_plots ignores
    instance_completions instance_lockouts instance_saves loot_history
    mail_attachments mails mythic_keystones mythic_runs promo_codes
    promo_redemptions pvp_ratings pvp_seasons pvp_stats reputations
    schematic_discoveries store_categories store_items store_promotions
    store_purchases tradeskill_talents warplot_plugs warplots work_orders
    world_boss_spawns
  )

  def up do
    # One statement, so foreign keys between these tables don't impose an order.
    execute("DROP TABLE IF EXISTS #{Enum.join(@tables, ", ")}")
  end

  def down do
    :bezgelor_db
    |> Application.app_dir("priv/repo/sql/20261011000000_invented_system_tables.sql")
    |> File.read!()
    |> String.split("\n")
    |> Enum.reject(&String.starts_with?(&1, "--"))
    |> Enum.join("\n")
    |> String.split(";\n", trim: true)
    |> Enum.map(&String.trim/1)
    |> Enum.reject(&(&1 == ""))
    |> Enum.each(&execute/1)
  end
end
