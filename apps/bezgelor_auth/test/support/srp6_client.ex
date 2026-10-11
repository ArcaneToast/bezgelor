defmodule BezgelorAuth.Test.Srp6Client do
  @moduledoc """
  The client side of WildStar's SRP6 (as `BezgelorCrypto.SRP6` expects it):
  A, M1 and the session key, for STS login tests. Mirrors the server's byte
  handling (little-endian integers, 4-byte padding, uint32-order reversal).
  """

  alias BezgelorCrypto.SRP6

  @doc """
  Given the server's salt and B, return `{a_bytes, m1_bytes, session_key}`.
  """
  def respond(email, password, salt, b_bytes) do
    n = SRP6.n()
    g = SRP6.g()
    b = :binary.decode_unsigned(b_bytes, :little)

    a_priv = :binary.decode_unsigned(:crypto.strong_rand_bytes(32))
    a = mod_pow(g, a_priv, n)

    k = hash_integers(true, [n, g])
    u = hash_integers(true, [a, b])

    p = :crypto.hash(:sha256, "#{String.downcase(email)}:#{password}")
    x = hash_integers(true, [:binary.decode_unsigned(salt, :little), :binary.decode_unsigned(p, :little)])

    # S = (B - k*g^x)^(a + u*x) mod N
    base = Integer.mod(b - k * mod_pow(g, x, n), n)
    s = mod_pow(base, a_priv + u * x, n)
    key = sha_interleave(s)

    h_n = int_to_bytes_padded(hash_integers(false, [n]), 32)
    h_g = int_to_bytes_padded(hash_integers(false, [g]), 32)
    xor_ng = :crypto.exor(h_n, h_g)
    h_i = :crypto.hash(:sha256, email)

    m1 =
      hash_integers(false, [
        :binary.decode_unsigned(xor_ng, :little),
        :binary.decode_unsigned(h_i, :little),
        :binary.decode_unsigned(salt, :little),
        a,
        b,
        :binary.decode_unsigned(key, :little)
      ])

    {int_to_bytes(a), int_to_bytes_padded(m1, 32), key}
  end

  defp mod_pow(base, exp, mod), do: :crypto.mod_pow(base, exp, mod) |> :binary.decode_unsigned()

  defp hash_integers(reverse?, integers) do
    data =
      integers
      |> Enum.map(fn int ->
        bytes = int_to_bytes(int)
        bytes <> :binary.copy(<<0>>, rem(4 - rem(byte_size(bytes), 4), 4))
      end)
      |> IO.iodata_to_binary()

    hash = :crypto.hash(:sha256, data)
    hash = if reverse?, do: reverse_bytes_as_uint32(hash), else: hash
    :binary.decode_unsigned(hash, :little)
  end

  defp sha_interleave(s) do
    s_bytes = int_to_bytes(s)
    t = :binary.bin_to_list(s_bytes) |> Enum.reverse()
    first_zero = Enum.find_index(:binary.bin_to_list(s_bytes), &(&1 == 0)) || byte_size(s_bytes)
    len = if first_zero < length(t) - 4, do: length(t) - first_zero, else: 4
    e = for i <- 0..(div(len, 2) - 1), do: Enum.at(t, i * 2)
    f = for i <- 0..(div(len, 2) - 1), do: Enum.at(t, i * 2 + 1)
    g = :crypto.hash(:sha256, :binary.list_to_bin(e))
    h = :crypto.hash(:sha256, :binary.list_to_bin(f))

    for(i <- 0..63, do: if(rem(i, 2) == 0, do: :binary.at(g, div(i, 2)), else: :binary.at(h, div(i, 2))))
    |> :binary.list_to_bin()
  end

  defp int_to_bytes(0), do: <<0>>
  defp int_to_bytes(int), do: :binary.encode_unsigned(int, :little)

  defp int_to_bytes_padded(int, size) do
    bytes = int_to_bytes(int)
    pad = size - byte_size(bytes)
    if pad > 0, do: bytes <> :binary.copy(<<0>>, pad), else: binary_part(bytes, 0, size)
  end

  defp reverse_bytes_as_uint32(bytes) do
    bytes |> :binary.bin_to_list() |> Enum.chunk_every(4) |> Enum.reverse() |> List.flatten() |> :binary.list_to_bin()
  end
end
