defmodule BezgelorDb.Repo.Migrations.CreateCharacterMail do
  @moduledoc """
  Mail as NexusForever stores it (`character_mail` and
  `character_mail_attachment`), plus the additions the port needs (see
  docs/research/2026-10-11-mail.md and docs/design/designed-values.md):

    * `character_mail`: NexusForever's columns, and `sender_name` (the name
      shown for system mail, a snapshot for player mail), `deliver_at` (when a
      timed delivery arrives) and `expires_at` (NexusForever has a TODO for
      expiry; nil means the mail never expires).
    * `character_mail_attachments`: NexusForever references an `item` row; here
      the attached item is stored on the attachment (a snapshot of the
      inventory row), so an item in the post belongs to nobody. `index` is the
      stable index the client names an attachment by.
    * `mail_log`: an append-only audit trail (who sent what to whom, with
      attachments, returns, COD payments, takes, expiry, admin deletes).
    * `mail_senders`: names for system mail (the client resolves a GM sender's
      identity to a name by asking the server).
    * `mail_templates`: reward templates for the admin portal.

  Replaces the invented `mails`/`mail_attachments` tables dropped by the F1
  cleanup. Reversible: `down/0` drops the tables.
  """
  use Ecto.Migration

  def change do
    create table(:character_mail) do
      add :recipient_id, references(:characters, on_delete: :delete_all), null: false
      # SenderType: 0 Player, 1 Creature, 2 GM, 4 CommodityAuction, 5 ItemAuction, 6 AccountItem
      add :sender_type, :smallint, null: false, default: 0
      # Player/GM: the sender's character id (GM: a mail_senders identity); else 0
      add :sender_id, :bigint, null: false, default: 0
      add :sender_name, :string
      add :subject, :text, null: false, default: ""
      add :message, :text, null: false, default: ""
      # LocalizedText ids; when set they replace subject / message on the client
      add :text_entry_subject, :integer, null: false, default: 0
      add :text_entry_message, :integer, null: false, default: 0
      add :creature_id, :integer, null: false, default: 0
      # NexusForever CurrencyType (1 = credits)
      add :currency_type, :smallint, null: false, default: 1
      add :currency_amount, :bigint, null: false, default: 0
      add :is_cash_on_delivery, :boolean, null: false, default: false
      add :has_paid_or_collected_currency, :boolean, null: false, default: false
      # MailFlag: 0x02 read, 0x04 saved, 0x08 not returnable, 0x20 no expiry, 0x40 gift
      add :flags, :smallint, null: false, default: 0
      # DeliverySpeed: 0 instant, 1 hour, 2 day
      add :delivery_time, :smallint, null: false, default: 0
      add :create_time, :utc_datetime_usec, null: false
      add :deliver_at, :utc_datetime_usec, null: false
      add :expires_at, :utc_datetime_usec
    end

    create index(:character_mail, [:recipient_id, :deliver_at])
    create index(:character_mail, [:deliver_at])

    create index(:character_mail, [:expires_at],
             where: "expires_at IS NOT NULL",
             name: :character_mail_expires_at_index
           )

    create table(:character_mail_attachments) do
      add :mail_id, references(:character_mail, on_delete: :delete_all), null: false
      add :index, :integer, null: false
      add :item_id, :integer, null: false
      add :quantity, :integer, null: false, default: 1
      add :max_stack, :integer, null: false, default: 1
      add :durability, :integer, null: false, default: 100
      add :max_durability, :integer, null: false, default: 100
      add :bound, :boolean, null: false, default: false
      add :charges, :integer
      add :random_seed, :bigint
      add :enchant_id, :integer
      add :gem_ids, {:array, :integer}, null: false, default: []
    end

    create unique_index(:character_mail_attachments, [:mail_id, :index])

    create table(:mail_log) do
      add :at, :utc_datetime_usec, null: false

      # sent, returned, cod_paid, credits_taken, attachment_taken, expired_deleted,
      # expired_returned, admin_sent, admin_deleted
      add :event, :string, null: false
      add :mail_id, :bigint
      add :sender_type, :smallint
      add :sender_id, :bigint
      add :sender_name, :string
      add :recipient_id, :bigint
      add :recipient_name, :string
      add :subject, :text
      add :message, :text
      add :credits, :bigint, null: false, default: 0
      add :cod, :bigint, null: false, default: 0
      # [%{"item_id" => .., "quantity" => ..}]
      add :attachments, {:array, :map}, null: false, default: []
      add :admin_account_id, references(:accounts, on_delete: :nilify_all)
      add :details, :map, null: false, default: %{}
    end

    create index(:mail_log, [:at])
    create index(:mail_log, [:mail_id])
    create index(:mail_log, [:recipient_id, :at])
    create index(:mail_log, [:sender_id, :at])
    create index(:mail_log, [:event])

    create table(:mail_senders) do
      add :name, :string, null: false
      timestamps(type: :utc_datetime)
    end

    create unique_index(:mail_senders, [:name])

    create table(:mail_templates) do
      add :name, :string, null: false
      add :sender_name, :string
      add :subject, :text, null: false, default: ""
      add :message, :text, null: false, default: ""
      add :credits, :bigint, null: false, default: 0
      # [%{"item_id" => .., "quantity" => ..}]
      add :attachments, {:array, :map}, null: false, default: []
      add :created_by_account_id, references(:accounts, on_delete: :nilify_all)
      timestamps(type: :utc_datetime)
    end

    create unique_index(:mail_templates, [:name])
  end
end
