defmodule BezgelorPortalWeb.SiteComponents do
  @moduledoc """
  Pieces shared by the public pages: the live server status, the "what works
  today" box, per-feature status lines, news posts and the draft banner of the
  legal pages.
  """
  use Phoenix.Component

  alias BezgelorPortalWeb.{Community, News, ServerStatus}
  alias BezgelorPortalWeb.CommunityDocs.Markdown

  @doc """
  The server status line: what the world server reports, or "status
  unavailable" when it does not answer. Never a hard-coded count.
  """
  attr :status, :any, required: true, doc: "`{:ok, status}` or `:unavailable`"
  attr :class, :string, default: "mt-12"

  def server_status(%{status: {:ok, status}} = assigns) do
    assigns = assign(assigns, :players, status.online_players)

    ~H"""
    <div id="server-status" class={["flex items-center justify-center gap-4 text-sm", @class]}>
      <div class="flex items-center gap-2">
        <span class="w-3 h-3 rounded-full bg-[var(--gaming-green)] animate-pulse" aria-hidden="true">
        </span>
        <span class="text-white/70">Server online</span>
      </div>
      <span class="text-white/30" aria-hidden="true">|</span>
      <span class="text-white/70">
        <span class="text-[var(--gaming-cyan)] font-bold">{@players}</span>
        {if @players == 1, do: "player online", else: "players online"}
      </span>
    </div>
    """
  end

  def server_status(assigns) do
    ~H"""
    <div id="server-status" class={["flex items-center justify-center gap-4 text-sm", @class]}>
      <div class="flex items-center gap-2">
        <span class="w-3 h-3 rounded-full bg-white/30" aria-hidden="true"></span>
        <span class="text-white/70">Server status unavailable</span>
      </div>
    </div>
    """
  end

  @doc "The paragraphs of a news post."
  attr :post, :map, required: true
  attr :class, :string, default: "text-white/70 mb-4"

  def news_body(assigns) do
    # No whitespace between the parts of a paragraph: a space after a link or code
    # span would show before the punctuation that follows it ("name ;").
    ~H"""
    <p :for={parts <- @post.paragraphs} class={@class}><%= for part <- parts do %><%= case part do %><% {:code, text} -> %><code>{text}</code><% {:link, href, text} -> %><a href={href} class="text-[var(--gaming-cyan)] underline">{text}</a><% {:discord, text} -> %><%= if Community.discord?() do %><a href={Community.discord_url()} target="_blank" rel="noopener" class="text-[var(--gaming-cyan)] underline">{text}</a><% else %>{text}<% end %><% text -> %>{text}<% end %><% end %></p>
    """
  end

  @doc "The category badge of a news post."
  attr :post, :map, required: true

  def news_badge(assigns) do
    ~H"""
    <span class={["px-2 py-1 rounded", tone_class(@post.tone)]}>{@post.category}</span>
    """
  end

  @doc "A post's date as shown (for example `October 13, 2026`)."
  attr :post, :map, required: true

  def news_date(assigns) do
    ~H"""
    <time datetime={Date.to_iso8601(@post.date)}>{News.date_label(@post.date)}</time>
    """
  end

  defp tone_class(:magenta), do: "bg-[var(--gaming-magenta)]/20 text-[var(--gaming-magenta)]"
  defp tone_class(:cyan), do: "bg-[var(--gaming-cyan)]/20 text-[var(--gaming-cyan)]"
  defp tone_class(:orange), do: "bg-[var(--gaming-orange)]/20 text-[var(--gaming-orange)]"
  defp tone_class(_), do: "bg-white/10 text-white/70"

  @doc """
  Inline "where to ask" words: `Discord or a GitHub issue` while a Discord invite is set,
  `a GitHub issue` (and, with `bug`, `/c bug` in the game) while it is not. Reads
  `BezgelorPortalWeb.Community`.
  """
  attr :class, :string, default: "underline"

  attr :bug, :boolean,
    default: true,
    doc: "mention the in-game /c bug command when there is no Discord"

  def contact_links(assigns) do
    ~H"""
    <%= if url = Community.discord_url() do %>
      <a href={url} class={@class} target="_blank" rel="noopener">Discord</a>
      or a <a href={Community.issues_url()} class={@class} rel="noopener">GitHub issue</a>
    <% else %>
      a <a href={Community.issues_url()} class={@class} rel="noopener">GitHub issue</a>
      <%= if @bug do %>
        , or <.game_command>/c bug</.game_command> in the game
      <% end %>
    <% end %>
    """
  end

  @doc """
  A command typed in the game's chat box, inside a sentence: `<.game_command>/c bug</.game_command>`.
  It shows as a code pill with a chat icon and a dotted underline (`code.game-command` in app.css),
  so that it reads as something to type in the game, not a web path. The icon and the screen-reader
  text ("type in game chat") are CSS, so copying the command copies just the command. The Markdown
  documents get the same markup from `BezgelorPortalWeb.CommunityDocs.Markdown`.
  """
  slot :inner_block, required: true

  def game_command(assigns) do
    assigns = assign(assigns, :title, Markdown.game_command_title())

    ~H"""
    <code class="game-command" title={@title}>{render_slot(@inner_block)}</code>
    """
  end

  @doc """
  One line that explains the chat-command style: shown at the top of the pages where
  `game_command/1` and the Markdown commands first appear.
  """
  attr :class, :string, default: "text-white/60 text-sm"

  def game_command_legend(assigns) do
    ~H"""
    <p class={@class}>
      Commands that start with / and carry the chat icon, such as
      <.game_command>/c bug</.game_command>, are typed in the game's chat box.
    </p>
    """
  end

  @doc """
  The status label on a client platform: `:supported` (fully tested), `:in_testing`
  (works on the configurations listed; more reports wanted) or `:untested` (not yet run).
  """
  attr :status, :atom, required: true, values: [:supported, :in_testing, :untested]

  def platform_badge(assigns) do
    assigns = assign(assigns, :label, platform_badge_label(assigns.status))

    ~H"""
    <span
      class={[
        "ml-2 align-middle text-xs font-semibold uppercase tracking-wide px-2 py-1 rounded-full whitespace-nowrap",
        platform_badge_class(@status)
      ]}
      data-status={@status}
    >
      {@label}
    </span>
    """
  end

  @doc "The words on a platform badge, for `platform_badge/1` and the legend."
  def platform_badge_label(:supported), do: "Supported"
  def platform_badge_label(:in_testing), do: "In testing"
  def platform_badge_label(:untested), do: "Untested"

  defp platform_badge_class(:supported),
    do: "bg-[var(--gaming-green)]/20 text-[var(--gaming-green)]"

  defp platform_badge_class(:in_testing),
    do: "bg-[var(--gaming-cyan)]/20 text-[var(--gaming-cyan)]"

  defp platform_badge_class(:untested),
    do: "bg-[var(--gaming-orange)]/20 text-[var(--gaming-orange)]"

  @doc """
  The banner on the privacy policy and terms: both are drafts until they have
  been reviewed.
  """
  def draft_banner(assigns) do
    ~H"""
    <div
      id="draft-banner"
      class="card-gaming p-4 mb-6 border border-[var(--gaming-orange)]/60"
      role="note"
    >
      <p class="text-[var(--gaming-orange)] font-bold">Draft, pending legal review</p>
      <p class="text-white/70 text-sm mt-1">
        This text describes what the server does today, in plain words. It has not been reviewed by a
        lawyer and may change. If something here worries you, ask via
        <.contact_links bug={false} />.
      </p>
    </div>
    """
  end

  @doc "Players-online text for a status (used by tests and the navbar)."
  def players_label(n), do: ServerStatus.players_label(n)
end
