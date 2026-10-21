# Seed the permissions (RBAC).
#
# Run with: mix run priv/repo/seeds/permissions.exs
# Or via: mix run priv/repo/seeds.exs, or BezgelorDb.Release.seed/0 (which call this)
#
# The permissions are declared in BezgelorDb.Authorization.Registry (key, domain, risk tier,
# description); this writes them to the database. To add a permission, declare it there.
# See docs/design/roles-and-permissions.md.

{inserted, updated} = BezgelorDb.Authorization.Sync.permissions()

IO.puts(
  "Permissions: #{inserted} inserted, #{updated} updated (#{length(BezgelorDb.Authorization.Registry.all())} declared)"
)
