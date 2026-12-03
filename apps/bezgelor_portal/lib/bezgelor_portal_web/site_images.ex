defmodule BezgelorPortalWeb.SiteImages do
  @moduledoc """
  The pictures of the public website. They are not part of the repository: they come from a folder on
  the server, `BEZGELOR_SITE_IMAGES_DIR` (default `$XDG_DATA_HOME/bezgelor/site-images`), and are served
  at `/media/<file>` by `BezgelorPortalWeb.SiteImageController`.

  There is no manifest. A file's name says where it is shown (`docs/design/site-images.md`):

    * `hero-<anything>` : the home page's opening picture. Every file with this prefix is in the
      rotation; each page load shows the next one.
    * `card-races`, `card-classes`, `card-combat`, `card-housing`, `card-paths`, `card-dungeons` : the
      six feature cards of the home page.
    * `band-play` (the "Ready to play" section) and `band-final` (the last call to play).
    * `header` : the page header of the other public pages.

  Each may be `.webp`, `.jpg`, `.jpeg`, `.png` or `.avif`. A missing picture, or a missing folder, is
  not an error: the page keeps its colour gradient in its place.
  """

  @extensions ~w(.webp .jpg .jpeg .png .avif)
  @name ~r/\A[a-z0-9][a-z0-9-]{0,63}\.(webp|jpg|jpeg|png|avif)\z/

  @doc "The folder the pictures are read from."
  @spec dir() :: String.t()
  def dir do
    case String.trim(System.get_env("BEZGELOR_SITE_IMAGES_DIR", "")) do
      "" ->
        data_home =
          System.get_env("XDG_DATA_HOME") || Path.join(System.user_home!(), ".local/share")

        Path.join([data_home, "bezgelor", "site-images"])

      dir ->
        dir
    end
  end

  @doc """
  The address of the picture for `slot` (a name without extension, such as `"card-races"`), or nil
  when the folder has none. The address carries the file's modification time, so a replaced picture
  shows at once although browsers keep pictures for a day.
  """
  @spec url(String.t()) :: String.t() | nil
  def url(slot) do
    Enum.find_value(@extensions, fn ext ->
      file = slot <> ext
      if valid_name?(file), do: url_of(file)
    end)
  end

  @doc "The file names of the home page's opening pictures, in name order."
  @spec heroes() :: [String.t()]
  def heroes do
    case File.ls(dir()) do
      {:ok, files} ->
        files
        |> Enum.filter(&(String.starts_with?(&1, "hero-") and valid_name?(&1)))
        |> Enum.filter(&File.regular?(Path.join(dir(), &1)))
        |> Enum.sort()

      {:error, _} ->
        []
    end
  end

  @doc """
  The address of the opening picture for this page load, or nil when there is none. The pictures take
  turns, so two loads in a row never show the same one while there are at least two.
  """
  @spec hero() :: String.t() | nil
  def hero do
    case heroes() do
      [] -> nil
      files -> files |> Enum.at(rem(next_turn(), length(files))) |> url_of()
    end
  end

  @doc """
  The path of `file` in the folder, when the name follows the convention and the file exists. Anything
  else (another name, a path, a hidden file) is `:error`.
  """
  @spec path(String.t()) :: {:ok, String.t()} | :error
  def path(file) do
    full = Path.join(dir(), file)
    if valid_name?(file) and File.regular?(full), do: {:ok, full}, else: :error
  end

  @doc "The content type of a picture file."
  @spec content_type(String.t()) :: String.t()
  def content_type(file) do
    case Path.extname(file) do
      ".webp" -> "image/webp"
      ".png" -> "image/png"
      ".avif" -> "image/avif"
      _ -> "image/jpeg"
    end
  end

  defp valid_name?(file), do: Regex.match?(@name, file)

  defp url_of(file) do
    case File.stat(Path.join(dir(), file), time: :posix) do
      {:ok, %File.Stat{type: :regular, mtime: mtime}} -> "/media/#{file}?v=#{mtime}"
      _ -> nil
    end
  end

  # One counter for the whole node; it starts at a random place so a restart does not always open on
  # the first picture.
  defp next_turn do
    ref =
      case :persistent_term.get(__MODULE__, nil) do
        nil ->
          ref = :atomics.new(1, signed: false)
          :atomics.put(ref, 1, :rand.uniform(1000))
          :persistent_term.put(__MODULE__, ref)
          ref

        ref ->
          ref
      end

    :atomics.add_get(ref, 1, 1)
  end
end
