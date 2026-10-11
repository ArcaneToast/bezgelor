defmodule BezgelorDb.Schema.ChatMute do
  @moduledoc """
  A chat mute an administrator put on a character (designed). Active while not
  lifted and not past `expires_at` (nil: until lifted). `account_wide` also
  silences the account's other characters.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "chat_mutes" do
    belongs_to :character, BezgelorDb.Schema.Character
    field :account_id, :integer
    field :account_wide, :boolean, default: false
    field :reason, :string
    belongs_to :muted_by_account, BezgelorDb.Schema.Account
    field :expires_at, :utc_datetime
    field :lifted_at, :utc_datetime
    belongs_to :lifted_by_account, BezgelorDb.Schema.Account

    timestamps(type: :utc_datetime)
  end

  def changeset(mute, attrs) do
    mute
    |> cast(attrs, [
      :character_id,
      :account_id,
      :account_wide,
      :reason,
      :muted_by_account_id,
      :expires_at,
      :lifted_at,
      :lifted_by_account_id
    ])
    |> validate_required([:character_id])
    |> validate_length(:reason, max: 255)
  end

  @doc "Is the mute in force at `now`?"
  def active?(%__MODULE__{lifted_at: nil, expires_at: nil}, _now), do: true

  def active?(%__MODULE__{lifted_at: nil, expires_at: at}, now),
    do: DateTime.compare(at, now) == :gt

  def active?(%__MODULE__{}, _now), do: false
end
