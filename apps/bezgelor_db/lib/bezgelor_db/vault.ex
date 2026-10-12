defmodule BezgelorDb.Vault do
  @moduledoc """
  Cloak vault for secrets stored in the database (TOTP secrets).

  It lives in `bezgelor_db`, started by `BezgelorDb.Application`, so both the
  portal (enrolment, web login) and the auth server (game login, which checks
  the second factor itself) can decrypt the same secrets with the same key.

  AES-256-GCM, key from `CLOAK_KEY` (base64 of 32 bytes):

      config :bezgelor_db, BezgelorDb.Vault,
        ciphers: [
          default: {Cloak.Ciphers.AES.GCM, tag: "AES.GCM.V1", key: Base.decode64!(System.get_env("CLOAK_KEY"))}
        ]

  Generate a key with `:crypto.strong_rand_bytes(32) |> Base.encode64()`. The
  cipher tag is unchanged from the portal's former `BezgelorPortal.Vault`, so
  secrets encrypted before the move still decrypt.
  """
  use Cloak.Vault, otp_app: :bezgelor_db
end
