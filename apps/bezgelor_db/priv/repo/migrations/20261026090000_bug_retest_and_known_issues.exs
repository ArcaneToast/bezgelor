defmodule BezgelorDb.Repo.Migrations.BugRetestAndKnownIssues do
  @moduledoc """
  The retest queue and the known issues (docs/design/bug-reports.md, docs/design/field-kit.md).

  * `bug_reports` learns when its bead was closed as fixed and by which commit (mirrored from the
    bead by the sync job), and what the player said when they checked the fix: `works` or
    `still_broken` with their words. Whether a report waits for the player's check is derived
    from these and the running server, never stored.
  * `tracker_issues` holds the beads staff marked for players (label `known-issue`) or for
    testers (label `retest`), written only by the sync job from the tracker. The game reads it;
    it never holds a bead's own title or description, only the text staff wrote for players.
  """
  use Ecto.Migration

  def change do
    alter table(:bug_reports) do
      # When the linked bead was closed as fixed (its closed_at), and the commit its close reason
      # names, if any.
      add :fixed_at, :utc_datetime_usec
      add :fix_commit, :string
      # The player's check of a fix: "works" or "still_broken", their words, when.
      add :player_verdict, :string
      add :player_note, :text
      add :verdict_at, :utc_datetime_usec
      # When the sync job took the verdict to the tracker (a comment, a reopen).
      add :verdict_synced_at, :utc_datetime_usec
    end

    create index(:bug_reports, [:account_id, :status])

    create table(:tracker_issues) do
      add :bead_id, :string, null: false
      # The bead's labels this row was made for: known-issue, retest.
      add :known_issue, :boolean, null: false, default: false
      add :retest, :boolean, null: false, default: false
      add :bead_status, :string, null: false
      # From the labels quest-<id> and objective-<QuestObjective id>.
      add :quest_ids, {:array, :integer}, null: false, default: []
      add :objective_ids, {:array, :integer}, null: false, default: []
      # Only text staff wrote for players or testers, from comments starting "Known issue:",
      # "Workaround:", "GM workaround:" and "Retest:".
      add :summary, :text
      add :workaround, :text
      add :gm_workaround, :text
      add :retest_note, :text
      add :closed_at, :utc_datetime_usec
      add :synced_at, :utc_datetime_usec, null: false

      timestamps(type: :utc_datetime_usec)
    end

    create unique_index(:tracker_issues, [:bead_id])
    create index(:tracker_issues, [:quest_ids], using: :gin)
  end
end
