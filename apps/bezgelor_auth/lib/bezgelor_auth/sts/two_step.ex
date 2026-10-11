defmodule BezgelorAuth.Sts.TwoStep do
  @moduledoc """
  2-Step Verification for game login (issue #21), through the WildStar
  client's own keypad. Design and evidence:
  `docs/research/2026-10-11-game-2fa.md`.

  The client's login code (decompiled `WildStar64.exe` and
  `StsConnLib64.MT.dll`) supports NCSOFT's 2-Step Verification:

  1. A successful `/Auth/LoginFinish` reply carrying `<AuthType>5</AuthType>`
     makes the client show its "2-Step Verification" keypad (a digit pad the
     client shuffles itself, six digits, a "Remember IP Address" checkbox).
  2. Submit sends `/Auth/VerifySecondaryAuth` with
     `<AuthType>5</AuthType><Value>DIGITS</Value>`. Any success reply lets the
     client continue; the error codes 3002, 3310, 10, 11, 7406 and 7407 show
     "Invalid account name or password" and return to the login form (there is
     no "wrong code" text).
  3. The client then sends `/Auth/LoginFinish` again, with
     `<RegisterVerifiedIp>1</RegisterVerifiedIp>` when the checkbox is ticked,
     and expects a normal reply (AuthType 0). It sends no token: the server
     remembers in the session that the code passed.

  NexusForever has no 2-Step Verification; this module is designed from the
  client. The second factor is checked by `BezgelorDb.TwoFactor` (TOTP with
  replay protection and the shared attempt limit), the same as the portal.

  Session field `two_step`: nil (not needed or not decided), `:pending` (keypad
  shown), `:passed` (code accepted on this connection), `:trusted` (the IP is
  trusted, no code asked).
  """

  require Logger

  alias BezgelorAuth.Sts.Session
  alias BezgelorDb.{Accounts, TwoFactor}

  @auth_type_otp 5
  # The keypad must be answered within this time on the same connection.
  @pending_timeout_s 300

  # STS error codes the client maps to texts (decompiled LoginFinish and
  # VerifySecondaryAuth callbacks).
  # 3002: "Invalid account name or password" (text 215), the only refusal
  # the VerifySecondaryAuth callback shows besides "Unhandled NC Platform Error".
  @error_invalid 3002
  # 3023 at LoginFinish: "This account is currently suspended. Please contact
  # Customer Support for assistance." (text 588395)
  @error_suspended 3023

  @doc "How long the keypad may stay open, in seconds."
  def pending_timeout_s, do: @pending_timeout_s

  @doc """
  Decide at `/Auth/LoginFinish` (after the SRP6 proof) whether this login
  needs the code:

  - `{:finish, session}`: no 2FA, a trusted IP, or the code already passed on
    this connection (the second LoginFinish; trusts the IP when the client
    asks with `RegisterVerifiedIp`);
  - `{:challenge, body, session}`: reply 200 with AuthType 5 (keypad);
  - `{:refuse, error_code, reason, session}`: the second factor is locked.
  """
  @spec login_finish(Session.t(), binary()) ::
          {:finish, Session.t()} | {:challenge, binary(), Session.t()} | {:refuse, integer(), atom(), Session.t()}
  def login_finish(%Session{} = session, body) do
    # Fresh row: 2FA may have been turned on or reset since LoginStart.
    account = Accounts.get_by_id(session.account.id) || session.account
    session = %{session | account: account}
    meta = meta(session)

    cond do
      session.two_step == :passed ->
        if register_ip?(body), do: trust_ip(session)
        {:finish, session}

      not TwoFactor.enabled?(account) ->
        {:finish, session}

      TwoFactor.trusted_ip?(account.id, session.client_ip) ->
        Logger.info("[TwoStep] trusted IP, no code asked", meta)
        TwoFactor.emit(:login_2fa_trusted_ip, %{account_id: account.id, channel: :game, ip: ip(session)})
        {:finish, %{session | two_step: :trusted}}

      until = TwoFactor.locked_until(account) ->
        Logger.warning("[TwoStep] login refused: code entry locked until #{until}", meta)
        TwoFactor.emit(:login_2fa_failed, %{account_id: account.id, channel: :game, ip: ip(session), reason: :locked})
        {:refuse, @error_suspended, :locked, session}

      true ->
        Logger.info("[TwoStep] code required, keypad shown", meta)
        TwoFactor.emit(:login_2fa_required, %{account_id: account.id, channel: :game, ip: ip(session)})

        {:challenge, "<Reply>\n<AuthType>#{@auth_type_otp}</AuthType>\n</Reply>",
         %{session | two_step: :pending, two_step_at: System.monotonic_time(:second)}}
    end
  end

  @doc "Handle `/Auth/VerifySecondaryAuth` (the keypad's Submit)."
  def handle_verify(packet, %Session{} = session) do
    cond do
      session.state != :key_exchanged or session.two_step != :pending ->
        Logger.warning("[TwoStep] VerifySecondaryAuth with no keypad pending (state #{session.state})", meta(session))
        {:error, 400, "Bad Request", session}

      System.monotonic_time(:second) - session.two_step_at > @pending_timeout_s ->
        Logger.warning("[TwoStep] code refused: keypad open longer than #{@pending_timeout_s} s", meta(session))
        refuse_code(%{session | two_step: nil}, :timeout)

      true ->
        case parse_verify(packet.body) do
          {@auth_type_otp, value} ->
            check_code(session, value)

          other ->
            Logger.warning("[TwoStep] unsupported second factor #{inspect(elem_or(other))}", meta(session))
            refuse_code(session, :unsupported_auth_type)
        end
    end
  end

  defp check_code(session, value) do
    opts = [backup: false, channel: :game, ip: session.client_ip]

    case TwoFactor.verify(session.account, value, opts) do
      {:ok, _} ->
        {:ok, "<Reply>\n</Reply>", %{session | two_step: :passed}}

      {:error, reason} ->
        # The keypad stays usable only through a new login: the client goes
        # back to its login form after any refusal.
        refuse_code(%{session | two_step: nil}, reason)
    end
  end

  defp refuse_code(session, reason) do
    Logger.warning("[TwoStep] code refused (#{reason})", meta(session))
    {:error, 401, "Invalid credentials", @error_invalid, session}
  end

  # ---- Trusted IPs from character select --------------------------------------

  @doc """
  `/Auth/PageVerifiedIps`: the account's trusted IPs for the character-select
  Account Services list. The client parses `TotalPage`, `TotalCount` and
  `Items/Item{NetAddress, Registered, Expired}`. The request's `UserId` is
  ignored: the session's account is used.
  """
  def handle_page_verified_ips(_packet, %Session{state: :authenticated} = session) do
    ips = TwoFactor.list_trusted_ips(session.account.id)

    items =
      Enum.map_join(ips, "", fn t ->
        "<Item>\n<NetAddress>#{xml(t.ip)}</NetAddress>\n<Registered>#{date(t.inserted_at)}</Registered>\n<Expired>#{date(t.expires_at)}</Expired>\n</Item>\n"
      end)

    {:ok, "<Reply>\n<TotalPage>1</TotalPage>\n<TotalCount>#{length(ips)}</TotalCount>\n<Items>\n#{items}</Items>\n</Reply>",
     session}
  end

  def handle_page_verified_ips(_packet, session), do: {:error, 401, "Unauthorized", session}

  @doc "`/Auth/UnregisterVerifiedIp`: forget the listed addresses of the session's account."
  def handle_unregister_verified_ip(packet, %Session{state: :authenticated} = session) do
    ips = Regex.scan(~r/<NetAddress>([^<]+)<\/NetAddress>/, packet.body) |> Enum.map(fn [_, ip] -> String.trim(ip) end)
    Enum.each(ips, &TwoFactor.forget_trusted_ip_address(session.account.id, &1))
    Logger.info("[TwoStep] #{length(ips)} trusted IP(s) forgotten from character select", meta(session))
    {:ok, "<Reply>\n</Reply>", session}
  end

  def handle_unregister_verified_ip(_packet, session), do: {:error, 401, "Unauthorized", session}

  # ---- Helpers ----------------------------------------------------------------

  defp trust_ip(session) do
    case TwoFactor.trust_ip(session.account.id, session.client_ip) do
      {:ok, _} -> :ok
      {:error, reason} -> Logger.warning("[TwoStep] couldn't trust IP: #{inspect(reason)}", meta(session))
    end
  end

  defp register_ip?(body), do: body =~ ~r/<RegisterVerifiedIp>\s*(1|true)\s*<\/RegisterVerifiedIp>/i

  @doc false
  def parse_verify(body) do
    type =
      case Regex.run(~r/<AuthType>\s*(\d+)\s*<\/AuthType>/, body) do
        [_, t] -> String.to_integer(t)
        _ -> nil
      end

    value =
      case Regex.run(~r/<Value>([^<]*)<\/Value>/, body) do
        [_, v] -> String.trim(v)
        _ -> ""
      end

    {type, value}
  end

  defp elem_or({type, _}), do: type
  defp elem_or(other), do: other

  defp meta(session) do
    [account_id: session.account && session.account.id, ip: ip(session)]
  end

  defp ip(session), do: TwoFactor.ip_string(session.client_ip)

  defp date(nil), do: ""
  defp date(dt), do: Calendar.strftime(dt, "%Y-%m-%d %H:%M")

  defp xml(s), do: s |> String.replace("&", "&amp;") |> String.replace("<", "&lt;") |> String.replace(">", "&gt;")

  @doc false
  def error_codes, do: %{invalid: @error_invalid, suspended: @error_suspended}
end
