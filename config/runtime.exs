import Config

# config/runtime.exs is executed for all environments, including
# during releases. It is executed after compilation and before the
# system starts, so it is typically used to load production configuration
# and secrets from environment variables or elsewhere. Do not define
# any compile-time configuration in here, as it won't be applied.
# The block below contains prod specific runtime configuration.

# ## Using releases
#
# If you use `mix release`, you need to explicitly enable the server
# by passing the PHX_SERVER=true when you start it:
#
#     PHX_SERVER=true bin/bezgelor_portal start
#
# Alternatively, you can use `mix phx.gen.release` to generate a `bin/server`
# script that automatically sets the env var above.
if System.get_env("PHX_SERVER") do
  config :bezgelor_portal, BezgelorPortalWeb.Endpoint, server: true
end

config :bezgelor_portal, BezgelorPortalWeb.Endpoint,
  http: [port: String.to_integer(System.get_env("PORT", "4000"))]

# DISCORD_INVITE_URL: the community's Discord invite (for example https://discord.gg/xxxx). Invites
# expire, so it is set just before release and when it changes. Unset or empty: the website shows no
# Discord links and points to GitHub issues and the in-game /c bug command instead.
# See BezgelorPortalWeb.Community.
case System.get_env("DISCORD_INVITE_URL") do
  url when url in [nil, ""] -> :ok
  url -> config :bezgelor_portal, :discord_invite_url, url
end

# LOG_FORMAT=json: one JSON object per log line with every metadata key
# (BezgelorCore.LogFormatter.JSON), for log shipping. Unset: the readable console
# format. LOG_LEVEL (debug, info, warning, error) sets the primary level in
# production (config/prod.exs defaults to info).
if System.get_env("LOG_FORMAT") == "json" do
  config :logger, :default_formatter,
    format: {BezgelorCore.LogFormatter.JSON, :format},
    metadata: :all
end

# The in-game store's economy mode: STOREFRONT_MODE=free shows every price as 0 and grants
# purchases; unset or "paid" (the default) charges, with the premium currencies by GM grant
# (docs/research/2026-10-12-storefront.md).
case System.get_env("STOREFRONT_MODE") do
  "free" -> config :bezgelor_world, storefront_mode: :free
  "paid" -> config :bezgelor_world, storefront_mode: :paid
  _ -> :ok
end

# The event stream's IP hash salt (docs/research/2026-10-11-event-stream.md). Unset: a
# random salt generated once and kept in the event_settings table.
if salt = System.get_env("EVENTS_IP_SALT") do
  config :bezgelor_events, ip_salt: salt
end

if config_env() == :prod and System.get_env("LOG_LEVEL") in ~w(debug info notice warning error) do
  config :logger, level: String.to_existing_atom(System.get_env("LOG_LEVEL"))
end

if config_env() == :prod do
  # The secret key base is used to sign/encrypt cookies and other secrets.
  # A default value is used in config/dev.exs and config/test.exs but you
  # want to use a different value for prod and you most likely don't want
  # to check this value into version control, so we use an environment
  # variable instead.
  secret_key_base =
    System.get_env("SECRET_KEY_BASE") ||
      raise """
      environment variable SECRET_KEY_BASE is missing.
      You can generate one by calling: mix phx.gen.secret
      """

  host = System.get_env("PHX_HOST") || "example.com"

  config :bezgelor_portal, :dns_cluster_query, System.get_env("DNS_CLUSTER_QUERY")

  config :bezgelor_portal, BezgelorPortalWeb.Endpoint,
    url: [host: host, port: 443, scheme: "https"],
    http: [
      # Enable IPv6 and bind on all interfaces.
      # Set it to  {0, 0, 0, 0, 0, 0, 0, 1} for local network only access.
      # See the documentation on https://hexdocs.pm/bandit/Bandit.html#t:options/0
      # for details about using IPv6 vs IPv4 and loopback vs public addresses.
      ip: {0, 0, 0, 0, 0, 0, 0, 0}
    ],
    secret_key_base: secret_key_base

  # ## SSL Support
  #
  # To get SSL working, you will need to add the `https` key
  # to your endpoint configuration:
  #
  #     config :bezgelor_portal, BezgelorPortalWeb.Endpoint,
  #       https: [
  #         ...,
  #         port: 443,
  #         cipher_suite: :strong,
  #         keyfile: System.get_env("SOME_APP_SSL_KEY_PATH"),
  #         certfile: System.get_env("SOME_APP_SSL_CERT_PATH")
  #       ]
  #
  # The `cipher_suite` is set to `:strong` to support only the
  # latest and more secure SSL ciphers. This means old browsers
  # and clients may not be supported. You can set it to
  # `:compatible` for wider support.
  #
  # `:keyfile` and `:certfile` expect an absolute path to the key
  # and cert in disk or a relative path inside priv, for example
  # "priv/ssl/server.key". For all supported SSL configuration
  # options, see https://hexdocs.pm/plug/Plug.SSL.html#configure/1
  #
  # We also recommend setting `force_ssl` in your config/prod.exs,
  # ensuring no data is ever sent via http, always redirecting to https:
  #
  #     config :bezgelor_portal, BezgelorPortalWeb.Endpoint,
  #       force_ssl: [hsts: true]
  #
  # Check `Plug.SSL` for all available options in `force_ssl`.
end

if config_env() == :prod do
  database_url =
    System.get_env("DATABASE_URL") ||
      raise "DATABASE_URL environment variable is missing"

  config :bezgelor_db, BezgelorDb.Repo,
    url: database_url,
    pool_size: String.to_integer(System.get_env("POOL_SIZE") || "10")
  # TOTP secrets (portal and game 2-Step Verification) are encrypted with
  # CLOAK_KEY: refuse to start with the public dev key or a malformed key.
  cloak_key =
    with b64 when is_binary(b64) <- System.get_env("CLOAK_KEY"),
         {:ok, key} when byte_size(key) == 32 <- Base.decode64(b64) do
      key
    else
      _ ->
        raise """
        environment variable CLOAK_KEY is missing or not base64 of 32 bytes.
        Generate one with: :crypto.strong_rand_bytes(32) |> Base.encode64()
        """
    end

  config :bezgelor_db, BezgelorDb.Vault,
    ciphers: [default: {Cloak.Ciphers.AES.GCM, tag: "AES.GCM.V1", key: cloak_key}]
end
