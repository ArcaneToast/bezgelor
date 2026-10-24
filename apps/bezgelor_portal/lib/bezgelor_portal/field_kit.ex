defmodule BezgelorPortal.FieldKit do
  @moduledoc """
  The Bezgelor Field Kit addon as a download (docs/design/field-kit.md).

  The addon's files (`addons/BezgelorFieldKit/` in the repository) are read when this module is
  compiled, so the portal serves the zip from memory, always the version in the source, with no
  build step and no file in `priv/static`. `/downloads/field-kit.zip`
  (`BezgelorPortalWeb.DownloadController`) and `mix bezgelor.field_kit.zip` both call `zip/0`.

  The zip holds one folder, named as the addon (`toc.xml`'s `Name`), which the player unpacks into
  `%APPDATA%\\NCSOFT\\WildStar\\Addons\\`.

  The zip is built once per node and kept (`:persistent_term`, keyed by a hash of the addon's
  files, so a deploy that changes the addon builds the new one), instead of being compressed again
  on every download (the route needs no login). Its entries carry the newest modification time of
  the addon's files at compile time, so one build of the portal serves the same bytes on every node
  and after a restart, and its SHA-256 (`sha256/0`) can be published: the download sends it as a
  header and the download page shows it.
  """

  @root Path.expand("../../../../addons/BezgelorFieldKit", __DIR__)

  @paths (if File.dir?(@root) do
            @root
            |> Path.join("**")
            |> Path.wildcard()
            |> Enum.filter(&File.regular?/1)
            |> Enum.sort()
          else
            []
          end)

  for path <- @paths, do: @external_resource(path)

  @files for path <- @paths, do: {Path.relative_to(path, @root), File.read!(path)}

  @toc (case List.keyfind(@files, "toc.xml", 0) do
          {_, toc} -> toc
          nil -> ""
        end)

  @name (case Regex.run(~r/<Addon[^>]*\sName="([^"]+)"/, @toc) do
           [_, name] -> name
           _ -> nil
         end)

  # The cache key: a deploy whose addon files differ recompiles this module with another hash.
  @content_hash :crypto.hash(:sha256, :erlang.term_to_binary(@files))
                |> Base.encode16(case: :lower)

  # The time on every zip entry: the newest addon file's, local time, as the files had when compiled.
  @mtime (case @paths do
            [] -> {{2026, 1, 1}, {0, 0, 0}}
            paths -> paths |> Enum.map(&File.stat!(&1, time: :local).mtime) |> Enum.max()
          end)

  @version (case Regex.run(~r/<Addon[^>]*\sVersion="([^"]+)"/, @toc) do
              [_, version] -> version
              _ -> nil
            end)

  @doc false
  # A file added to or removed from the addon recompiles this module.
  def __mix_recompile__? do
    current =
      if File.dir?(@root),
        do:
          @root
          |> Path.join("**")
          |> Path.wildcard()
          |> Enum.filter(&File.regular?/1)
          |> Enum.sort(),
        else: []

    current != @paths
  end

  @doc "Whether the addon's files were there when the portal was compiled."
  @spec available?() :: boolean()
  def available?, do: @name != nil

  @doc "The addon's folder name (toc.xml `Name`)."
  @spec name() :: String.t() | nil
  def name, do: @name

  @doc "The addon's version (toc.xml `Version`)."
  @spec version() :: String.t() | nil
  def version, do: @version

  @doc "The download's file name, with the version: `BezgelorFieldKit-1.0.0.zip`."
  @spec file_name() :: String.t()
  def file_name, do: "#{@name}-#{@version}.zip"

  @doc "The addon's files: `[{path inside the addon folder, contents}]`."
  @spec files() :: [{String.t(), binary()}]
  def files, do: @files

  @doc "The zip, in memory, built on the first call and kept: `{:ok, binary}` or `{:error, reason}`."
  @spec zip() :: {:ok, binary()} | {:error, term()}
  def zip do
    with {:ok, %{zip: zip}} <- cached(), do: {:ok, zip}
  end

  @doc "The zip's SHA-256, lowercase hex: `{:ok, hex}` or `{:error, reason}`."
  @spec sha256() :: {:ok, String.t()} | {:error, term()}
  def sha256 do
    with {:ok, %{sha256: sha256}} <- cached(), do: {:ok, sha256}
  end

  @doc false
  # Forget the built zip (tests).
  def clear_cache, do: :persistent_term.erase(cache_key())

  defp cache_key, do: {__MODULE__, :zip, @content_hash}

  defp cached do
    case :persistent_term.get(cache_key(), nil) do
      nil ->
        with {:ok, zip} <- build() do
          entry = %{zip: zip, sha256: :crypto.hash(:sha256, zip) |> Base.encode16(case: :lower)}
          :persistent_term.put(cache_key(), entry)
          {:ok, entry}
        end

      entry ->
        {:ok, entry}
    end
  end

  defp build do
    if available?() do
      entries =
        for {path, contents} <- @files,
            do: {String.to_charlist(Path.join(@name, path)), contents, file_info(contents)}

      :telemetry.execute([:bezgelor_portal, :field_kit, :zip_built], %{count: 1}, %{})

      case :zip.create(~c"#{file_name()}", entries, [:memory]) do
        {:ok, {_name, binary}} -> {:ok, binary}
        {:error, reason} -> {:error, reason}
      end
    else
      {:error, :not_built}
    end
  end

  defp file_info(contents) do
    %File.Stat{
      size: byte_size(contents),
      type: :regular,
      access: :read_write,
      atime: @mtime,
      mtime: @mtime,
      ctime: @mtime,
      mode: 0o100644,
      links: 1,
      major_device: 0,
      minor_device: 0,
      inode: 0,
      uid: 0,
      gid: 0
    }
    |> File.Stat.to_record()
  end
end
