defmodule BezgelorPortalWeb.CommunityDocs.BuildTest do
  # The community_docs compiler: renders only what changed, into files, never into a module.
  use ExUnit.Case, async: true

  alias BezgelorPortalWeb.CommunityDocs.Build
  alias BezgelorPortalWeb.CommunityDocs.Pages

  @real Build.default_root()

  setup do
    tmp =
      Path.join(System.tmp_dir!(), "community_docs_build_#{System.unique_integer([:positive])}")

    root = Path.join(tmp, "src")
    out = Path.join(tmp, "out")

    # A small source tree: every allowlisted page holds one line, plus two reports.
    for page <- Pages.all() do
      path = Path.join(root, page.file)
      File.mkdir_p!(Path.dirname(path))
      File.write!(path, "# Page #{page.slug}\n\nText of #{page.slug}.\n")
    end

    File.mkdir_p!(Path.join(root, "test-reports"))
    File.write!(Path.join(root, "test-reports/README.md"), "# Reports\n\nIntro.\n")
    File.write!(Path.join(root, "test-reports/2026-01-01-alpha.md"), "# Alpha\n\nA.\n")
    File.write!(Path.join(root, "test-reports/2026-01-02-beta.md"), "# Beta\n\nB.\n")
    File.cp!(Path.join(@real, "roadmap-state.json"), Path.join(root, "roadmap-state.json"))

    on_exit(fn -> File.rm_rf!(tmp) end)
    {:ok, root: root, out: out}
  end

  defp mtime(out, rel), do: File.stat!(Path.join(out, rel), time: :posix).mtime

  test "the first build renders every file, a second one renders none", %{root: root, out: out} do
    total = length(Pages.all()) + 2 + 1

    assert %{rendered: ^total, kept: 0, removed: 0} = Build.build(root, out)
    assert %{rendered: 0, kept: ^total, removed: 0} = Build.build(root, out)

    assert File.read!(Path.join(out, "pages/glossary.html")) =~ "Text of glossary."
    assert File.read!(Path.join(out, "reports/2026-01-01-alpha.html")) =~ "Alpha"

    index = out |> Path.join("index.etf") |> File.read!() |> :erlang.binary_to_term()
    assert index.titles["glossary"] == "Page glossary"
    assert Enum.map(index.reports, & &1.slug) == ["2026-01-01-alpha", "2026-01-02-beta"]
  end

  test "editing one page renders that page only", %{root: root, out: out} do
    Build.build(root, out)
    # Back-date the outputs so a rewrite would show.
    for f <- Path.wildcard(Path.join(out, "{pages,reports}/*.html")),
        do: File.touch!(f, {{2020, 1, 1}, {0, 0, 0}})

    File.write!(Path.join(root, "glossary.md"), "# Glossary\n\nChanged.\n")

    assert %{rendered: 1, removed: 0} = Build.build(root, out)
    assert File.read!(Path.join(out, "pages/glossary.html")) =~ "Changed."
    assert mtime(out, "pages/glossary.html") > mtime(out, "pages/why-elixir.html")
    assert mtime(out, "reports/2026-01-01-alpha.html") == mtime(out, "pages/why-elixir.html")
  end

  test "adding or removing a report renders everything again (links) and drops stale files",
       %{root: root, out: out} do
    Build.build(root, out)
    File.write!(Path.join(root, "test-reports/2026-01-03-gamma.md"), "# Gamma\n\nG.\n")
    assert %{rendered: n, removed: 0} = Build.build(root, out)
    assert n == length(Pages.all()) + 3 + 1

    File.rm!(Path.join(root, "test-reports/2026-01-03-gamma.md"))
    assert %{removed: 1} = Build.build(root, out)
    refute File.exists?(Path.join(out, "reports/2026-01-03-gamma.html"))
  end

  test "the document module holds the allowlist, not the documents" do
    beam = :code.which(BezgelorPortalWeb.CommunityDocs)
    assert File.stat!(beam).size < 1_000_000
  end
end
