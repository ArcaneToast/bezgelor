defmodule Mix.Tasks.Bezgelor.FieldKit.Zip do
  @shortdoc "Writes the Bezgelor Field Kit addon as a zip"
  @moduledoc """
  Writes the Bezgelor Field Kit addon (`addons/BezgelorFieldKit/`) as a zip a player unpacks into
  `%APPDATA%\\NCSOFT\\WildStar\\Addons\\` (docs/design/field-kit.md). The portal serves the same zip
  at `/downloads/field-kit.zip`; this task is for handing it out some other way.

      mix bezgelor.field_kit.zip                # BezgelorFieldKit-<version>.zip in the current folder
      mix bezgelor.field_kit.zip --out dist/    # in dist/
  """
  use Mix.Task

  alias BezgelorPortal.FieldKit

  @impl true
  def run(args) do
    {opts, _, _} = OptionParser.parse(args, strict: [out: :string])
    Mix.Task.run("compile")

    case FieldKit.zip() do
      {:ok, zip} ->
        dir = Keyword.get(opts, :out, ".")
        File.mkdir_p!(dir)
        path = Path.join(dir, FieldKit.file_name())
        File.write!(path, zip)

        Mix.shell().info(
          "Wrote #{path} (#{length(FieldKit.files())} files, #{byte_size(zip)} bytes)"
        )

      {:error, reason} ->
        Mix.raise("Could not build the Field Kit zip: #{inspect(reason)}")
    end
  end
end
