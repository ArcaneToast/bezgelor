defmodule BezgelorDb.Schema.FriendshipAccount do
  @moduledoc """
  An account friendship (NexusForever `friendship_account`). Mutual: one row,
  and its id is the "account friend id" both sides see. Each side keeps its
  own private note on the other.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "friendship_accounts" do
    belongs_to :inviter_account, BezgelorDb.Schema.Account
    belongs_to :invitee_account, BezgelorDb.Schema.Account
    field :inviter_note, :string
    field :invitee_note, :string

    timestamps(type: :utc_datetime)
  end

  def changeset(friendship, attrs) do
    friendship
    |> cast(attrs, [:inviter_account_id, :invitee_account_id, :inviter_note, :invitee_note])
    |> validate_required([:inviter_account_id, :invitee_account_id])
    |> validate_length(:inviter_note, max: 255)
    |> validate_length(:invitee_note, max: 255)
    |> unique_constraint([:inviter_account_id, :invitee_account_id], name: :friendship_accounts_pair_index)
  end
end
