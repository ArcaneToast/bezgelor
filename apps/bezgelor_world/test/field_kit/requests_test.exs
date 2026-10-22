defmodule BezgelorWorld.FieldKit.RequestsTest do
  @moduledoc """
  The Field Kit's typed requests (BezgelorWorld.FieldKit.Requests) outside the world: what each
  request answers, the permission refusals (written to the admin audit log like a typed command's)
  and malformed arguments. The in-world actions (quest setup, teleports) are in
  test/e2e/field_kit_session_test.exs.
  """
  use BezgelorDb.DataCase, async: false
  @moduletag no_client_data: :database

  alias BezgelorDb.{Authorization, BugReports}
  alias BezgelorDb.Authorization.Sync
  alias BezgelorWorld.FieldKit.{Protocol, Requests}

  setup do
    ExUnit.CaptureIO.capture_io(fn -> Sync.run() end)
    previous = Application.get_env(:bezgelor_world, :bug_reports)
    Application.put_env(:bezgelor_world, :bug_reports, min_gap_s: 60, max_per_hour: 20)
    on_exit(fn -> Application.put_env(:bezgelor_world, :bug_reports, previous || []) end)

    {account, character} = account_with_character()

    # Outside the world: no world, no entity.
    state = %{
      session_data: %{
        account_id: account.id,
        character_id: character.id,
        character_name: character.name
      }
    }

    {:ok, account: account, character: character, state: state}
  end

  defp role(account, name) do
    {:ok, _} = Authorization.assign_role(account, Authorization.get_role_by_name(name))
  end

  # Send one request; the decoded reply (and the step pushes before it).
  defp ask(state, op, args) do
    {messages, packets, state} = Requests.handle(%{v: 1, id: 11, op: op, args: args}, state)
    decoded = Enum.map(messages, &Jason.decode!/1)
    {List.last(decoded), Enum.drop(decoded, -1), packets, state}
  end

  defp reply(state, op, args \\ %{}), do: state |> ask(op, args) |> elem(0)

  describe "hello" do
    test "a player is offered the bug tools only", %{state: state} do
      %{"ok" => true, "re" => 11, "data" => data} = reply(state, "hello", %{"version" => "1.0.0"})

      assert data["protocol"] == 1 and data["versions"] == Protocol.versions()
      assert data["gm"] == false
      assert data["ops"]["bug.submit"] and data["ops"]["bug.status"] and data["ops"]["why"]
      refute data["ops"]["quest.setup"] or data["ops"]["tp.npc"] or data["ops"]["character.level"]
      assert Enum.map(data["bug"]["areas"], & &1["id"]) |> Enum.member?("quest")
      assert data["bug"]["max_description"] == 500
    end

    test "a Game Master is offered the tester tools their role allows", %{
      account: account,
      state: state
    } do
      role(account, "Game Master")
      %{"data" => data} = reply(state, "hello")

      assert data["gm"] == true
      assert data["ops"]["quest.setup"] and data["ops"]["tp.npc"] and data["ops"]["death.revive"]
      # Killing a target for its loot is a world-tier power (loot.pinata): not a Game Master's.
      refute data["ops"]["target.kill"]
    end
  end

  describe "permission refusals" do
    test "a player may not run tester requests; each refusal is audited as a typed one", %{
      account: account,
      state: state
    } do
      for {op, args, key} <- [
            {"quest.action", %{"quest_id" => 3480, "action" => "add"}, "quests.modify"},
            {"quest.setup", %{"quest_id" => 3480, "add" => true}, "quests.modify"},
            {"tp.npc", %{"creature_id" => 12}, "characters.teleport"},
            {"tp.next", %{}, "characters.teleport"},
            {"character.level", %{"level" => 10}, "characters.modify_level"},
            {"death.revive", %{}, "characters.revive"},
            {"target.kill", %{}, "loot.pinata"}
          ] do
        assert %{"ok" => false, "error" => %{"code" => "forbidden", "permission" => ^key}} =
                 reply(state, op, args)
      end

      entries = Authorization.list_audit_log(admin_id: account.id)
      assert length(entries) == 7

      assert Enum.all?(
               entries,
               &(&1.details["outcome"] == "denied" and &1.details["via"] == "field_kit")
             )

      assert Enum.any?(entries, &(&1.details["command"] == "quest add 3480"))
    end

    test "every step of a quest setup needs its own command's permission", %{
      account: account,
      state: state
    } do
      # Quests may be changed, but not teleports or levels.
      {:ok, custom} =
        Authorization.create_role(%{
          name: "Quest fixer #{System.unique_integer([:positive])}",
          description: "test"
        })

      quests = Authorization.get_permission_by_key("quests.modify")
      {:ok, _} = Authorization.set_role_permissions(custom, [quests.id])
      {:ok, _} = Authorization.assign_role(account, custom)

      assert %{"error" => %{"code" => "forbidden", "permission" => "characters.teleport"}} =
               reply(state, "quest.setup", %{
                 "quest_id" => 3480,
                 "add" => true,
                 "travel" => "giver"
               })

      assert %{"error" => %{"code" => "forbidden", "permission" => "characters.modify_level"}} =
               reply(state, "quest.setup", %{"quest_id" => 3480, "level" => "min"})

      # The quest steps alone may run (and are refused only because this character is not in the world).
      assert %{
               "ok" => false,
               "error" => %{
                 "code" => "failed",
                 "steps" => [%{"step" => "add", "status" => "failed"}]
               }
             } =
               reply(state, "quest.setup", %{"quest_id" => 3480, "add" => true})
    end
  end

  describe "outside the world" do
    test "tester actions say so", %{account: account, state: state} do
      role(account, "Game Master")

      for {op, args} <- [
            {"quest.action", %{"quest_id" => 3480, "action" => "reset"}},
            {"quest.list", %{}},
            {"character.level", %{"level" => 6}},
            {"death.revive", %{}}
          ] do
        assert %{"ok" => false, "error" => %{"code" => "not_in_world"}} = reply(state, op, args)
      end
    end
  end

  describe "malformed requests" do
    test "missing or wrong arguments are bad requests, with nothing run", %{
      account: account,
      state: state
    } do
      role(account, "Game Master")

      for {op, args} <- [
            {"quest.action", %{"action" => "add"}},
            {"quest.action", %{"quest_id" => "3480", "action" => "add"}},
            {"quest.action", %{"quest_id" => 3480, "action" => "explode"}},
            {"quest.setup", %{"quest_id" => 3480}},
            {"quest.setup", %{"quest_id" => 3480, "level" => 99}},
            {"quest.setup", %{"quest_id" => 3480, "add" => "yes"}},
            {"quest.setup", %{"quest_id" => 3480, "travel" => "moon"}},
            {"tp.npc", %{"creature_id" => -4}},
            {"character.level", %{"level" => 0}},
            {"character.xp", %{}},
            {"why", %{"about" => 12}},
            {"bug.submit", %{"area" => "space", "description" => "x"}},
            {"bug.submit", %{"area" => "quest", "issue" => "boring", "description" => "x"}}
          ] do
        assert %{"ok" => false, "error" => %{"code" => "bad_request"}} = reply(state, op, args),
               "#{op} #{inspect(args)}"
      end

      assert [] = Authorization.list_audit_log(admin_id: account.id)
    end

    test "an unknown op lists the ops this server answers", %{state: state} do
      assert %{"ok" => false, "error" => %{"code" => "unknown_op", "ops" => ops}} =
               reply(state, "make.coffee")

      assert "quest.setup" in ops and "bug.submit" in ops
    end
  end

  describe "bug reports" do
    test "a report is filed like /c bug's, with the field kit as its source", %{
      character: character,
      state: state
    } do
      assert %{
               "ok" => true,
               "data" => %{"report_id" => id, "status" => "received"},
               "lines" => [thanks | _]
             } =
               reply(state, "bug.submit", %{
                 "area" => "quest",
                 "issue" => "didnt_count",
                 "description" => "The crates did not count.",
                 "ability_id" => 0
               })

      assert thanks =~ "number #{id}"
      report = BugReports.get(id)

      assert report.source == "field_kit" and report.area == "quest" and
               report.issue == "didnt_count"

      assert report.character_id == character.id and
               report.description == "The crates did not count."

      # The same rate limit as every other door.
      assert %{"ok" => false, "error" => %{"code" => "rate_limited", "retry_after" => wait}} =
               reply(state, "bug.submit", %{"area" => "other", "description" => "again"})

      assert wait > 0

      assert %{"ok" => true, "data" => %{"reports" => [%{"id" => ^id, "status" => "received"}]}} =
               reply(state, "bug.status")
    end

    test "an empty or too long report is refused", %{state: state} do
      assert %{"error" => %{"code" => "bad_request"}} =
               reply(state, "bug.submit", %{"area" => "other", "description" => "  "})

      assert %{"error" => %{"code" => "too_long", "max" => 500}} =
               reply(state, "bug.submit", %{
                 "area" => "other",
                 "description" => String.duplicate("a", 501)
               })
    end

    test "the wizard's lists are what /c bug offers", %{state: state} do
      assert %{"ok" => true, "data" => %{"quests" => [], "abilities" => [], "target" => nil}} =
               reply(state, "bug.context")
    end
  end
end
