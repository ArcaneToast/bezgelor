defmodule BezgelorDb.Repo.Migrations.CreateBugReports do
  use Ecto.Migration

  # Player bug reports (docs/design/bug-reports.md). The game stores each report here and never
  # calls the `br` issue tracker itself: a sync job (BezgelorWorld.BugReport.Sync) files a bead per
  # new report and mirrors the bead's status back into `status`. Account and character ids carry
  # no foreign key: the report (and the player's reply) outlives a deleted character.
  def change do
    create table(:bug_reports) do
      add :account_id, :integer, null: false
      add :character_id, :integer
      add :character_name, :string
      # "chat" (the !bug conversation) or "client_window" (the client's Report a Bug window)
      add :source, :string, null: false
      # quest, combat, item, npc, housing, crafting, pvp_instance, other (chat) or the area the
      # client's category maps to (BezgelorWorld.BugReport.Categories)
      add :area, :string, null: false
      # what went wrong, for a quest: didnt_count, didnt_appear, cant_hand_in, other
      add :issue, :string
      # the client's BugSubcategory id (client window only)
      add :subcategory_id, :integer
      add :quest_id, :integer
      add :target_creature_id, :integer
      add :ability_id, :integer
      add :description, :text, null: false, default: ""
      add :world_id, :integer
      add :zone_id, :integer
      # character, position, quest state, target, recent casts, client build, events and log lines
      add :context, :map, null: false, default: %{}
      # received (stored), filed (a bead exists), confirmed, fixed, wont_fix, duplicate, closed
      add :status, :string, null: false, default: "received"
      add :bead_id, :string
      # the bead's own status (open, in_progress, closed, ...)
      add :bead_status, :string
      # the plain-language note the player was sent with the last status change
      add :reply_note, :text
      add :notified_status, :string
      add :notified_at, :utc_datetime_usec
      add :synced_at, :utc_datetime_usec

      timestamps(type: :utc_datetime_usec)
    end

    create index(:bug_reports, [:account_id, :inserted_at])
    create index(:bug_reports, [:status])
    create index(:bug_reports, [:quest_id], where: "quest_id IS NOT NULL", name: :bug_reports_quest)
    create unique_index(:bug_reports, [:bead_id], where: "bead_id IS NOT NULL", name: :bug_reports_bead)
    create index(:bug_reports, [:inserted_at], where: "bead_id IS NULL", name: :bug_reports_unfiled)
  end
end
