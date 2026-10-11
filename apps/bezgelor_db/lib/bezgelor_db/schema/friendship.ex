defmodule BezgelorDb.Schema.Friendship do
  @moduledoc """
  One entry in a character's friends list (NexusForever `friendship`): the
  character `character_id` has `friend_character_id` as a friend, rival or
  ignore. Not symmetric: accepting an invite adds the inviter's entry only;
  the invitee has to add the inviter back ("mutual" does both).

  `type` is the FriendshipType: 0 friend, 1 ignore, 3 rival, 4 friend and rival.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "friendships" do
    belongs_to :character, BezgelorDb.Schema.Character
    belongs_to :friend_character, BezgelorDb.Schema.Character
    field :note, :string
    field :type, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  def changeset(friendship, attrs) do
    friendship
    |> cast(attrs, [:character_id, :friend_character_id, :note, :type])
    |> validate_required([:character_id, :friend_character_id, :type])
    |> validate_inclusion(:type, [0, 1, 3, 4])
    |> validate_length(:note, max: 255)
    |> unique_constraint([:character_id, :friend_character_id])
  end
end
