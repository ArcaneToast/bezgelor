defmodule BezgelorDb.Schema.TrackerIssue do
  @moduledoc """
  A bead of the `br` tracker that staff marked for players or testers, as the sync job
  (`BezgelorWorld.BugReport.Sync`) last read it; see `BezgelorDb.BugReports` and
  docs/design/bug-reports.md ("Known issues and the retest queue").

  * `known_issue`: the bead has the label `known-issue` (and is open): the quest tracker and
    `/c known` show its `summary` and `workaround` to players on its quests.
  * `retest`: the bead has the label `retest`: testers see it in their retest queue.

  Only text staff wrote for this purpose is kept (bead comments starting `Known issue:`,
  `Workaround:`, `GM workaround:` and `Retest:`), never the bead's title, description or other
  comments. The sync job replaces the rows on each run; nothing else writes them.
  """
  use Ecto.Schema
  import Ecto.Changeset

  # The longest text kept from a comment.
  @max_text 600

  schema "tracker_issues" do
    field :bead_id, :string
    field :known_issue, :boolean, default: false
    field :retest, :boolean, default: false
    field :bead_status, :string
    field :quest_ids, {:array, :integer}, default: []
    field :objective_ids, {:array, :integer}, default: []
    field :summary, :string
    field :workaround, :string
    field :gm_workaround, :string
    field :retest_note, :string
    field :closed_at, :utc_datetime_usec
    field :synced_at, :utc_datetime_usec

    timestamps(type: :utc_datetime_usec)
  end

  @type t :: %__MODULE__{}

  @fields ~w(bead_id known_issue retest bead_status quest_ids objective_ids summary workaround
             gm_workaround retest_note closed_at synced_at)a

  def max_text, do: @max_text

  def changeset(issue, attrs) do
    issue
    |> cast(attrs, @fields)
    |> validate_required([:bead_id, :bead_status, :synced_at])
    |> validate_length(:summary, max: @max_text)
    |> validate_length(:workaround, max: @max_text)
    |> validate_length(:gm_workaround, max: @max_text)
    |> validate_length(:retest_note, max: @max_text)
    |> unique_constraint(:bead_id)
  end
end
