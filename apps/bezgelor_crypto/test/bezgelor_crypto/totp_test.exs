defmodule BezgelorCrypto.TotpTest do
  use ExUnit.Case, async: true

  alias BezgelorCrypto.Totp

  # RFC 6238 appendix B, SHA-1 secret "12345678901234567890" (last 6 digits).
  @rfc_secret "12345678901234567890"

  describe "code/2" do
    test "matches the RFC 6238 SHA-1 test vectors" do
      assert Totp.code(@rfc_secret, 59) == "287082"
      assert Totp.code(@rfc_secret, 1_111_111_109) == "081804"
      assert Totp.code(@rfc_secret, 1_234_567_890) == "005924"
      assert Totp.code(@rfc_secret, 2_000_000_000) == "279037"
    end
  end

  describe "match_step/4" do
    setup do
      %{secret: Totp.new_secret(), now: 1_760_000_000}
    end

    test "accepts the current code and returns its step", %{secret: s, now: now} do
      assert Totp.match_step(s, Totp.code(s, now), now) == Totp.step(now)
    end

    test "accepts one step of drift either way, not two", %{secret: s, now: now} do
      assert Totp.match_step(s, Totp.code(s, now - 30), now) == Totp.step(now) - 1
      assert Totp.match_step(s, Totp.code(s, now + 30), now) == Totp.step(now) + 1
      assert Totp.match_step(s, Totp.code(s, now - 60), now) == nil
      assert Totp.match_step(s, Totp.code(s, now + 60), now) == nil
    end

    test "replay protection: the last accepted step and earlier ones are refused", %{secret: s, now: now} do
      code = Totp.code(s, now)
      step = Totp.step(now)
      assert Totp.match_step(s, code, now, step) == nil
      assert Totp.match_step(s, code, now, step - 1) == step
      # An older code from the drift window after a newer one was used
      assert Totp.match_step(s, Totp.code(s, now - 30), now, step) == nil
    end

    test "normalises spaces and dashes; refuses non-digits and wrong lengths", %{secret: s, now: now} do
      <<a::binary-size(3), b::binary-size(3)>> = Totp.code(s, now)
      assert Totp.match_step(s, a <> " " <> b, now)
      assert Totp.match_step(s, a <> "-" <> b, now)
      assert Totp.match_step(s, "12345", now) == nil
      assert Totp.match_step(s, "abcdef", now) == nil
      assert Totp.match_step(s, nil, now) == nil
      assert Totp.match_step(s, 123_456, now) == nil
    end

    test "a wrong code is refused" do
      # Codes around t=59 for the RFC secret are 287082 and its neighbours, never 000000.
      assert Totp.match_step(@rfc_secret, "287082", 59) == 1
      assert Totp.match_step(@rfc_secret, "000000", 59) == nil
    end
  end

  describe "backup codes" do
    test "generates distinct formatted codes and salted hashes" do
      {codes, hashes} = Totp.generate_backup_codes()
      assert length(codes) == Totp.backup_code_count()
      assert length(Enum.uniq(codes)) == length(codes)
      assert Enum.all?(codes, &(&1 =~ ~r/^[A-Z2-9]{5}-[A-Z2-9]{5}$/))
      assert Enum.all?(hashes, &String.starts_with?(&1, "pbkdf2$"))
      # Plaintext never appears in the hashes
      refute Enum.any?(hashes, fn h -> Enum.any?(codes, &String.contains?(h, &1)) end)
    end

    test "a code verifies once, in any case and with or without the dash" do
      {[code | _], hashes} = Totp.generate_backup_codes()
      assert {:ok, remaining} = Totp.verify_backup_code(String.downcase(String.replace(code, "-", " ")), hashes)
      assert length(remaining) == length(hashes) - 1
      assert Totp.verify_backup_code(code, remaining) == :error
    end

    test "wrong codes and bad input are refused" do
      {_codes, hashes} = Totp.generate_backup_codes()
      assert Totp.verify_backup_code("AAAAA-AAAAA", hashes) == :error
      assert Totp.verify_backup_code(nil, hashes) == :error
      assert Totp.verify_backup_code("x", nil) == :error
      assert Totp.verify_backup_code("AAAAA-AAAAA", ["garbage", "pbkdf2$x$y$z"]) == :error
    end

    test "accepts the portal's earlier SHA-256 hashes of XXXX-XXXX codes" do
      legacy = :crypto.hash(:sha256, "ABCD-EFGH") |> Base.encode64()
      assert {:ok, []} = Totp.verify_backup_code("abcdefgh", [legacy])
      assert {:ok, []} = Totp.verify_backup_code("ABCD-EFGH", [legacy])
    end
  end
end
