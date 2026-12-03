defmodule BezgelorPortalWeb.SiteImagesTest do
  @moduledoc """
  The website's pictures come from a folder outside the repository (`BEZGELOR_SITE_IMAGES_DIR`), named by
  convention, with no manifest. The home page's opening picture changes on every load; an empty or
  missing folder leaves every page whole, with its gradients. Changes the environment, so not async.
  """
  use BezgelorPortalWeb.ConnCase, async: false
  @moduletag :no_client_data

  alias BezgelorPortalWeb.SiteImages

  setup do
    dir = Path.join(System.tmp_dir!(), "site-images-#{System.unique_integer([:positive])}")
    File.mkdir_p!(dir)
    previous = System.get_env("BEZGELOR_SITE_IMAGES_DIR")
    System.put_env("BEZGELOR_SITE_IMAGES_DIR", dir)

    on_exit(fn ->
      if previous,
        do: System.put_env("BEZGELOR_SITE_IMAGES_DIR", previous),
        else: System.delete_env("BEZGELOR_SITE_IMAGES_DIR")

      File.rm_rf!(dir)
    end)

    {:ok, dir: dir}
  end

  defp put_image(dir, name, bytes \\ "RIFF0000WEBP"), do: File.write!(Path.join(dir, name), bytes)

  defp hero_of(html) do
    case Regex.run(~r/<section id="hero"[^>]*data-hero="([^"]+)"/, html) do
      [_, url] -> url
      nil -> nil
    end
  end

  describe "the hero rotation" do
    test "takes every hero-* picture, in name order, and nothing else", %{dir: dir} do
      for name <-
            ~w(hero-b.webp hero-a.jpg card-races.webp hero-notes.txt Hero-c.webp .hero-d.webp),
          do: put_image(dir, name)

      File.mkdir_p!(Path.join(dir, "hero-folder.webp"))

      assert SiteImages.heroes() == ~w(hero-a.jpg hero-b.webp)
    end

    test "two loads in a row show different pictures", %{conn: conn, dir: dir} do
      for name <- ~w(hero-a.webp hero-b.webp hero-c.webp), do: put_image(dir, name)

      urls = for _ <- 1..6, do: conn |> get("/") |> html_response(200) |> hero_of()

      assert Enum.all?(urls, &(&1 =~ ~r{^/media/hero-[abc]\.webp\?v=\d+$}))
      for [a, b] <- Enum.chunk_every(urls, 2, 1, :discard), do: refute(a == b)
      assert urls |> Enum.uniq() |> length() == 3
    end

    test "the picture is a background of the hero box, so it cannot shift the layout", %{
      conn: conn,
      dir: dir
    } do
      put_image(dir, "hero-a.webp")
      html = conn |> get("/") |> html_response(200)

      assert html =~
               ~r{<section id="hero" class="site-hero" style="--hero-img: url\(/media/hero-a\.webp\?v=\d+\)"}

      refute html =~ ~r{<img[^>]+/media/}
    end
  end

  describe "an empty or missing folder" do
    test "leaves the home page whole, with its gradients and no picture links", %{
      conn: conn,
      dir: dir
    } do
      File.rm_rf!(dir)
      assert SiteImages.heroes() == []
      assert SiteImages.hero() == nil
      assert SiteImages.url("card-races") == nil

      for path <- ~w(/ /features /community/release-notes /news) do
        html = conn |> get(path) |> html_response(200)
        refute html =~ "/media/", path
        refute html =~ "--hero-img", path
        refute html =~ "--site-header-img", path
      end

      html = conn |> get("/") |> html_response(200)
      assert html =~ ~s(<section id="hero" class="site-hero")
      assert html =~ "Planet Nexus"
      assert html =~ "Free. No subscription, no real-money shop."
    end

    test "the slots that have a picture use it, the others keep their gradient", %{
      conn: conn,
      dir: dir
    } do
      put_image(dir, "card-combat.webp")
      put_image(dir, "header.jpg")
      html = conn |> get("/") |> html_response(200)

      assert length(Regex.scan(~r/--card-img: url\(\/media\/card-[a-z]+\.webp/, html)) == 1
      assert html =~ ~r{--card-img: url\(/media/card-combat\.webp\?v=\d+\)}
      assert html =~ ~r{--site-header-img: url\(/media/header\.jpg\?v=\d+\)}
      refute html =~ "--hero-img"
    end
  end

  describe "/media" do
    test "serves a picture of the folder with its type and a day's caching", %{
      conn: conn,
      dir: dir
    } do
      put_image(dir, "hero-a.webp", "webp-bytes")
      put_image(dir, "card-races.png", "png-bytes")

      conn1 = get(conn, "/media/hero-a.webp")
      assert response(conn1, 200) == "webp-bytes"
      assert get_resp_header(conn1, "content-type") == ["image/webp"]
      assert get_resp_header(conn1, "cache-control") == ["public, max-age=86400"]

      assert conn |> get("/media/card-races.png") |> response_content_type(:png)
    end

    test "answers 404 for anything else: missing pictures, other names, paths out of the folder",
         %{conn: conn, dir: dir} do
      put_image(dir, "hero-a.webp")
      File.write!(Path.join(Path.dirname(dir), "secret.webp"), "x")
      on_exit(fn -> File.rm(Path.join(Path.dirname(dir), "secret.webp")) end)

      for path <-
            ~w(/media/hero-b.webp /media/Hero-a.webp /media/hero-a.exe /media/.hero-a.webp /media/..%2Fsecret.webp /media/%2E%2E%2Fsecret.webp) do
        assert conn |> get(path) |> response(404), path
      end

      File.rm_rf!(dir)
      assert conn |> get("/media/hero-a.webp") |> response(404)
    end
  end

  test "without the environment variable the folder is under the user's data directory" do
    System.delete_env("BEZGELOR_SITE_IMAGES_DIR")
    assert SiteImages.dir() |> String.ends_with?("bezgelor/site-images")
  end
end
