defmodule BezgelorDb.Schema.AccountSocial do
  @moduledoc """
  An account's social settings (the account columns of NexusForever's
  Friendship database): the account friend nickname and public note, presence
  (0 available, 1 away, 2 busy, 3 invisible), whether stranger invites are
  blocked or ignored, and the away and busy auto-response messages.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key {:account_id, :id, autogenerate: false}
  schema "account_social" do
    field :nickname, :string
    field :public_note, :string
    field :presence, :integer, default: 0
    field :block_friend_requests, :boolean, default: false
    field :ignore_strangers, :boolean, default: false
    field :away_message, :string
    field :busy_message, :string
    field :invite_privileges_suspended, :boolean, default: false

    timestamps(type: :utc_datetime)
  end

  def changeset(social, attrs) do
    social
    |> cast(attrs, [
      :account_id,
      :nickname,
      :public_note,
      :presence,
      :block_friend_requests,
      :ignore_strangers,
      :away_message,
      :busy_message,
      :invite_privileges_suspended
    ])
    |> validate_required([:account_id])
    |> validate_inclusion(:presence, 0..3)
    |> validate_length(:nickname, max: 64)
    |> validate_length(:public_note, max: 255)
    |> validate_length(:away_message, max: 255)
    |> validate_length(:busy_message, max: 255)
    |> unique_constraint(:nickname, name: :account_social_nickname_index)
  end
end
