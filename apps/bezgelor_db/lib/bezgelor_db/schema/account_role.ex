defmodule BezgelorDb.Schema.AccountRole do
  @moduledoc """
  Join schema linking accounts to roles with assignment tracking.

  Tracks who assigned the role and when for audit purposes.

  ## Fields

  - `account_id` - The account receiving the role
  - `role_id` - The role being assigned
  - `assigned_by` - Account ID of the admin who assigned (nullable)
  - `assigned_at` - When the role was assigned
  - `realm_id` - The server instance (realm) the role is held on; nil: every realm
    (docs/design/instances.md)
  """

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{
          account_id: integer() | nil,
          role_id: integer() | nil,
          assigned_by: integer() | nil,
          assigned_at: DateTime.t() | nil,
          realm_id: integer() | nil
        }

  @primary_key false
  schema "account_roles" do
    belongs_to :account, BezgelorDb.Schema.Account
    belongs_to :role, BezgelorDb.Schema.Role
    belongs_to :assigner, BezgelorDb.Schema.Account, foreign_key: :assigned_by

    field :assigned_at, :utc_datetime
    field :realm_id, :integer
  end

  @doc """
  Changeset for creating an account role assignment.
  """
  @spec changeset(t(), map()) :: Ecto.Changeset.t()
  def changeset(account_role, attrs) do
    account_role
    |> cast(attrs, [:account_id, :role_id, :assigned_by, :assigned_at, :realm_id])
    |> validate_required([:account_id, :role_id, :assigned_at])
    |> unique_constraint([:account_id, :role_id])
  end
end
