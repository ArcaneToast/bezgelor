defmodule BezgelorPortal.MailViewTest do
  use ExUnit.Case, async: true
  @moduletag :no_client_data

  alias BezgelorDb.Schema.Mail
  alias BezgelorPortal.MailView

  describe "parse_attachments/1" do
    test "item id and count, one per line or comma separated" do
      assert {:ok, [{12_886, 3}, {1, 1}, {99, 20}]} =
               MailView.parse_attachments("12886 3\n1\n99 x 20")

      assert {:ok, [{5, 2}, {6, 7}]} = MailView.parse_attachments("5 2, 6 x7")
      assert {:ok, []} = MailView.parse_attachments("  \n\n")
    end

    test "garbage and zero counts are explained" do
      assert {:error, msg} = MailView.parse_attachments("sword")
      assert msg =~ "Cannot read the attachment line"
      assert {:error, "Attachment \"5 0\" has a count of 0."} = MailView.parse_attachments("5 0")
      assert {:error, _} = MailView.parse_attachments("1 2 3")
      assert {:error, _} = MailView.parse_attachments("-4 1")
    end

    test "attachments_text round-trips" do
      list = [%{"item_id" => 7, "quantity" => 2}, %{item_id: 8, quantity: 1}]

      assert {:ok, [{7, 2}, {8, 1}]} =
               list |> MailView.attachments_text() |> MailView.parse_attachments()
    end
  end

  test "format_credits: copper, silver, gold" do
    assert MailView.format_credits(0) == "-"
    assert MailView.format_credits(nil) == "-"
    assert MailView.format_credits(7) == "7c"
    assert MailView.format_credits(100) == "1s"
    assert MailView.format_credits(12_345) == "1g 23s 45c"
    assert MailView.format_credits(1_000_000) == "100g"
  end

  test "item_label names an item the tables know and numbers one they do not" do
    {:ok, _} = Application.ensure_all_started(:bezgelor_data)
    assert MailView.item_label(999_999_999) == "Item #999999999"
    assert MailView.item_label(12_886) =~ "#12886"
    assert MailView.attachments_label([]) == "-"

    assert MailView.attachments_label([%{"item_id" => 999_999_999, "quantity" => 3}]) ==
             "Item #999999999 x3"
  end

  test "status and time left" do
    now = ~U[2026-10-11 12:00:00.000000Z]
    base = %Mail{deliver_at: now, expires_at: DateTime.add(now, 30 * 86_400)}

    assert MailView.status(base, now) == :delivered
    assert MailView.status(%{base | deliver_at: DateTime.add(now, 60)}, now) == :pending
    assert MailView.status(%{base | expires_at: DateTime.add(now, -1)}, now) == :expired

    assert MailView.expires_in(base, now) == "30 days"

    assert MailView.expires_in(%{base | expires_at: DateTime.add(now, 5 * 3600)}, now) ==
             "5 hours"

    assert MailView.expires_in(%{base | expires_at: DateTime.add(now, 600)}, now) == "10 minutes"
    assert MailView.expires_in(%{base | expires_at: DateTime.add(now, -1)}, now) == "expired"
    assert MailView.expires_in(%{base | expires_at: nil}, now) == "never"
  end

  test "sender_label" do
    assert MailView.sender_label(%Mail{sender_type: 0, sender_name: "Robot"}) == "Robot"
    assert MailView.sender_label(%Mail{sender_type: 1, creature_id: 77}) == "NPC (creature 77)"

    assert MailView.sender_label(%Mail{sender_type: 0, sender_name: nil, sender_id: 9}) ==
             "Character #9"
  end

  test "parse_names" do
    assert MailView.parse_names("A, B\nC ,, \n") == ["A", "B", "C"]
  end
end
