# Dependency advisories

`mix hex.audit` (run it after every `mix deps.get`) lists retired packages and
published advisories. This page records what was found, what was done and what
remains. Last audit: 2026-10-12.

## Fixed by upgrading

Upgrades were made with `mix deps.update`; only one constraint changed
(`hackney ~> 1.9` to `~> 4.0` in `apps/bezgelor_portal/mix.exs`). Fixed versions
come from the osv.dev records.

| Package | From | To | Advisories fixed |
|---|---|---|---|
| bandit | 1.8.0 | 1.12.5 | EEF-CVE-2026-39803, -39804, -39805, -39806, -39807, -42786, -42788, -74836, -75484 |
| cowboy | 2.14.2 | 2.20.0 | EEF-CVE-2026-8466 (multipart buffer), GHSA-w4f7-4cxr-rv3c (response splitting, cowboy part), EEF-CVE-2026-65624 (max_headers bypass) |
| plug | 1.19.1 | 1.20.3 | EEF-CVE-2026-54892, -8468, -56813, -56814 |
| plug_cowboy | 2.7.5 | 2.9.0 | EEF-CVE-2026-32688 (HTTP/2 :scheme atom exhaustion) |
| phoenix | 1.8.3 | 1.8.15 | EEF-CVE-2026-56811, -32689, -56812 |
| phoenix_live_view | 1.1.18 | 1.1.33 | EEF-CVE-2026-64941 (open redirect) |
| hpax | 1.0.3 | 1.1.0 | EEF-CVE-2026-58226 |
| cowlib | 2.16.0 | 2.21.0 | EEF-CVE-2026-43971, -43969, -43968, -7790, -43970, -59248 (EEF-CVE-2026-43966 remains, see below) |
| decimal | 2.3.0 | 3.2.0 | EEF-CVE-2026-32686, -97853 (pulled in by ecto 3.14) |
| ecto / ecto_sql | 3.13.5 | 3.14.2 | needed for decimal 3 |
| postgrex | 0.21.1 | 0.22.4 | EEF-CVE-2026-32687, -58225, -66838 |
| swoosh | 1.19.9 | 1.29.0 | EEF-CVE-2026-54893 |
| lazy_html | 0.1.8 | 0.1.13 | EEF-CVE-2026-92106 |
| hackney | 1.25.0 | 4.8.5 | EEF-CVE-2026-47069, -47071, -47075, -47076 (only used by swoosh API adapters; dev and test use the Local mailer) |

`gun` is not a dependency. No breaking changes were hit. The portal (296 tests),
api (15), auth (28) and protocol (912 tests, 10 properties) suites pass, and the
portal and api tests start their endpoints (Bandit and Plug.Cowboy).

## Not fixable by upgrading (no fixed release exists)

| Package | Advisory | Status |
|---|---|---|
| earmark 1.4.49 | EEF-CVE-2026-48591: stored XSS via unescaped HTML attribute values. The package is also deprecated (unmaintained; the suggested replacement is MDEx). | No fixed version. Mitigated, below. |
| cowlib 2.21.0 | EEF-CVE-2026-43966 / GHSA-w4f7-4cxr-rv3c: response splitting via non-VCHAR bytes in `cow_http_struct_hd:escape_string/2`. | 2.21.0 is the latest release and is still listed. It only affects code that builds structured-field headers from untrusted strings; Bezgelor does not. Re-check on each audit. |
| cloak 1.1.4 | EEF-CVE-2026-95105: the AES-CTR cipher has no ciphertext authentication (bit flipping). | No fixed version. Not exposed: the vault uses `Cloak.Ciphers.AES.GCM` (authenticated), never AES.CTR. Do not add a CTR cipher. |
| cloak_ecto 1.3.0 | EEF-CVE-2026-94206 | No fixed version. Same cipher issue; not exposed for the same reason. |

### Earmark mitigation

Earmark only renders `docs/community` Markdown, at compile time, in
`BezgelorPortalWeb.CommunityDocs.Markdown`. **The input is trusted repository
files only**: the allowlisted paths are fixed at compile time and no user input
reaches Earmark. Even so, the AST is sanitised before `Earmark.Transform`:

- tags are allowlisted; raw HTML elements (including `script`, `style`,
  `iframe`, `form`) are removed, keeping only their text;
- attributes are allowlisted per tag (`href`, `src`, `alt`, `title`, a numeric
  `start`, a simple `class` on `code`, `text-align` on table cells);
- `href` and `src` accept relative URLs and `http`, `https`, `mailto` only;
- every attribute value is HTML-escaped by us, so a value cannot close the
  attribute.

Tests: `apps/bezgelor_portal/test/bezgelor_portal_web/community_docs/markdown_test.exs`.
Moving to a maintained renderer (MDEx or similar) would remove the need.

## Retired packages

`mix hex.audit` lists one: `earmark 1.4.49` (deprecated, see above).

## Confirmed not applicable (checked 2026-10-12)

- **cloak EEF-CVE-2026-95105 (HIGH):** affects `Cloak.Ciphers.AES.CTR` (no MAC). Our vault (`BezgelorDb.Vault`, `config/config.exs`) uses only `Cloak.Ciphers.AES.GCM`, which authenticates its ciphertext.
- **cloak_ecto EEF-CVE-2026-94206 (MEDIUM):** affects the `Cloak.Ecto.PBKDF2` field type, which ignores its iteration count. We don't use it: `grep` finds no `Cloak.Ecto.PBKDF2` or `Cloak.Fields` in the code. Our TOTP backup-code hashes use our own PBKDF2-HMAC-SHA256 with the configured iteration count (`BezgelorCrypto.Totp`).

Re-check both if a field type or cipher changes.
