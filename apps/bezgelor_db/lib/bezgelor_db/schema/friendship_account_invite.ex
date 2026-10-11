defmodule BezgelorDb.Schema.FriendshipAccountInvite do
  @moduledoc "An account friend invite (NexusForever `friendship_account_invite`)."

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "friendship_account_invites" do
    belongs_to :inviter_account, BezgelorDb.Schema.Account
    belongs_to :invitee_account, BezgelorDb.Schema.Account
    field :seen, :boolean, default: false
    field :note, :string
    field :expires_at, :utc_datetime

    timestamps(type: :utc_datetime)
  end

  def changeset(invite, attrs) do
    invite
    |> cast(attrs, [:inviter_account_id, :invitee_account_id, :seen, :note, :expires_at])
    |> validate_required([:inviter_account_id, :invitee_account_id, :expires_at])
    |> validate_length(:note, max: 255)
    |> unique_constraint([:inviter_account_id, :invitee_account_id], name: :friendship_account_invites_pair_index)
  end
end
