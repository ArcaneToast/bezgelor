defmodule BezgelorDb.Schema.ChatChannel do
  @moduledoc """
  A server-side chat channel (NexusForever `chat_channel`): player-made custom
  channels (type 18) and the realm channels Trade (11) and Nexus (33).
  `reference_type` is 0 realm, 1 group, 2 guild (guild channels come with
  guilds); `password` is nil when the channel is open.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "chat_channels" do
    field :type, :integer
    field :name, :string
    field :password, :string
    field :reference_type, :integer
    field :reference_value, :integer
    belongs_to :owner_character, BezgelorDb.Schema.Character
    has_many :members, BezgelorDb.Schema.ChatChannelMember

    timestamps(type: :utc_datetime)
  end

  def changeset(channel, attrs) do
    channel
    |> cast(attrs, [:type, :name, :password, :reference_type, :reference_value, :owner_character_id])
    |> validate_required([:type, :name])
    |> validate_length(:name, min: 1, max: 64)
    |> validate_length(:password, max: 64)
    |> unique_constraint([:type, :name], name: :chat_channels_type_name_index)
  end
end
