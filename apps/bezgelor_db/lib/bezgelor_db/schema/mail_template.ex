defmodule BezgelorDb.Schema.MailTemplate do
  @moduledoc """
  A saved system-mail template for the admin portal (a common reward or
  apology): sender name, subject, text, credits and attachments
  (`[%{"item_id" => id, "quantity" => n}]`).
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "mail_templates" do
    field :name, :string
    field :sender_name, :string
    field :subject, :string, default: ""
    field :message, :string, default: ""
    field :credits, :integer, default: 0
    field :attachments, {:array, :map}, default: []
    belongs_to :created_by_account, BezgelorDb.Schema.Account
    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(template, attrs) do
    template
    |> cast(attrs, [
      :name,
      :sender_name,
      :subject,
      :message,
      :credits,
      :attachments,
      :created_by_account_id
    ])
    |> validate_required([:name])
    |> validate_length(:name, min: 1, max: 80)
    |> validate_number(:credits, greater_than_or_equal_to: 0)
    |> unique_constraint(:name)
  end
end
