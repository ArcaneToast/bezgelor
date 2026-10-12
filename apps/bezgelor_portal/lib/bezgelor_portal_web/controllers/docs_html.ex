defmodule BezgelorPortalWeb.DocsHTML do
  @moduledoc """
  Pages rendered by DocsController: the community documents index, a rendered
  document and the test report index.
  """
  use BezgelorPortalWeb, :html

  embed_templates "docs_html/*"

  @doc "Styles for rendered Markdown (the site has no typography plugin)."
  def doc_styles(assigns) do
    ~H"""
    <style>
      .doc-prose { color: rgb(255 255 255 / 0.78); line-height: 1.7; }
      .doc-prose h1 { font-size: 2rem; font-weight: 700; color: #fff; margin: 0 0 1rem; }
      .doc-prose h2 { font-size: 1.5rem; font-weight: 700; color: #fff; margin: 2.5rem 0 0.75rem; }
      .doc-prose h3 { font-size: 1.2rem; font-weight: 700; color: var(--gaming-cyan); margin: 1.75rem 0 0.5rem; }
      .doc-prose p, .doc-prose ul, .doc-prose ol, .doc-prose pre { margin: 0 0 1rem; }
      .doc-prose ul { list-style: disc; padding-left: 1.5rem; }
      .doc-prose ol { list-style: decimal; padding-left: 1.5rem; }
      .doc-prose li { margin-bottom: 0.35rem; }
      .doc-prose a { color: var(--gaming-cyan); text-decoration: underline; }
      .doc-prose code { background: rgb(255 255 255 / 0.08); padding: 0.1rem 0.35rem; border-radius: 4px; font-size: 0.9em; }
      .doc-prose pre { background: rgb(0 0 0 / 0.4); padding: 1rem; border-radius: 6px; overflow-x: auto; }
      .doc-prose pre code { background: none; padding: 0; }
      .doc-prose table { display: block; overflow-x: auto; border-collapse: collapse; margin: 0 0 1.25rem; font-size: 0.9rem; }
      .doc-prose th, .doc-prose td { border: 1px solid rgb(255 255 255 / 0.15); padding: 0.4rem 0.6rem; text-align: left; vertical-align: top; }
      .doc-prose th { background: rgb(255 255 255 / 0.06); color: #fff; }
      .doc-prose blockquote { border-left: 3px solid var(--gaming-cyan); padding-left: 1rem; color: rgb(255 255 255 / 0.65); }
    </style>
    """
  end
end
