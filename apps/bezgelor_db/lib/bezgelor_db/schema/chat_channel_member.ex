defmodule BezgelorDb.Schema.ChatChannelMember do
  @moduledoc """
  A character's membership of a chat channel (NexusForever
  `chat_channel_member`). `flags`: 1 owner, 2 moderator, 4 muted. `position` is
  the channel number the player asked for.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "chat_channel_members" do
    belongs_to :chat_channel, BezgelorDb.Schema.ChatChannel
    belongs_to :character, BezgelorDb.Schema.Character
    field :flags, :integer, default: 0
    field :position, :integer, default: 0

    timestamps(type: :utc_datetime)
  end

  def changeset(member, attrs) do
    member
    |> cast(attrs, [:chat_channel_id, :character_id, :flags, :position])
    |> validate_required([:chat_channel_id, :character_id])
    |> unique_constraint([:chat_channel_id, :character_id], name: :chat_channel_members_pair_index)
  end
end
