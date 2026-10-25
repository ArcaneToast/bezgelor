defmodule BezgelorPortal.LinuxInstaller do
  @moduledoc """
  The Linux installer script (`tools/linux/bezgelor-linux.sh`) as a download.

  The script is read when this module is compiled, so a release carries the version it was built
  from and nothing has to be copied into `priv/`. It sets up the WildStar client on Linux, installs
  the `bezgelor-wildstar` launcher and checks the setup with `bezgelor-wildstar doctor`.

  The script has one line, `BAKED_SERVER=""`, which the download fills in with the host the player
  fetched it from, so the installer needs no `--server` argument. The checksum shown on the
  download page is the SHA-256 of exactly the bytes served for that host.
  """

  @path Path.expand("../../../../tools/linux/bezgelor-linux.sh", __DIR__)
  @external_resource @path

  @script (if File.regular?(@path), do: File.read!(@path), else: nil)

  @marker ~s(BAKED_SERVER="")

  @doc "The download's file name."
  @spec file_name() :: String.t()
  def file_name, do: "bezgelor-linux.sh"

  @doc "Whether the script was there when the portal was compiled."
  @spec available?() :: boolean()
  def available?, do: is_binary(@script) and String.contains?(@script, @marker)

  @doc "The script exactly as it is in the repository (no server address filled in)."
  @spec source() :: String.t() | nil
  def source, do: @script

  @doc """
  The script with `host` as its default server: `{:ok, binary}` or `{:error, reason}`. A host that
  is not a plain host name or IP address is refused, because it ends up inside a shell script.
  """
  @spec script(String.t()) :: {:ok, binary()} | {:error, :not_built | :bad_host}
  def script(host) when is_binary(host) do
    cond do
      not available?() -> {:error, :not_built}
      not valid_host?(host) -> {:error, :bad_host}
      true -> {:ok, String.replace(@script, @marker, ~s(BAKED_SERVER="#{host}"), global: false)}
    end
  end

  @doc "The SHA-256 (lowercase hex) of the script served for `host`."
  @spec sha256(String.t()) :: {:ok, String.t()} | {:error, :not_built | :bad_host}
  def sha256(host) do
    with {:ok, script} <- script(host) do
      {:ok, :crypto.hash(:sha256, script) |> Base.encode16(case: :lower)}
    end
  end

  @doc "Whether `host` is a plain host name or IP address (letters, digits, dots, hyphens)."
  @spec valid_host?(term()) :: boolean()
  def valid_host?(host) when is_binary(host),
    do: Regex.match?(~r/\A[A-Za-z0-9]([A-Za-z0-9.-]*[A-Za-z0-9])?\z/, host)

  def valid_host?(_), do: false
end
