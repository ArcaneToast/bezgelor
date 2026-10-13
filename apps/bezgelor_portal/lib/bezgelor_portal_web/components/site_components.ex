defmodule BezgelorPortalWeb.SiteComponents do
  @moduledoc """
  Pieces shared by the public pages: the live server status, the "what works
  today" box, per-feature status lines, news posts and the draft banner of the
  legal pages.
  """
  use Phoenix.Component

  alias BezgelorPortalWeb.{Community, News, ServerStatus}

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
        <span class="w-3 h-3 rounded-full bg-[var(--gaming-green)] animate-pulse" aria-hidden="true"></span>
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

  @doc """
  The box at the top of the features, download and home pages: what has been
  tested today. Keep it in step with the Workshop's fidelity map.
  """
  attr :class, :string, default: ""

  def status_box(assigns) do
    ~H"""
    <aside id="status-box" class={["card-gaming p-5 text-left", @class]} aria-labelledby="status-box-title">
      <h2 id="status-box-title" class="text-lg font-bold text-[var(--gaming-cyan)] mb-2">What works today</h2>
      <p class="text-white/70 text-sm">
        The Exile levelling route from level 3 to about 15 has been played start to finish by test
        characters. Class abilities are built to level 15. Dominion starts, zones above level 15,
        Farside and the level-50 zones are not tested or not built. Vendor stock and drops are designed
        by us, not taken from retail.
        <a href="/community/docs/fidelity-map" class="text-[var(--gaming-cyan)] underline">Fidelity map →</a>
      </p>
    </aside>
    """
  end

  @doc """
  A "Status: Level N" line for a feature page, with what the level covers.
  The levels are those of the fidelity map: 0 not built, 1 playable, 2
  faithful, 3 checked against retail evidence.
  """
  attr :level, :string, required: true
  attr :class, :string, default: "mt-4"
  slot :inner_block, required: true

  def feature_status(assigns) do
    ~H"""
    <p class={["feature-status text-sm text-white/60", @class]}>
      <strong class="text-white/80">Status: Level {@level}.</strong>
      {render_slot(@inner_block)}
      <a href="/community/docs/fidelity-map" class="text-[var(--gaming-cyan)] underline">Fidelity map →</a>
    </p>
    """
  end

  @doc "The paragraphs of a news post."
  attr :post, :map, required: true
  attr :class, :string, default: "text-white/70 mb-4"

  def news_body(assigns) do
    ~H"""
    <p :for={parts <- @post.paragraphs} class={@class}>
      <%= for part <- parts do %>
        <%= case part do %>
          <% {:code, text} -> %>
            <code>{text}</code>
          <% {:link, href, text} -> %>
            <a href={href} class="text-[var(--gaming-cyan)] underline">{text}</a>
          <% text -> %>
            {text}
        <% end %>
      <% end %>
    </p>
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
  `a GitHub issue` (and, with `bug`, `!bug` in the game) while it is not. Reads
  `BezgelorPortalWeb.Community`.
  """
  attr :class, :string, default: "underline"
  attr :bug, :boolean, default: true, doc: "mention the in-game !bug command when there is no Discord"

  def contact_links(assigns) do
    ~H"""
    <%= if url = Community.discord_url() do %>
      <a href={url} class={@class} target="_blank" rel="noopener">Discord</a>
      or a <a href={Community.issues_url()} class={@class} rel="noopener">GitHub issue</a>
    <% else %>
      a <a href={Community.issues_url()} class={@class} rel="noopener">GitHub issue</a><%= if @bug do %>, or <code>!bug</code> in the game<% end %>
    <% end %>
    """
  end

  @doc """
  The banner on the privacy policy and terms: both are drafts until they have
  been reviewed.
  """
  def draft_banner(assigns) do
    ~H"""
    <div id="draft-banner" class="card-gaming p-4 mb-6 border border-[var(--gaming-orange)]/60" role="note">
      <p class="text-[var(--gaming-orange)] font-bold">Draft, pending legal review</p>
      <p class="text-white/70 text-sm mt-1">
        This text describes what the server does today, in plain words. It has not been reviewed by a
        lawyer and may change before the public realm opens. If something here worries you, ask via
        <.contact_links bug={false} />.
      </p>
    </div>
    """
  end

  @doc "Players-online text for a status (used by tests and the navbar)."
  def players_label(n), do: ServerStatus.players_label(n)
end
