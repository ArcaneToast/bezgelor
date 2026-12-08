defmodule BezgelorWorld.TestWorldGuard do
  @moduledoc """
  Boot check for a test world (Arboria; docs/design/test-world.md, "Guard rails"), the companion
  of `BezgelorWorld.InstanceGuard`. A test world is wiped at will and gives every account the
  Tester role, so it must never run against live's database or as live.

  The world server refuses to start when:

    * it is a handoff client (`HANDOFF_URL` set) but not marked disposable
      (`INSTANCE_DISPOSABLE=1`): every test world is disposable;
    * it is marked disposable and
      * is named production or has no instance name (`INSTANCE_NAME`),
      * runs the login or realm server (`START_AUTH`, `START_REALM`): that is live's job,
      * serves the handoff to test worlds (`HANDOFF_REALMS`): that is live,
      * or its database does not carry the disposable marker
        (`BezgelorDb.DatabaseIdentity.marked_disposable?/0`). Live's database never carries it, so
        a `DATABASE_URL` naming live's database stops the test world here, before it writes
        anything. A new test world's database is marked once after it is created
        (`BezgelorDb.Release.mark_disposable/0`).

  A second check runs later, against live itself: the handoff `hello` carries live's database
  fingerprint, and a test world with the same one keeps its world port closed
  (`BezgelorWorld.Handoff.Gate`). In test the boot check does nothing.
  """

  require Logger

  alias BezgelorCore.Realm
  alias BezgelorProtocol.Handoff

  @doc "Runs the check from the application config; raises when the server must not start."
  @spec enforce!() :: :ok
  def enforce! do
    env = Application.get_env(:bezgelor_world, :config_env, :prod)

    if env != :test do
      case check(facts()) do
        :ok -> :ok
        {:error, msg} -> raise "refusing to start: " <> msg
      end
    end

    :ok
  end

  @doc false
  @spec facts() :: map()
  def facts do
    %{
      disposable: Realm.disposable?(),
      label: Realm.label(),
      handoff_client: Handoff.client?(),
      handoff_serving: Handoff.serving?(),
      start_auth: Application.get_env(:bezgelor_auth, :start_server, true),
      start_realm: Application.get_env(:bezgelor_realm, :start_server, true),
      database_marked: &BezgelorDb.DatabaseIdentity.marked_disposable?/0,
      database: &BezgelorDb.DatabaseIdentity.name/0
    }
  end

  @doc """
  Decides from the node's facts: `:ok` or `{:error, message}`. `database_marked` and `database`
  are functions, read only when the node is disposable.
  """
  @spec check(map()) :: :ok | {:error, String.t()}
  def check(%{disposable: false, handoff_client: true}) do
    {:error,
     "this node is a test world (HANDOFF_URL is set) but is not marked disposable. Set " <>
       "INSTANCE_DISPOSABLE=1 in its environment; a test world's database is wiped at will."}
  end

  def check(%{disposable: false}), do: :ok

  def check(%{disposable: true} = f) do
    cond do
      f.label in [nil, "production"] ->
        {:error,
         "INSTANCE_DISPOSABLE=1 on an instance named #{inspect(f.label || "production")}. A " <>
           "disposable test world has its own INSTANCE_NAME (for example arboria)."}

      f.start_auth or f.start_realm ->
        {:error,
         "INSTANCE_DISPOSABLE=1 on a node that runs the login or realm server: that is live. " <>
           "A test world sets START_AUTH=off and START_REALM=off."}

      f.handoff_serving ->
        {:error,
         "INSTANCE_DISPOSABLE=1 on a node that serves the handoff to test worlds " <>
           "(HANDOFF_REALMS): that is live."}

      not marked?(f.database_marked) ->
        {:error,
         "INSTANCE_DISPOSABLE=1 but the database #{inspect(database(f.database))} is not marked " <>
           "disposable: DATABASE_URL may name live's database. Point it at the test world's own " <>
           "database; for a newly created one, run BezgelorDb.Release.mark_disposable() once."}

      true ->
        :ok
    end
  end

  # An unreadable marker counts as absent (fail closed).
  defp marked?(fun) do
    fun.()
  rescue
    _ -> false
  catch
    :exit, _ -> false
  end

  defp database(fun) do
    fun.()
  rescue
    _ -> "?"
  catch
    :exit, _ -> "?"
  end
end
