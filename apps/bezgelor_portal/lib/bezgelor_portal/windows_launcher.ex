defmodule BezgelorPortal.WindowsLauncher do
  @moduledoc """
  The Windows launcher (`tools/Wildstar - Bezgelor.bat`) as a download from the site, so a player
  never has to go to GitHub for it.

  The file is read when this module is compiled, so a release carries exactly the version it was
  built from and nothing is copied into `priv/`. The bytes served are the bytes in the repository:
  nothing is filled in (the file already names `bezgelor.com`). The SHA-256 of what is served is
  sent as `X-Checksum-Sha256`.
  """

  @path Path.expand("../../../../tools/Wildstar - Bezgelor.bat", __DIR__)
  @external_resource @path

  @bat (if File.regular?(@path), do: File.read!(@path), else: nil)

  @doc "The download's file name."
  @spec file_name() :: String.t()
  def file_name, do: "Wildstar - Bezgelor.bat"

  @doc "The address of the download on the site."
  @spec path_on_site() :: String.t()
  def path_on_site, do: "/downloads/bezgelor-launcher.bat"

  @doc "Whether the launcher was there when the portal was compiled."
  @spec available?() :: boolean()
  def available?, do: is_binary(@bat) and String.contains?(@bat, "WildStar64.exe")

  @doc "The launcher exactly as it is in the repository: `{:ok, binary}` or `{:error, :not_built}`."
  @spec bytes() :: {:ok, binary()} | {:error, :not_built}
  def bytes do
    if available?(), do: {:ok, @bat}, else: {:error, :not_built}
  end

  @doc "The SHA-256 of the bytes served, in lower-case hex."
  @spec sha256() :: {:ok, String.t()} | {:error, :not_built}
  def sha256 do
    with {:ok, bat} <- bytes(), do: {:ok, :crypto.hash(:sha256, bat) |> Base.encode16(case: :lower)}
  end
end
