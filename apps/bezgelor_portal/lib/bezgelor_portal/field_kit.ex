defmodule BezgelorPortal.FieldKit do
  @moduledoc """
  The Bezgelor Field Kit addon as a download (docs/design/field-kit.md).

  The addon's files (`addons/BezgelorFieldKit/` in the repository) are read when this module is
  compiled, so the portal serves the zip from memory, always the version in the source, with no
  build step and no file in `priv/static`. `/downloads/field-kit.zip`
  (`BezgelorPortalWeb.DownloadController`) and `mix bezgelor.field_kit.zip` both call `zip/0`.

  The zip holds one folder, named as the addon (`toc.xml`'s `Name`), which the player unpacks into
  `%APPDATA%\\NCSOFT\\WildStar\\Addons\\`.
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

  @doc "The zip, in memory: `{:ok, binary}` or `{:error, reason}`."
  @spec zip() :: {:ok, binary()} | {:error, term()}
  def zip do
    if available?() do
      entries =
        for {path, contents} <- @files, do: {String.to_charlist(Path.join(@name, path)), contents}

      case :zip.create(~c"#{file_name()}", entries, [:memory]) do
        {:ok, {_name, binary}} -> {:ok, binary}
        {:error, reason} -> {:error, reason}
      end
    else
      {:error, :not_built}
    end
  end
end
