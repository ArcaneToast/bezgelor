defmodule BezgelorDb.Schema.MailLog do
  @moduledoc """
  The append-only mail audit trail: one row per event (sent, returned, COD
  paid, credits taken, attachment taken, expired, admin sent or deleted), with
  the sender, recipient, text, credits, COD and attachments as they were.
  Written in the same transaction as the change, so the log and the mail
  never disagree. Rows outlive the mail and the characters (no foreign keys,
  except the acting admin account).
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "mail_log" do
    field :at, :utc_datetime_usec
    field :event, :string
    field :mail_id, :integer
    field :sender_type, :integer
    field :sender_id, :integer
    field :sender_name, :string
    field :recipient_id, :integer
    field :recipient_name, :string
    field :subject, :string
    field :message, :string
    field :credits, :integer, default: 0
    field :cod, :integer, default: 0
    field :attachments, {:array, :map}, default: []
    belongs_to :admin_account, BezgelorDb.Schema.Account
    field :details, :map, default: %{}
  end

  @doc false
  def changeset(log, attrs) do
    log
    |> cast(attrs, [
      :at,
      :event,
      :mail_id,
      :sender_type,
      :sender_id,
      :sender_name,
      :recipient_id,
      :recipient_name,
      :subject,
      :message,
      :credits,
      :cod,
      :attachments,
      :admin_account_id,
      :details
    ])
    |> validate_required([:at, :event])
  end
end
