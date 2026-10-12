defmodule BezgelorDb.MarketLedger do
  @moduledoc """
  Test helper for the marketplace books: who holds every credit and every item.

  Credits are in a purse (`character_currencies.gold`), in an open row of the
  marketplace (a buy order's escrow, an auction's leading bid) or in a mail not
  yet collected; items are in a mail attachment or an open row. The tests add
  what the fees destroyed and compare the total with what they put in.
  """

  import Ecto.Query

  alias BezgelorDb.{Inventory, Marketplace, Repo}
  alias BezgelorDb.Schema.{CharacterCurrency, Mail, MailAttachment}
  alias BezgelorDb.DataCase

  @doc "A character with `gold` copper in their purse."
  def player(gold \\ 0) do
    account = DataCase.create_account("market")
    character = DataCase.create_character!(account.id)
    if gold > 0, do: {:ok, _} = Inventory.modify_currency(character.id, :gold, gold)
    character
  end

  @doc "A character's purse."
  def gold(character_id), do: Inventory.money(character_id) |> Map.get(1, 0)

  @doc "Every credit in the books: purses, open marketplace rows, uncollected mail."
  def credits do
    purses = Repo.one(from(c in CharacterCurrency, select: coalesce(sum(c.gold), 0))) |> to_int()

    mail =
      Repo.one(
        from(m in Mail,
          where: not m.has_paid_or_collected_currency and not m.is_cash_on_delivery,
          select: coalesce(sum(m.currency_amount), 0)
        )
      )
      |> to_int()

    purses + mail + Marketplace.holdings().credits
  end

  @doc "Units of an item in the books outside bags: open rows and mail attachments."
  def items(item_id) do
    attached =
      Repo.one(from(a in MailAttachment, where: a.item_id == ^item_id, select: coalesce(sum(a.quantity), 0))) |> to_int()

    attached + Map.get(Marketplace.holdings().items, item_id, 0)
  end

  @doc "A character's uncollected mail: `%{credits, items}`."
  def mailbox(character_id) do
    mails = Repo.all(from(m in Mail, where: m.recipient_id == ^character_id, preload: [:attachments]))

    %{
      credits: mails |> Enum.reject(& &1.has_paid_or_collected_currency) |> Enum.map(& &1.currency_amount) |> Enum.sum(),
      items: mails |> Enum.flat_map(& &1.attachments) |> Enum.map(& &1.quantity) |> Enum.sum(),
      mails: mails
    }
  end

  @doc "Collect every mail of a character into their purse (credits only; returns the credits and the item count)."
  def collect(character_id) do
    box = mailbox(character_id)

    for mail <- box.mails, not mail.has_paid_or_collected_currency, mail.currency_amount > 0 do
      {:ok, _} = BezgelorDb.Mail.adjust_credits(character_id, mail.currency_amount)
      Repo.update_all(from(m in Mail, where: m.id == ^mail.id), set: [has_paid_or_collected_currency: true])
    end

    {box.credits, box.items}
  end

  defp to_int(nil), do: 0
  defp to_int(%Decimal{} = d), do: Decimal.to_integer(d)
  defp to_int(n) when is_integer(n), do: n
end
