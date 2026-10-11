defmodule BezgelorDb.Schema.FriendshipInvite do
  @moduledoc """
  A friend invite from `inviter_character_id` to `invitee_character_id`
  (NexusForever `friendship_invite`). Valid until `expires_at`; `seen` is set
  by ClientFriendshipInviteMarkSeen (the UI uses it to flag new invites).
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "friendship_invites" do
    belongs_to :inviter_character, BezgelorDb.Schema.Character
    belongs_to :invitee_character, BezgelorDb.Schema.Character
    field :seen, :boolean, default: false
    field :note, :string
    field :expires_at, :utc_datetime

    timestamps(type: :utc_datetime)
  end

  def changeset(invite, attrs) do
    invite
    |> cast(attrs, [:inviter_character_id, :invitee_character_id, :seen, :note, :expires_at])
    |> validate_required([:inviter_character_id, :invitee_character_id, :expires_at])
    |> validate_length(:note, max: 255)
    |> unique_constraint([:inviter_character_id, :invitee_character_id], name: :friendship_invites_pair_index)
  end
end
