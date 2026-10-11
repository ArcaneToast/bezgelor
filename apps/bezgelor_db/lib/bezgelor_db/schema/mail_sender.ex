defmodule BezgelorDb.Schema.MailSender do
  @moduledoc """
  A name system mail comes from ("Quartermaster", "Game Master"). The client
  asks the server who a GM mail's sender identity is
  (`BezgelorWorld.Handler.PlayerInfoHandler`); the identity id is
  `BezgelorWorld.Mail.Rules.system_identity_base/0` plus this row's id.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "mail_senders" do
    field :name, :string
    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(sender, attrs) do
    sender
    |> cast(attrs, [:name])
    |> validate_required([:name])
    |> validate_length(:name, min: 1, max: 64)
    |> unique_constraint(:name)
  end
end
