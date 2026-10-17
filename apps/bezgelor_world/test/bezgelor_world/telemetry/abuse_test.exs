defmodule BezgelorWorld.Telemetry.AbuseTest do
  @moduledoc "Gross abuse detectors on the event stream (F12)."
  use ExUnit.Case, async: false
  @moduletag :no_client_data

  alias Bezgelor.Events
  alias BezgelorWorld.Telemetry.{Abuse, Alerts}

  @settings [
    login_account: {3, 5},
    login_ip: {4, 5},
    connection_flood: {5, 1},
    character_churn: {2, 60},
    mail_volume: {3, 10},
    chat_volume: {4, 1}
  ]

  setup do
    Abuse.reset()
    Application.put_env(:bezgelor_world, :abuse, @settings)
    on_exit(fn -> Application.delete_env(:bezgelor_world, :abuse) end)
  end

  describe "evaluate/3 (pure)" do
    test "fires over the threshold within the window only" do
      now = 1000

      counts = [
        {{:login_account, 7, now}, 2},
        {{:login_account, 7, now - 2}, 2},
        # outside the 5-minute window
        {{:login_account, 7, now - 10}, 50},
        {{:login_account, 8, now}, 3},
        {{:chat_volume, 42, now}, 5}
      ]

      alerts = Abuse.evaluate(counts, @settings, now)
      ids = alerts |> Enum.map(& &1.id) |> Enum.sort()
      assert ids == Enum.sort([{:abuse_login_account, 7}, {:abuse_chat_volume, 42}])

      login = Enum.find(alerts, &(&1.rule == :abuse_login_account))
      assert login.value == 4 and login.threshold == 3
      assert login.subject == %{account_id: 7}
      assert login.message =~ "4 logins for account 7 in 5 min"
    end
  end

  describe "the stream handler" do
    test "login storms per account and per IP hash" do
      for _ <- 1..4,
          do: Events.emit(:session_login_failed, %{account_id: 501, reason: :bad_password, server: :auth, ip: "10.5.5.5"})

      Events.emit(:session_login, %{account_id: 502, server: :auth, ip: "10.5.5.5"})

      rules = Abuse.firing() |> Enum.map(& &1.rule)
      assert :abuse_login_account in rules
      assert :abuse_login_ip in rules
      ip = Enum.find(Abuse.firing(), &(&1.rule == :abuse_login_ip))
      assert ip.subject.ip_hash == Bezgelor.Events.Ip.hash("10.5.5.5")
      refute Enum.any?(Abuse.firing(), &(&1.id == {:abuse_login_account, 502}))
    end

    test "connection floods, character churn, mail and chat volume" do
      for _ <- 1..6, do: Events.emit(:session_connected, %{server: :world, ip: "10.6.6.6"})
      Events.emit(:character_created, %{account_id: 600, character_id: 1})
      Events.emit(:character_deleted, %{account_id: 600, character_id: 1})
      Events.emit(:character_created, %{account_id: 600, character_id: 2})
      for _ <- 1..4, do: Events.emit(:mail_sent, %{character_id: 61, kind: :player, mail_id: 1})
      # System mail does not count against the character.
      for _ <- 1..9, do: Events.emit(:mail_sent, %{character_id: 62, kind: :system, mail_id: 1})
      for _ <- 1..5, do: Events.emit(:chat_message, %{character_id: 63, channel: 4, length: 1})

      ids = Abuse.firing() |> Enum.map(& &1.id)
      assert {:abuse_connection_flood, Bezgelor.Events.Ip.hash("10.6.6.6")} in ids
      assert {:abuse_character_churn, 600} in ids
      assert {:abuse_mail_volume, 61} in ids
      refute {:abuse_mail_volume, 62} in ids
      assert {:abuse_chat_volume, 63} in ids
      assert [%{count: _} | _] = Abuse.top()
    end

    test "raise an F9 alert, on the stream, with the key as the actor" do
      import Bezgelor.Events.TestHelpers
      subscribe([:alert_raised])
      for _ <- 1..5, do: Events.emit(:chat_message, %{character_id: 777, channel: 4, length: 1})

      Alerts.check_now()
      assert Enum.any?(Alerts.active(), &(&1.rule == :abuse_chat_volume))
      assert_receive {:event, :alert_raised, %{rule: :abuse_chat_volume, character_id: 777}}

      Abuse.reset()
      Alerts.check_now()
      refute Enum.any?(Alerts.active(), &(&1.rule == :abuse_chat_volume))
    end
  end

  test "the stream's own health raises alerts on drops and lost rows (pure)" do
    prev = %{dropped: 1, failed: 0, pending: 0}
    assert Alerts.stream_alerts(nil, prev) == []
    assert Alerts.stream_alerts(prev, prev) == []
    assert [%{rule: :events_dropped, value: 4}] = Alerts.stream_alerts(prev, %{prev | dropped: 5})
    assert [%{rule: :events_lost, value: 2}] = Alerts.stream_alerts(prev, %{prev | failed: 2})
  end
end
