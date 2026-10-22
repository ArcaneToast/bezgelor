defmodule BezgelorWorld.NoticesTest do
  @moduledoc """
  Login notices in game (docs/design/login-notices.md): each active notice as a ServerRealmBroadcast
  to the connection, a window once per account per version, nothing after a logout.
  The connection here is the test process.
  """
  use BezgelorDb.DataCase, async: false
  @moduletag no_client_data: :database

  alias BezgelorDb.{Notices, Repo}
  alias BezgelorDb.Schema.Notice
  alias BezgelorProtocol.PacketReader
  alias BezgelorWorld.Notices, as: Delivery

  setup do
    Repo.delete_all(Notice)
    previous = Application.get_env(:bezgelor_world, :notices)
    Application.put_env(:bezgelor_world, :notices, enabled: true, delay_ms: 20)
    on_exit(fn -> Application.put_env(:bezgelor_world, :notices, previous || []) end)
    :ok
  end

  defp notice(attrs) do
    {:ok, n} = Notices.create(Map.merge(%{status: "published", body: ""}, attrs))
    n
  end

  # The broadcasts sent to this process, as {tier, text}.
  defp broadcasts(wait \\ 200) do
    receive do
      {:"$gen_cast", {:send_packet, :server_realm_broadcast, payload}} ->
        r = PacketReader.new(payload)
        {:ok, tier, r} = PacketReader.read_bits(r, 2)
        {:ok, text, _} = PacketReader.read_wide_string(r)
        [{tier, text} | broadcasts(50)]
    after
      wait -> []
    end
  end

  test "each active notice, in order: the window for a window notice at every login, chat lines for the rest" do
    notice(%{title: "Release 0.2", body: "New: adventures.", delivery: "window", position: 1})
    notice(%{title: "Found a bug? Type !bug in chat", position: 2})
    notice(%{title: "Draft", status: "draft"})

    Delivery.deliver(1, 2, self())
    assert broadcasts() == [{0, "Release 0.2\n\nNew: adventures."}, {2, "Found a bug? Type !bug in chat"}]

    # The next login: the window again (owner decision: every login while published).
    Delivery.deliver(1, 2, self())
    assert broadcasts() == [{0, "Release 0.2\n\nNew: adventures."}, {2, "Found a bug? Type !bug in chat"}]

    # Another account still gets the window.
    Delivery.deliver(9, 10, self())
    assert [{0, _}, {2, _}] = broadcasts()
  end

  test "editing a window notice's text shows the window again" do
    n = notice(%{title: "Release 0.2", delivery: "window"})
    Delivery.deliver(1, 2, self())
    assert [{0, _}] = broadcasts()

    {:ok, _} = Notices.update(n, %{body: "Now with notes."})
    Delivery.deliver(1, 2, self())
    assert broadcasts() == [{0, "Release 0.2\n\nNow with notes."}]
  end

  test "login sends after the delay; nothing when no notice is active" do
    Delivery.login(1, 2, self())
    assert broadcasts(300) == []

    notice(%{title: "Be excellent to each other"})
    Delivery.login(1, 2, self())
    assert broadcasts(300) == [{2, "Be excellent to each other"}]
  end

  test "a connection gone before the delay gets nothing, and the server keeps running" do
    notice(%{title: "Hello", delivery: "window"})
    pid = spawn(fn -> :ok end)
    ref = Process.monitor(pid)
    assert_receive {:DOWN, ^ref, _, _, _}

    Delivery.login(1, 2, pid)
    Process.sleep(100)
    assert Process.whereis(Delivery) |> Process.alive?()
    # The window was not recorded as seen.
    assert Notices.seen_versions(1, Enum.map(Notices.list(), & &1.id)) == %{}
  end

  test "switched off: login sends nothing" do
    Application.put_env(:bezgelor_world, :notices, enabled: false, delay_ms: 10)
    notice(%{title: "Hello"})
    Delivery.login(1, 2, self())
    assert broadcasts(200) == []
  end

  test "with the notices, one chat line when fixed bug reports wait for the player's check" do
    {account, character} = account_with_character()

    {:ok, report} =
      BezgelorDb.BugReports.create(%{
        account_id: account.id,
        character_id: character.id,
        source: "chat",
        area: "quest",
        description: "x",
        context: %{"quest" => %{"title" => "Hunting Nex"}}
      })

    # Fixed a day ago: before this server started, so the fix is in it.
    {:ok, _} =
      BezgelorDb.BugReports.update(report, %{
        status: "fixed",
        bead_id: "bz-n1",
        fixed_at: DateTime.add(DateTime.utc_now(), -86_400, :second)
      })

    Delivery.deliver(account.id, character.id, self())
    assert_receive {:"$gen_cast", {:send_packet, :server_chat, _payload}}, 500

    # An account with nothing to check gets no line.
    Delivery.deliver(account.id + 1_000_000, 2, self())
    refute_receive {:"$gen_cast", {:send_packet, :server_chat, _}}, 200
  end
end
