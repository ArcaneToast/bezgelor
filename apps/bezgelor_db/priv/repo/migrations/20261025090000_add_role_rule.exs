defmodule BezgelorDb.Repo.Migrations.AddRoleRule do
  @moduledoc """
  Roles are rules over permission tiers and domains (docs/design/roles-and-permissions.md). The rule
  is stored on the role; `BezgelorDb.Authorization.Sync` evaluates it into `role_permissions` at seed
  and boot time. A role without a rule (made before this) keeps its list until it is edited.
  """
  use Ecto.Migration

  def change do
    alter table(:roles) do
      add :rule, :map
    end
  end
end
