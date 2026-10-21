# Seed the built-in roles (RBAC): Player, Moderator, Game Master, Senior GM, Admin, Super Admin.
#
# Run with: mix run priv/repo/seeds/roles.exs
# Or via: mix run priv/repo/seeds.exs, or BezgelorDb.Release.seed/0 (which call this)
#
# Note: run permissions.exs first.
#
# Roles are rules over the permissions' risk tiers and domains (BezgelorDb.Authorization.Rules);
# this creates the built-in roles, stores their rules and writes every rule role's effective
# permissions. Idempotent. See docs/design/roles-and-permissions.md.

for {name, count} <- BezgelorDb.Authorization.Sync.roles() do
  IO.puts("Role '#{name}': #{count} permissions")
end

IO.puts("Roles seeded successfully")
