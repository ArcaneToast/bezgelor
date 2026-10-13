defmodule BezgelorPortalWeb.HelpHTML do
  @moduledoc """
  Pages rendered by HelpController: the guide index and a rendered guide.
  """
  use BezgelorPortalWeb, :html

  embed_templates "help_html/*"
end
