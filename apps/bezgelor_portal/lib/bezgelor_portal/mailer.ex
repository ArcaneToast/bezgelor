defmodule BezgelorPortal.Mailer do
  @moduledoc """
  Email delivery module using Swoosh.

  ## Configuration

  In development, emails are stored locally and can be viewed at `/dev/mailbox`.

  In production mail goes through Resend (`Swoosh.Adapters.Resend`, config/prod.exs) with the API
  key from `RESEND_API_KEY` (config/runtime.exs). The sender is `noreply@bezgelor.com`
  (`BezgelorPortal.Notifier`), so bezgelor.com must be a verified domain in Resend.

  ## Usage

      import Swoosh.Email
      alias BezgelorPortal.Mailer

      email =
        new()
        |> to("user@example.com")
        |> from({"Bezgelor", "noreply@bezgelor.com"})
        |> subject("Welcome!")
        |> text_body("Hello!")

      Mailer.deliver(email)
  """

  use Swoosh.Mailer, otp_app: :bezgelor_portal
end
