defmodule BezgelorProtocol.ClientOracle do
  @moduledoc """
  Checks server packet bytes against the real WildStar client's own parser.

  Runs the client's unpack function for a message (located by the Ghidra message
  table) under the Unicorn CPU emulator, via `unicorn_oracle.py` from the local
  reverse-engineering workspace. Neither the client binary nor the decompiled
  material is part of this repository, so tests using this are tagged
  `:client_oracle` and skipped when the files aren't present.

  Configure with:
    * `WILDSTAR_CLIENT_EXE` (default `$XDG_DATA_HOME/bezgelor/client/Client64/WildStar64.exe`)
    * `WILDSTAR_ORACLE_DIR` (default `$XDG_DATA_HOME/bezgelor/re/ghidra`; must contain
      `venv/bin/python`, `scripts/unicorn_oracle.py`, `message_table.csv`)
  """

  alias BezgelorProtocol.{Opcode, PacketWriter}

  @doc "Are the client binary and oracle available on this machine?"
  def available? do
    Enum.all?([exe(), python(), script(), Path.join(dir(), "message_table.csv")], &File.exists?/1)
  end

  @doc """
  Unpack `payload` (packet bytes after the 16-bit opcode) with the client's parser.

  Returns `{:ok, %{consumed_bits: n, total_bits: m, struct: hex}}` when the client
  accepted it, or `{:error, reason}`.
  """
  def unpack(opcode, payload) when is_atom(opcode) and is_binary(payload) do
    id = opcode |> Opcode.to_integer() |> Integer.to_string(16)

    case System.cmd(python(), ["-I", script(), exe(), id, Base.encode16(payload)],
           stderr_to_stdout: true
         ) do
      {out, 0} -> parse(out)
      {out, _} -> {:error, String.trim(out)}
    end
  end

  @doc """
  Accepted means: HRESULT 0, no bits read past the end of the payload, and every
  bit consumed except the final byte's padding.
  """
  def accepts?(opcode, payload) do
    case unpack(opcode, payload) do
      # The emulated reader is padded with zeros past the payload, so the client
      # reading *more* bits than we sent (a truncated packet) must fail too.
      {:ok, %{consumed_bits: c, total_bits: t}} when c <= t and t - c < 8 ->
        :ok

      {:ok, %{consumed_bits: c, total_bits: t}} when c > t ->
        {:error, "client read #{c} bits but only #{t} were sent"}

      {:ok, %{consumed_bits: c, total_bits: t}} ->
        {:error, "client consumed #{c} of #{t} bits"}

      error ->
        error
    end
  end

  @doc "Serialize a Writable packet struct to payload bytes the way handlers do."
  def encode(module, packet) do
    # Exactly what handlers do (no explicit flush), so encoding bugs show up here.
    {:ok, writer} = module.write(packet, PacketWriter.new())
    PacketWriter.to_binary(writer)
  end

  defp parse(out) do
    with [_, hr, c, t] <-
           Regex.run(~r/HRESULT=0x([0-9a-fA-F]+) consumed_bits=(\d+) of (\d+)/, out) do
      struct_hex = with [_, h] <- Regex.run(~r/struct\(\d+ bytes\): ([0-9a-f]*)/, out), do: h

      if String.to_integer(hr, 16) == 0,
        do:
          {:ok,
           %{
             consumed_bits: String.to_integer(c),
             total_bits: String.to_integer(t),
             struct: struct_hex
           }},
        else: {:error, "client unpack returned HRESULT 0x#{hr}"}
    else
      _ -> {:error, String.trim(out)}
    end
  end

  defp exe,
    do:
      System.get_env(
        "WILDSTAR_CLIENT_EXE",
        Path.expand("$XDG_DATA_HOME/bezgelor/client/Client64/WildStar64.exe")
      )

  defp dir, do: System.get_env("WILDSTAR_ORACLE_DIR", Path.expand("$XDG_DATA_HOME/bezgelor/re/ghidra"))
  defp python, do: Path.join(dir(), "venv/bin/python")
  defp script, do: Path.join(dir(), "scripts/unicorn_oracle.py")
end
