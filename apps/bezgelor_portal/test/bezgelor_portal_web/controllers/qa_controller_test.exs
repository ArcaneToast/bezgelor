defmodule BezgelorPortalWeb.QaControllerTest do
  # The instance setting is application-wide, so this module runs alone.
  use BezgelorPortalWeb.ConnCase, async: false
  @moduletag :no_client_data

  alias BezgelorPortalWeb.QaCases

  setup do
    previous = Application.get_env(:bezgelor_world, :instance)

    on_exit(fn ->
      if previous,
        do: Application.put_env(:bezgelor_world, :instance, previous),
        else: Application.delete_env(:bezgelor_world, :instance)
    end)
  end

  defp instance(name), do: Application.put_env(:bezgelor_world, :instance, name: name)

  # The test case data is a maintainer-only file; the public tree has none, and then the page
  # does not exist on any instance.
  if QaCases.available?() do
    test "the page is served on the testing instance with every test case", %{conn: conn} do
      instance("testing")
      html = conn |> get("/qa") |> html_response(200)
      assert html =~ "Test cases"

      for c <- QaCases.cases() do
        assert html =~ ~s(id="case-#{c["id"]}")
        assert html =~ ~s(data-qa-toc="#{c["id"]}")
        assert html =~ ~s(name="res-#{c["id"]}" value="PASS")
        assert html =~ ~s(name="res-#{c["id"]}" value="FAIL")
        assert html =~ ~s(name="res-#{c["id"]}" value="BLOCKED")
        assert html =~ "data-notes"
      end

      assert html =~ ~s(id="qa-copyall")
    end

    test "the page shows the build the server runs from", %{conn: conn} do
      instance("testing")
      html = conn |> get("/qa") |> html_response(200)
      assert html =~ "Server build: #{BezgelorCore.Build.id()}"
    end

    test "every setup command is on a copy button with its exact text", %{conn: conn} do
      instance("testing")
      html = conn |> get("/qa") |> html_response(200)

      for c <- QaCases.cases(), s <- c["setup"], s["command"] do
        id = "qa-cmd-#{c["id"]}-#{s["n"]}"
        escaped = s["command"] |> Phoenix.HTML.html_escape() |> Phoenix.HTML.safe_to_string()
        assert html =~ ~s(<code id="#{id}">#{escaped}</code>)
        assert html =~ ~s(data-copy-target="##{id}")
      end
    end

    test "steps carry a checkbox each and the unverified ones are marked", %{conn: conn} do
      instance("testing")
      html = conn |> get("/qa") |> html_response(200)

      for c <- QaCases.cases(), {g, gi} <- Enum.with_index(c["stepgroups"]), st <- g["steps"] do
        assert html =~ ~s(data-key="t#{gi}.#{st["n"]}")
      end

      assert html =~ "needs the client"
    end

    test "one test case has a page of its own; an unknown one is 404", %{conn: conn} do
      instance("testing")
      [first | _] = QaCases.cases()
      html = conn |> get("/qa/#{first["id"]}") |> html_response(200)
      assert html =~ ~s(id="case-#{first["id"]}")
      assert conn |> get("/qa/no-such-case") |> response(404)
    end

    test "the page is 404 on production and on a server without a label", %{conn: conn} do
      instance("production")
      assert conn |> get("/qa") |> response(404)
      assert conn |> get("/qa/#{hd(QaCases.cases())["id"]}") |> response(404)
      Application.delete_env(:bezgelor_world, :instance)
      assert conn |> get("/qa") |> response(404)
    end
  else
    test "without the test case data the page is 404 even on the testing instance", %{conn: conn} do
      instance("testing")
      assert conn |> get("/qa") |> response(404)
      assert conn |> get("/qa/a") |> response(404)
    end
  end
end
