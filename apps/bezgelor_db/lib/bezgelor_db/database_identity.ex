defmodule BezgelorDb.DatabaseIdentity do
  @moduledoc """
  Which database this node is connected to, for the test world's guard rails
  (docs/design/test-world.md, "Guard rails"). A test world (Arboria) owns a disposable database
  that is wiped at will; it must never run against live's.

    * `marked_disposable?/0`: the database carries the disposable marker, a PostgreSQL comment on
      the database (`COMMENT ON DATABASE ... IS 'bezgelor:disposable'`), set once after the test
      world's database is created (`mark_disposable/0`, `BezgelorDb.Release.mark_disposable/0`).
      No table or column: live's schema is untouched, and live's database never carries it, so
      a test world whose `DATABASE_URL` names live's database refuses to start
      (`BezgelorWorld.TestWorldGuard`).
    * `fingerprint/0`: a short hash of the database name, the server's port and the server's
      start time. Live sends its own in the handoff `hello`; a test world whose fingerprint is
      the same is connected to live's database and keeps its world port closed
      (`BezgelorWorld.Handoff.Gate`). The name itself is not sent.
  """

  alias BezgelorDb.Repo

  @marker "bezgelor:disposable"

  @doc "The marker comment a disposable database carries."
  @spec marker() :: String.t()
  def marker, do: @marker

  @doc "The name of the database this node is connected to."
  @spec name() :: String.t()
  def name do
    %{rows: [[name]]} = Repo.query!("SELECT current_database()")
    name
  end

  @doc "Whether this node's database carries the disposable marker."
  @spec marked_disposable?() :: boolean()
  def marked_disposable? do
    %{rows: [[comment]]} =
      Repo.query!(
        "SELECT shobj_description(d.oid, 'pg_database') FROM pg_database d " <>
          "WHERE d.datname = current_database()"
      )

    comment == @marker
  end

  @doc """
  Marks this node's database disposable (a comment on the database; its owner may set it). Only
  for a test world's own database: run it once after creating that database.
  """
  @spec mark_disposable() :: :ok
  def mark_disposable do
    # COMMENT takes no parameters; the database name is quoted as an identifier.
    quoted = ~s(") <> String.replace(name(), ~s("), ~s("")) <> ~s(")
    Repo.query!("COMMENT ON DATABASE #{quoted} IS '#{@marker}'")
    :ok
  end

  @doc "A short hash identifying the database this node is connected to (see the moduledoc)."
  @spec fingerprint() :: String.t()
  def fingerprint do
    %{rows: [[name, port, started]]} =
      Repo.query!(
        "SELECT current_database(), coalesce(inet_server_port(), 0), " <>
          "pg_postmaster_start_time()::text"
      )

    :crypto.hash(:sha256, "#{name}|#{port}|#{started}")
    |> Base.encode16(case: :lower)
    |> binary_part(0, 32)
  end
end
