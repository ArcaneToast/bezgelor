defmodule BezgelorCrypto.Totp do
  @moduledoc """
  Pure second-factor primitives: RFC 6238 TOTP codes (SHA-1, 6 digits, 30 s,
  the authenticator-app default and what retail WildStar's 2-Step Verification
  used with Google Authenticator) and single-use backup codes.

  Nothing here touches the database or the clock unless the caller passes the
  time, so it is unit-testable. The persistent side (replay protection,
  lockout, trusted IPs) is `BezgelorDb.TwoFactor`.

  ## Replay protection

  `match_step/4` returns the time step (`div(unix_time, 30)`) a code belongs to,
  not a boolean. The caller stores the last accepted step per account and
  accepts a code only for a *later* step (RFC 6238 section 5.2: a verifier must
  not accept the second attempt of the same OTP). Checking the step rather than
  the code string also refuses an older code from the drift window once a newer
  one was used.
  """

  @period 30
  # Accept the previous and next 30 s step as clock drift (RFC 6238 section 5.2
  # recommends at most one step back).
  @drift_steps 1
  @backup_code_count 10
  # 10 characters of base32 = 50 bits each.
  @backup_code_length 10
  @backup_alphabet ~c"ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
  @pbkdf2_iterations 20_000

  @doc "The TOTP period in seconds."
  @spec period() :: pos_integer()
  def period, do: @period

  @doc "The time step a unix time falls in."
  @spec step(integer()) :: integer()
  def step(unix_time), do: div(unix_time, @period)

  @doc "A new random 160-bit TOTP secret (raw bytes)."
  @spec new_secret() :: binary()
  def new_secret, do: NimbleTOTP.secret()

  @doc "The code for `secret` at `unix_time`."
  @spec code(binary(), integer()) :: String.t()
  def code(secret, unix_time), do: NimbleTOTP.verification_code(secret, time: unix_time)

  @doc """
  The `otpauth://` URI for authenticator apps.
  """
  @spec otpauth_uri(String.t(), binary(), String.t()) :: String.t()
  def otpauth_uri(label, secret, issuer), do: NimbleTOTP.otpauth_uri(label, secret, issuer: issuer)

  @doc """
  Normalise user input to a 6-digit code: spaces and dashes removed. Returns
  nil when it isn't six digits.
  """
  @spec normalize_code(term()) :: String.t() | nil
  def normalize_code(code) when is_binary(code) do
    case String.replace(code, ~r/[\s\-]/, "") do
      <<_::binary-size(6)>> = digits -> if digits =~ ~r/^\d{6}$/, do: digits, else: nil
      _ -> nil
    end
  end

  def normalize_code(_), do: nil

  @doc """
  The time step `code` is valid for at `now` (within one step of drift), or nil.

  `last_step` (the last accepted step for this secret, or nil) excludes that
  step and every earlier one: replay protection. Of several matching steps the
  latest is returned.
  """
  @spec match_step(binary(), term(), integer(), integer() | nil) :: integer() | nil
  def match_step(secret, code, now, last_step \\ nil) when is_binary(secret) and is_integer(now) do
    case normalize_code(code) do
      nil ->
        nil

      digits ->
        current = step(now)

        (current + @drift_steps)..(current - @drift_steps)//-1
        |> Enum.find(fn s ->
          (is_nil(last_step) or s > last_step) and
            Plug.Crypto.secure_compare(NimbleTOTP.verification_code(secret, time: s * @period), digits)
        end)
    end
  end

  # ---- Backup codes --------------------------------------------------------

  @doc """
  New backup codes: `{plaintext, hashed}`. Show the plaintext once (formatted
  `XXXXX-XXXXX`); store the hashes. Each hash is
  `pbkdf2$<iterations>$<salt b64>$<hash b64>` (PBKDF2-HMAC-SHA256, per-code
  salt), so a database leak doesn't hand out the codes.
  """
  @spec generate_backup_codes() :: {[String.t()], [String.t()]}
  def generate_backup_codes do
    codes = for _ <- 1..@backup_code_count, do: random_backup_code()
    {Enum.map(codes, &format_backup_code/1), Enum.map(codes, &hash_backup_code/1)}
  end

  @doc "How many backup codes `generate_backup_codes/0` makes."
  @spec backup_code_count() :: pos_integer()
  def backup_code_count, do: @backup_code_count

  @doc """
  Check `input` against stored backup-code hashes. Returns
  `{:ok, remaining_hashes}` (the used one removed) or `:error`.

  Also accepts the hashes the portal stored before this module
  (`Base64(SHA-256("XXXX-XXXX"))`).
  """
  @spec verify_backup_code(term(), [String.t()] | nil) :: {:ok, [String.t()]} | :error
  def verify_backup_code(input, hashes) when is_binary(input) and is_list(hashes) do
    normalized = normalize_backup_code(input)

    case Enum.find(hashes, &backup_hash_matches?(&1, normalized)) do
      nil -> :error
      hit -> {:ok, List.delete(hashes, hit)}
    end
  end

  def verify_backup_code(_, _), do: :error

  @doc "Upper-case, without spaces or dashes."
  @spec normalize_backup_code(String.t()) :: String.t()
  def normalize_backup_code(code), do: code |> String.replace(~r/[\s\-]/, "") |> String.upcase()

  defp random_backup_code do
    n = length(@backup_alphabet)

    :crypto.strong_rand_bytes(@backup_code_length)
    |> :binary.bin_to_list()
    # 256 is a multiple of the 32-letter alphabet: no modulo bias.
    |> Enum.map(&Enum.at(@backup_alphabet, rem(&1, n)))
    |> List.to_string()
  end

  defp format_backup_code(code) do
    {a, b} = String.split_at(code, div(@backup_code_length, 2))
    a <> "-" <> b
  end

  defp hash_backup_code(code) do
    salt = :crypto.strong_rand_bytes(16)
    hash = pbkdf2(code, salt, @pbkdf2_iterations)
    "pbkdf2$#{@pbkdf2_iterations}$#{Base.encode64(salt)}$#{Base.encode64(hash)}"
  end

  defp backup_hash_matches?("pbkdf2$" <> rest, normalized) do
    with [iter, salt64, hash64] <- String.split(rest, "$"),
         {iterations, ""} <- Integer.parse(iter),
         {:ok, salt} <- Base.decode64(salt64),
         {:ok, hash} <- Base.decode64(hash64) do
      Plug.Crypto.secure_compare(pbkdf2(normalized, salt, iterations), hash)
    else
      _ -> false
    end
  end

  # The portal's earlier format: SHA-256 of the 8-character code as shown, "XXXX-XXXX".
  defp backup_hash_matches?(legacy, normalized) when byte_size(normalized) == 8 do
    {a, b} = String.split_at(normalized, 4)
    Plug.Crypto.secure_compare(:crypto.hash(:sha256, a <> "-" <> b) |> Base.encode64(), legacy)
  end

  defp backup_hash_matches?(_, _), do: false

  defp pbkdf2(code, salt, iterations), do: :crypto.pbkdf2_hmac(:sha256, code, salt, iterations, 32)
end
