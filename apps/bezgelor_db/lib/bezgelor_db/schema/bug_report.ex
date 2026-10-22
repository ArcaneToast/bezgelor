defmodule BezgelorDb.Schema.BugReport do
  @moduledoc """
  A bug report a player filed from the game (`/c bug`, the client's Report a Bug window or the Field
  Kit addon's bug wizard, `source` chat, client_window or field_kit); see
  `BezgelorDb.BugReports` and docs/design/bug-reports.md.

  `status` is the player-facing state: `received` (stored, not yet in the tracker), `filed` (a
  bead exists), then what staff decided: `confirmed`, `fixed`, `wont_fix`, `duplicate`, `closed`.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @sources ~w(chat client_window field_kit)
  @statuses ~w(received filed confirmed fixed wont_fix duplicate closed)
  # The longest description the client's own window accepts (ErrorDialog.lua: > 500 disables the button).
  @max_description 500

  schema "bug_reports" do
    field :account_id, :integer
    field :character_id, :integer
    field :character_name, :string
    field :source, :string
    field :area, :string
    field :issue, :string
    field :subcategory_id, :integer
    field :quest_id, :integer
    field :target_creature_id, :integer
    field :ability_id, :integer
    field :description, :string, default: ""
    field :world_id, :integer
    field :zone_id, :integer
    field :context, :map, default: %{}
    field :status, :string, default: "received"
    field :bead_id, :string
    field :bead_status, :string
    field :reply_note, :string
    field :notified_status, :string
    field :notified_at, :utc_datetime_usec
    field :synced_at, :utc_datetime_usec

    timestamps(type: :utc_datetime_usec)
  end

  @type t :: %__MODULE__{}

  @create ~w(account_id character_id character_name source area issue subcategory_id quest_id
             target_creature_id ability_id description world_id zone_id context)a
  @update ~w(status bead_id bead_status reply_note notified_status notified_at synced_at)a

  def sources, do: @sources
  def statuses, do: @statuses
  def max_description, do: @max_description

  @doc "A status in plain words, for players (the `/c bug status` line and the portal)."
  @spec status_text(String.t()) :: String.t()
  def status_text("received"), do: "received"
  def status_text("filed"), do: "with the developers"
  def status_text("confirmed"), do: "confirmed, we are on it"
  def status_text("fixed"), do: "fixed"
  def status_text("wont_fix"), do: "closed, we will not change this"
  def status_text("duplicate"), do: "joined with a similar report"
  def status_text("closed"), do: "closed"
  def status_text(other), do: other

  def changeset(report, attrs) do
    report
    |> cast(attrs, @create)
    |> validate_required([:account_id, :source, :area])
    |> validate_inclusion(:source, @sources)
    |> validate_length(:description, max: @max_description)
  end

  def update_changeset(report, attrs) do
    report
    |> cast(attrs, @update)
    |> validate_inclusion(:status, @statuses)
    |> unique_constraint(:bead_id, name: :bug_reports_bead)
  end
end
