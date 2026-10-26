defmodule BezgelorPortalWeb.QaHTML do
  @moduledoc """
  Pages rendered by QaController: the list of test cases and one test case, with the pieces they
  share. A test case has its purpose, the character to use, the setup commands (each with a copy
  button and the reply to expect), numbered steps with a checkbox, the expected result, a result
  choice with notes, and what to attach on a failure. Ticks, results and notes stay in the
  browser (`initQa` in `assets/js/app.js`).
  """
  use BezgelorPortalWeb, :html

  alias BezgelorPortalWeb.CopyBlock
  alias BezgelorPortalWeb.QaCases
  alias BezgelorPortalWeb.SiteComponents

  embed_templates "qa_html/*"

  @unverified "unverified: needs the client"

  @doc "True when a list of inline segments says a step needs the client."
  def unverified?(segs), do: segs |> plain() |> String.downcase() |> String.contains?(@unverified)

  defp plain(segs), do: Enum.map_join(segs, & &1["v"])

  defp command?(code), do: Regex.match?(~r{^/(c|fk)(\s|$)}, code)

  @doc "The case index as JSON for the page's script (results report and summary)."
  def index_json, do: Jason.encode!(QaCases.index())

  @doc "A run of inline segments: text, `code` (a chat command gets the chat-command style) and bold."
  attr :segs, :list, required: true

  def inline(assigns) do
    ~H"""
    <.seg :for={s <- @segs} seg={s} />
    """
  end

  attr :seg, :map, required: true

  defp seg(%{seg: %{"t" => "code", "v" => v}} = assigns) do
    assigns = assign(assigns, :v, v)

    if command?(v),
      do: ~H"<SiteComponents.game_command>{@v}</SiteComponents.game_command>",
      else: ~H"<code>{@v}</code>"
  end

  defp seg(%{seg: %{"t" => "bold"}} = assigns),
    do: ~H|<strong>{@seg["v"]}</strong>|

  defp seg(%{seg: %{"v" => _}} = assigns), do: ~H|{@seg["v"]}|

  @doc "Paragraphs, lists and tables."
  attr :blocks, :list, required: true

  def blocks(assigns) do
    ~H"""
    <%= for b <- @blocks do %>
      <p :if={b["kind"] == "p"}><.inline segs={b["segs"]} /></p>
      <ul :if={b["kind"] == "list"} class="qa-list">
        <li :for={it <- b["items"]} class={unverified?(it["segs"]) && "qa-unverified"}>
          <.inline segs={it["segs"]} />
          <ul :if={it["children"] != []}>
            <li :for={c <- it["children"]}><.inline segs={c} /></li>
          </ul>
        </li>
      </ul>
      <div :if={b["kind"] == "table"} class="qa-table-wrap">
        <table class="qa-table">
          <thead>
            <tr><th :for={c <- b["head"]}><.inline segs={c} /></th></tr>
          </thead>
          <tbody>
            <tr :for={r <- b["rows"]}><td :for={c <- r}><.inline segs={c} /></td></tr>
          </tbody>
        </table>
      </div>
    <% end %>
    """
  end

  attr :key, :string, required: true
  attr :n, :integer, required: true

  defp tick(assigns) do
    ~H"""
    <label class="qa-tick">
      <input type="checkbox" data-key={@key} aria-label={"Done: item #{@n}"} />
      <span class="qa-box" aria-hidden="true"></span>
      <span class="qa-num">{@n}</span>
    </label>
    """
  end

  @doc "One test case."
  attr :qa_case, :map, required: true
  attr :link, :boolean, default: false, doc: "link the title to the page of this test case"

  def qa_case(assigns) do
    ~H"""
    <section
      id={"case-#{@qa_case["id"]}"}
      class="qa-case"
      data-case={@qa_case["id"]}
    >
      <h2 class="qa-title">
        <span class="qa-id">{@qa_case["id"]}</span>
        <a :if={@link} href={~p"/qa/#{@qa_case["id"]}"}>{@qa_case["title"]}</a>
        <span :if={!@link}>{@qa_case["title"]}</span>
        <span class="qa-status" data-status></span>
      </h2>
      <div :if={@qa_case["notes"] != []} class="qa-muted"><.blocks blocks={@qa_case["notes"]} /></div>

      <div class="qa-field">
        <h3>Purpose</h3>
        <.blocks blocks={@qa_case["purpose"]} />
      </div>
      <div class="qa-field">
        <h3>Character to use</h3>
        <.blocks blocks={@qa_case["character"]} />
      </div>

      <div class="qa-field">
        <h3>Setup commands</h3>
        <ol class="qa-items">
          <li :for={s <- @qa_case["setup"]} class="qa-item">
            <.tick key={"s#{s["n"]}"} n={s["n"]} />
            <div class="qa-body">
              <CopyBlock.copy_block
                :if={s["command"]}
                id={"qa-cmd-#{@qa_case["id"]}-#{s["n"]}"}
                command={s["command"]}
              />
              <div :if={!s["command"]}><.inline segs={s["text"]} /></div>
              <div :if={s["replies"] != []} class="qa-reply-label">Expected reply</div>
              <div :for={r <- s["replies"]} class={["qa-reply", unverified?(r) && "qa-unverified"]}>
                <.inline segs={r} />
              </div>
            </div>
          </li>
        </ol>
      </div>

      <div class="qa-field">
        <h3>Replication steps</h3>
        <div :if={@qa_case["variation"] != []} class="qa-muted"><.blocks blocks={@qa_case["variation"]} /></div>
        <%= for {g, gi} <- Enum.with_index(@qa_case["stepgroups"]) do %>
          <h4 :if={g["title"] != ""}>Steps: {g["title"]}</h4>
          <ol class="qa-items">
            <li :for={st <- g["steps"]} class={["qa-item", st["unverified"] && "qa-unverified"]}>
              <.tick key={"t#{gi}.#{st["n"]}"} n={st["n"]} />
              <div class="qa-body">
                <.inline segs={st["segs"]} />
                <span :if={st["unverified"]} class="qa-tag">needs the client</span>
              </div>
            </li>
          </ol>
          <div class="qa-expected">
            <h3>Expected</h3>
            <.blocks blocks={g["expected"]} />
          </div>
        <% end %>
      </div>

      <div class="qa-crit">
        <div>
          <h3>Pass</h3>
          <.blocks blocks={@qa_case["pass"]} />
        </div>
        <div>
          <h3>Fail</h3>
          <.blocks blocks={@qa_case["fail"]} />
        </div>
      </div>

      <div class="qa-field">
        <h3>Result</h3>
        <div class="qa-radios">
          <label :for={v <- ~w(PASS FAIL BLOCKED)} class={"qa-radio qa-#{String.downcase(v)}"}>
            <input type="radio" name={"res-#{@qa_case["id"]}"} value={v} />
            <span>{v}</span>
          </label>
        </div>
        <textarea
          data-notes
          rows="3"
          class="qa-notes"
          aria-label="Notes"
          placeholder="Notes: what you saw, the exact line, the window size"
        ></textarea>
      </div>

      <div class="qa-field">
        <h3>If it fails, attach</h3>
        <.blocks blocks={@qa_case["iffails"]} />
      </div>

      <div class="qa-actions">
        <button type="button" class="qa-button" data-reset>Reset this test case</button>
      </div>
    </section>
    """
  end

  @doc "The summary line, the results button and the contents bar shared by both pages."
  attr :href_prefix, :string, required: true, doc: "'#case-' on the list, '/qa/' on a single test case"

  def toolbar(assigns) do
    ~H"""
    <div id="qa-root" data-cases={index_json()}>
      <p id="qa-summary" class="qa-muted" aria-live="polite">
        Tick each step as you go, choose a result for each test case, then copy your results.
      </p>
      <div class="qa-bar">
        <button type="button" id="qa-copyall" class="qa-button qa-primary">Copy my results</button>
        <a :if={@href_prefix == "/qa/"} href={~p"/qa"} class="qa-button">All test cases</a>
      </div>
      <p id="qa-msg" role="status" class="qa-muted"></p>
      <textarea id="qa-report" class="qa-notes" readonly hidden aria-label="Your results" rows="12"></textarea>
      <nav class="qa-toc" aria-label="Test cases">
        <a :for={c <- QaCases.cases()} href={@href_prefix <> c["id"]} data-qa-toc={c["id"]}>
          <span class="qa-dot"></span>{c["id"]}
        </a>
      </nav>
    </div>
    """
  end
end
