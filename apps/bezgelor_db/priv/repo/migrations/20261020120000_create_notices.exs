defmodule BezgelorDb.Repo.Migrations.CreateNotices do
  use Ecto.Migration

  # Login notices (docs/design/login-notices.md): short server messages staff edit in the portal
  # and the game shows at login, as the realm messages at character select (ServerRealmMessages)
  # and as realm broadcasts in game (ServerRealmBroadcast: a chat line, or a window once per
  # account). The client's "Live Events" box in the Welcome window cannot carry them: it only
  # shows LiveEvent table rows with fixed text (docs/research/2026-10-13-welcome-window.md).
  def up do
    create table(:notices) do
      add :title, :string, null: false
      add :body, :text, null: false, default: ""
      add :link, :string
      # release_notes, reminder, community, other (for staff; the game treats them alike)
      add :kind, :string, null: false, default: "other"
      # draft (never shown) or published (shown between starts_at and ends_at)
      add :status, :string, null: false, default: "draft"
      # chat (a chat line at every login) or window (a window once per account per version,
      # a chat line afterwards)
      add :delivery, :string, null: false, default: "chat"
      add :show_at_character_select, :boolean, null: false, default: true
      add :position, :integer, null: false, default: 0
      add :starts_at, :utc_datetime_usec
      add :ends_at, :utc_datetime_usec
      # bumped when the text changes, so a window notice is shown again after an edit
      add :version, :integer, null: false, default: 1
      add :updated_by_account_id, :integer

      timestamps(type: :utc_datetime_usec)
    end

    create index(:notices, [:status, :position])

    # Which version of a window notice an account has seen.
    create table(:notice_views) do
      add :notice_id, references(:notices, on_delete: :delete_all), null: false
      add :account_id, :integer, null: false
      add :version, :integer, null: false
      add :seen_at, :utc_datetime_usec, null: false
    end

    create unique_index(:notice_views, [:notice_id, :account_id])

    flush()

    now = DateTime.utc_now()

    # The three starting notices. The release notes stay a draft until their text is written.
    repo().insert_all("notices", [
      %{
        title: "Release notes (draft)",
        body: "DRAFT: the release notes for this version go here. Replace this text, then publish.",
        kind: "release_notes",
        status: "draft",
        delivery: "window",
        show_at_character_select: true,
        position: 0,
        version: 1,
        inserted_at: now,
        updated_at: now
      },
      %{
        title: "Found a bug? Type !bug in chat",
        body:
          "Type !bug in chat and answer a few short questions. We see where you are, your quest and " <>
            "your target, and we write back when it is fixed.",
        kind: "reminder",
        status: "published",
        delivery: "chat",
        show_at_character_select: true,
        position: 10,
        version: 1,
        inserted_at: now,
        updated_at: now
      },
      %{
        title: "Be excellent to each other",
        body: "Bezgelor is a small community of volunteers and players. Be kind, be patient, and help each other out.",
        kind: "community",
        status: "published",
        delivery: "chat",
        show_at_character_select: true,
        position: 20,
        version: 1,
        inserted_at: now,
        updated_at: now
      }
    ])
  end

  def down do
    drop table(:notice_views)
    drop table(:notices)
  end
end
