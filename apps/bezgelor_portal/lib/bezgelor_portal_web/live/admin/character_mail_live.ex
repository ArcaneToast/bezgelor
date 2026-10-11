defmodule BezgelorPortalWeb.Admin.CharacterMailLive do
  @moduledoc """
  A character's mailbox for admins (`characters.view_mail`): every mail they
  hold, including mail still in transit and expired mail not yet swept, with
  its text, sender, credits, COD and attachments. Read-only except for
  delete (`mail.delete`): deleting works on mail with contents too, writes an
  `admin_deleted` row in the mail log with the attachments and credits as they
  were (so they can be sent again), and an entry in the admin audit log.
  """
  use BezgelorPortalWeb, :live_view

  alias BezgelorDb.{Authorization, Characters}
  alias BezgelorPortal.MailView
  alias BezgelorWorld.Mail.Admin

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    admin = socket.assigns.current_account
    permissions = Authorization.get_account_permissions(admin) |> Enum.map(& &1.key)

    with true <- "characters.view_mail" in permissions,
         {character_id, ""} <- Integer.parse(id),
         %{} = character <- Characters.get_character_for_admin(character_id) do
      {:ok,
       socket
       |> assign(
         page_title: "Mailbox: #{character.name}",
         character: character,
         permissions: permissions,
         now: DateTime.utc_now()
       )
       |> load(), layout: {BezgelorPortalWeb.Layouts, :admin}}
    else
      false ->
        {:ok,
         socket
         |> put_flash(:error, "You need the characters.view_mail permission.")
         |> push_navigate(to: ~p"/admin/characters"), layout: {BezgelorPortalWeb.Layouts, :admin}}

      _ ->
        {:ok,
         socket
         |> put_flash(:error, "Character not found")
         |> push_navigate(to: ~p"/admin/characters"), layout: {BezgelorPortalWeb.Layouts, :admin}}
    end
  end

  defp load(socket) do
    assign(socket, mails: Admin.mailbox(socket.assigns.character.id), now: DateTime.utc_now())
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="space-y-6">
      <div>
        <.link
          navigate={~p"/admin/characters/#{@character.id}"}
          class="text-sm text-base-content/70 hover:text-primary flex items-center gap-1"
        >
          <.icon name="hero-arrow-left" class="size-4" /> Back to {@character.name}
        </.link>
        <h1 class="text-2xl font-bold mt-2">Mailbox of {@character.name}</h1>
        <p class="text-base-content/70">
          {length(@mails)} mail(s), newest first. Read-only; deleting is logged.
          <.link
            navigate={~p"/admin/mail?tab=compose&to=#{@character.name}"}
            class="link link-primary ml-2"
          >
            Send them mail
          </.link>
        </p>
      </div>

      <div :if={@mails == []} class="card bg-base-100 shadow">
        <div class="card-body text-base-content/50">No mail.</div>
      </div>

      <div :for={m <- @mails} class="card bg-base-100 shadow" id={"mail-#{m.id}"}>
        <div class="card-body py-4">
          <div class="flex flex-wrap items-center gap-2">
            <span class="font-semibold">{m.subject}</span>
            <span class="text-sm text-base-content/70">from {MailView.sender_label(m)}</span>
            <span class={status_class(MailView.status(m, @now))}>{MailView.status(m, @now)}</span>
            <span :if={read?(m)} class="badge badge-ghost badge-sm">read</span>
            <span :if={m.is_cash_on_delivery} class="badge badge-warning badge-sm">COD</span>
            <span class="text-xs text-base-content/50 ml-auto">
              sent {MailView.format_time(m.create_time)} &bull; arrives {MailView.format_time(
                m.deliver_at
              )} &bull; expires in {MailView.expires_in(m, @now)}
            </span>
          </div>

          <p class="whitespace-pre-wrap text-sm mt-1">{m.message}</p>

          <div class="flex flex-wrap gap-x-6 gap-y-1 text-sm mt-2">
            <div :if={m.currency_amount > 0}>
              <span class="text-base-content/70">
                {if m.is_cash_on_delivery, do: "Cash on delivery:", else: "Credits:"}
              </span>
              {MailView.format_credits(m.currency_amount)}
              <span :if={m.has_paid_or_collected_currency} class="text-base-content/50">(done)</span>
            </div>
            <div :if={m.attachments != []}>
              <span class="text-base-content/70">Attachments:</span>
              {MailView.attachments_label(m.attachments)}
            </div>
          </div>

          <div class="card-actions justify-end">
            <button
              :if={"mail.delete" in @permissions}
              type="button"
              class="btn btn-error btn-outline btn-xs"
              phx-click="delete"
              phx-value-id={m.id}
              data-confirm="Delete this mail? Its attachments and credits are removed from the game (the mail log keeps them)."
            >
              <.icon name="hero-trash" class="size-4" /> Delete
            </button>
          </div>
        </div>
      </div>
    </div>
    """
  end

  defp status_class(:delivered), do: "badge badge-success badge-sm"
  defp status_class(:pending), do: "badge badge-info badge-sm"
  defp status_class(:expired), do: "badge badge-error badge-sm"

  defp read?(m), do: Bitwise.band(m.flags, 0x02) != 0

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    admin = socket.assigns.current_account

    with true <- "mail.delete" in socket.assigns.permissions,
         {mail_id, ""} <- Integer.parse(id),
         %{recipient_id: rid} when rid == socket.assigns.character.id <-
           Enum.find(socket.assigns.mails, &(&1.id == mail_id)),
         {:ok, mail} <- Admin.delete_mail(mail_id, admin.id, "deleted from the mailbox viewer") do
      Authorization.log_action(admin, "mail.delete", "character", mail.recipient_id, %{
        mail_id: mail.id,
        subject: mail.subject,
        sender: MailView.sender_label(mail),
        credits: mail.currency_amount,
        items: Enum.map(mail.attachments, &[&1.item_id, &1.quantity])
      })

      {:noreply, socket |> put_flash(:info, "Mail deleted") |> load()}
    else
      _ -> {:noreply, put_flash(socket, :error, "Could not delete that mail.")}
    end
  end
end
