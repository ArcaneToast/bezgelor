defmodule BezgelorPortalWeb.CopyBlock do
  @moduledoc """
  A code block with a copy button, for commands a visitor types.

  The command is plain selectable text. The button is rendered hidden: `assets/js/app.js`
  (`initCopyButtons`) shows it and copies the text of the element named by `data-copy-target`, so
  without JavaScript the page shows the command and no button.
  """
  use Phoenix.Component

  attr :id, :string, required: true, doc: "id of the code element that holds the command"
  attr :command, :string, required: true

  def copy_block(assigns) do
    ~H"""
    <div class="flex items-start gap-2 rounded bg-black/40 p-3 mb-3">
      <pre class="overflow-x-auto text-sm text-[var(--gaming-cyan)] flex-1 m-0"><code id={@id}>{@command}</code></pre>
      <button
        type="button"
        hidden
        data-copy-target={"#" <> @id}
        aria-label="Copy command"
        title="Copy command"
        class="shrink-0 rounded border border-white/20 px-2 py-1 text-white/70 hover:text-white hover:border-white/50 focus:outline-none focus-visible:ring-2 focus-visible:ring-[var(--gaming-cyan)] data-[copied=true]:text-[var(--gaming-green)]"
      >
        <svg
          xmlns="http://www.w3.org/2000/svg"
          viewBox="0 0 24 24"
          width="18"
          height="18"
          fill="none"
          stroke="currentColor"
          stroke-width="2"
          stroke-linecap="round"
          stroke-linejoin="round"
          aria-hidden="true"
          class="inline-block align-middle"
        >
          <rect x="9" y="9" width="11" height="11" rx="2" ry="2" />
          <path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1" />
        </svg>
        <span data-copy-feedback aria-live="polite" class="ml-1 text-xs align-middle"></span>
      </button>
    </div>
    """
  end
end
