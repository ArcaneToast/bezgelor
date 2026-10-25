defmodule BezgelorPortal.LinuxInstaller do
  @moduledoc """
  The Linux installer script (`tools/linux/bezgelor-linux.sh`) as a download.

  The script is read when this module is compiled, so a release carries the version it was built
  from and nothing has to be copied into `priv/`. It sets up the WildStar client on Linux, installs
  the `bezgelor-wildstar` launcher and checks the setup with `bezgelor-wildstar doctor`.

  The script has two lines the download fills in: `BAKED_SERVER=""` gets the host the player
  fetched it from, so the installer needs no `--server` argument, and `BEZGELOR_INSTALLER_URL=""`
  gets the address of the download itself, so an installer started through a pipe
  (`curl -fsSL URL | bash -s -- install`) can fetch the launcher it installs. The checksum shown on
  the download page is the SHA-256 of exactly the bytes served for that address.
  """

  @path Path.expand("../../../../tools/linux/bezgelor-linux.sh", __DIR__)
  @external_resource @path

  @script (if File.regular?(@path), do: File.read!(@path), else: nil)

  @marker ~s(BAKED_SERVER="")
  @url_marker ~s(BEZGELOR_INSTALLER_URL="")
  @path_on_site "/downloads/bezgelor-linux.sh"

  @doc "The download's file name."
  @spec file_name() :: String.t()
  def file_name, do: "bezgelor-linux.sh"

  @doc "Whether the script was there when the portal was compiled."
  @spec available?() :: boolean()
  def available?,
    do:
      is_binary(@script) and String.contains?(@script, @marker) and
        String.contains?(@script, @url_marker)

  @doc "The script exactly as it is in the repository (no server address filled in)."
  @spec source() :: String.t() | nil
  def source, do: @script

  @doc """
  The script with `host` as its default server and `url` as its own address: `{:ok, binary}` or
  `{:error, reason}`. A host or URL that is not plain is refused, because both end up inside a
  shell script.
  """
  @spec script(String.t(), String.t()) :: {:ok, binary()} | {:error, :not_built | :bad_host}
  def script(host, url) when is_binary(host) and is_binary(url) do
    cond do
      not available?() ->
        {:error, :not_built}

      not valid_host?(host) or not valid_url?(url) ->
        {:error, :bad_host}

      true ->
        {:ok,
         @script
         |> String.replace(@marker, ~s(BAKED_SERVER="#{host}"), global: false)
         |> String.replace(@url_marker, ~s(BEZGELOR_INSTALLER_URL="#{url}"), global: false)}
    end
  end

  @doc "The SHA-256 (lowercase hex) of the script served for `host` and `url`."
  @spec sha256(String.t(), String.t()) :: {:ok, String.t()} | {:error, :not_built | :bad_host}
  def sha256(host, url) do
    with {:ok, script} <- script(host, url) do
      {:ok, :crypto.hash(:sha256, script) |> Base.encode16(case: :lower)}
    end
  end

  @doc """
  The address of the download as the request reached the portal: scheme, host and port from the
  request (the port is left out when it is the default one, and an `X-Forwarded-Port` set by a
  reverse proxy is honoured).
  """
  @spec installer_url(Plug.Conn.t()) :: String.t()
  def installer_url(%Plug.Conn{} = conn) do
    scheme = to_string(conn.scheme)
    port = forwarded_port(conn) || conn.port
    default = if scheme == "https", do: 443, else: 80
    authority = if port in [nil, default], do: conn.host, else: "#{conn.host}:#{port}"
    "#{scheme}://#{authority}#{@path_on_site}"
  end

  defp forwarded_port(conn) do
    with [value | _] <- Plug.Conn.get_req_header(conn, "x-forwarded-port"),
         {port, ""} when port in 1..65535 <- Integer.parse(value) do
      port
    else
      _ -> nil
    end
  end

  @doc "Whether `url` is a plain http(s) address (no quotes, spaces or shell characters)."
  @spec valid_url?(term()) :: boolean()
  def valid_url?(url) when is_binary(url),
    do: Regex.match?(~r|\Ahttps?://[A-Za-z0-9][A-Za-z0-9.-]*(:[0-9]{1,5})?/[A-Za-z0-9._/-]*\z|, url)

  def valid_url?(_), do: false

  @doc "Whether `host` is a plain host name or IP address (letters, digits, dots, hyphens)."
  @spec valid_host?(term()) :: boolean()
  def valid_host?(host) when is_binary(host),
    do: Regex.match?(~r/\A[A-Za-z0-9]([A-Za-z0-9.-]*[A-Za-z0-9])?\z/, host)

  def valid_host?(_), do: false
end
