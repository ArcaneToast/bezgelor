# Bezgelor Portal - Production Deployment Checklist

## Environment Variables

### Required

```bash
# Database (inherited from bezgelor_db)
POSTGRES_DB=bezgelor
POSTGRES_USER=bezgelor
POSTGRES_PASSWORD=<secure-password>
POSTGRES_HOST=localhost
POSTGRES_PORT=5433

# Phoenix
SECRET_KEY_BASE=<generate with: mix phx.gen.secret>
PHX_HOST=portal.yourdomain.com
PORT=4001

# Encryption (TOTP secrets)
CLOAK_KEY=<generate with: :crypto.strong_rand_bytes(32) |> Base.encode64()>
```

### Discord invite link

```bash
# The community's Discord invite. Invites expire, so set it just before release and whenever it
# changes. Unset or empty: the website hides every Discord link and points to GitHub issues and
# the in-game !bug command for support.
DISCORD_INVITE_URL=https://discord.gg/<invite code>
```

### Optional - Discord OAuth (#24)

```bash
DISCORD_CLIENT_ID=<from Discord Developer Portal>
DISCORD_CLIENT_SECRET=<from Discord Developer Portal>
```

### Optional - Email (#25)

```bash
# SMTP (generic)
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USER=apikey
SMTP_PASSWORD=<api-key>

# Or use SendGrid/Mailgun/Postmark specific config
```

### Optional - OpenTelemetry (#25)

```bash
OTEL_EXPORTER_OTLP_ENDPOINT=http://jaeger:4317
OTEL_SERVICE_NAME=bezgelor_portal
```

---

## Pre-Deployment Checklist

### Database
- [ ] Run migrations: `mix ecto.migrate`
- [ ] Seed permissions and roles: `mix run priv/repo/seeds.exs`
- [ ] Create initial super admin account manually

### Security
- [ ] Generate a new production `SECRET_KEY_BASE` for every new deployment. Never reuse a value from an
      earlier server, and never the dev or test value in `config/` (those are public).
- [ ] Generate a new production `CLOAK_KEY` the same way.
- [ ] When restoring a database from an earlier server, rotate its Cloak key rather than reusing it: add the
      new key as the default cipher, keep the old one as a second cipher only to read, re-encrypt the
      2-Step Verification secrets (`Cloak.Ecto` migrator), then remove the old key. A new
      `SECRET_KEY_BASE` signs everyone out, which is intended.
- [ ] Ensure HTTPS is configured (reverse proxy or direct)
- [ ] Review CORS settings if API is cross-origin

### Phoenix
- [ ] Set `PHX_HOST` to production domain
- [ ] Disable `dev_routes` (automatic in prod)
- [ ] Build assets: `mix assets.deploy`
- [ ] Compile release: `MIX_ENV=prod mix release`

---

## Development URLs

When running locally (`mix phx.server`):

| URL | Purpose |
|-----|---------|
| http://localhost:4001 | Portal home |
| http://localhost:4001/dashboard | User dashboard |
| http://localhost:4001/admin | Admin panel |
| http://localhost:4001/dev/mailbox | Email preview (dev only) |
| http://localhost:4001/dev/tracing | Orion tracing UI (dev only) |

---

## Related Issues

- #24 - Discord OAuth integration
- #25 - Phase 6 production integrations (OpenTelemetry, Email)
