defmodule BezgelorWorld.Mail.Templates do
  @moduledoc """
  Reward and notice templates for the admin portal's system mail. These are the
  built-in ones; admins save their own (`BezgelorDb.Mail.create_template/1`).
  A template is `%{id, name, sender_name, subject, message, credits, attachments}`
  with attachments `[%{"item_id" => id, "quantity" => n}]`.

  Credits are in copper (100 copper = 1 silver, 100 silver = 1 gold). The
  amounts are designed starting points (docs/design/designed-values.md,
  "Mail"); items are left to the admin, as no item id is right for everyone.
  """

  @builtin [
    %{
      id: "builtin:welcome",
      name: "Welcome gift",
      sender_name: "Server",
      subject: "Welcome to the server",
      message:
        "Welcome, and thank you for joining us. Here is a little something to get you started. Enjoy the game!",
      credits: 100_000,
      attachments: []
    },
    %{
      id: "builtin:apology",
      name: "Apology for downtime",
      sender_name: "Game Master",
      subject: "Sorry for the interruption",
      message:
        "The server was unavailable for longer than planned. We are sorry for the trouble and hope this helps make up for it.",
      credits: 250_000,
      attachments: []
    },
    %{
      id: "builtin:item_replacement",
      name: "Lost item replacement",
      sender_name: "Game Master",
      subject: "Your item has been restored",
      message:
        "An item was lost because of a server problem. We have restored it; you will find it attached to this mail.",
      credits: 0,
      attachments: []
    },
    %{
      id: "builtin:event_reward",
      name: "Event reward",
      sender_name: "Event Master",
      subject: "Your event reward",
      message: "Thank you for taking part in the event. Here is your reward.",
      credits: 500_000,
      attachments: []
    },
    %{
      id: "builtin:bug_thanks",
      name: "Bug report thanks",
      sender_name: "Game Master",
      subject: "Thank you for your report",
      message:
        "Thank you for reporting a problem; it helped us fix it. Please accept this small reward.",
      credits: 50_000,
      attachments: []
    },
    %{
      id: "builtin:notice",
      name: "Account notice",
      sender_name: "Game Master",
      subject: "A notice about your account",
      message: "Please contact us if you have any questions about this notice.",
      credits: 0,
      attachments: []
    }
  ]

  @doc "The built-in templates."
  @spec builtin() :: [map()]
  def builtin, do: @builtin

  @doc "A built-in template by id (`\"builtin:welcome\"`), or nil."
  @spec get_builtin(String.t()) :: map() | nil
  def get_builtin(id), do: Enum.find(@builtin, &(&1.id == id))

  @doc "A saved template as the same map shape (`id` is `\"custom:<n>\"`)."
  @spec from_schema(struct()) :: map()
  def from_schema(template) do
    %{
      id: "custom:#{template.id}",
      name: template.name,
      sender_name: template.sender_name || "Server",
      subject: template.subject,
      message: template.message,
      credits: template.credits,
      attachments: template.attachments
    }
  end

  @doc "Built-in and saved templates, built-in first."
  @spec all() :: [map()]
  def all, do: @builtin ++ Enum.map(BezgelorDb.Mail.list_templates(), &from_schema/1)

  @doc "A template by id (built-in or saved), or nil."
  @spec get(String.t()) :: map() | nil
  def get("builtin:" <> _ = id), do: get_builtin(id)

  def get("custom:" <> n) do
    with {id, ""} <- Integer.parse(n), %{} = t <- BezgelorDb.Mail.get_template(id) do
      from_schema(t)
    else
      _ -> nil
    end
  end

  def get(_), do: nil
end
