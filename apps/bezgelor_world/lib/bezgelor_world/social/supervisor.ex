defmodule BezgelorWorld.Social.Supervisor do
  @moduledoc """
  Supervises the social services. They depend on `Social.Presence` only through
  ETS and casts, so one crashing doesn't take the others down
  (`:one_for_one`); a restarted service finds its tables intact
  (`Social.Tables` is owned by the application) and rebuilds its state from
  the database or, for presence, from the table itself.
  """

  use Supervisor

  def start_link(opts \\ []), do: Supervisor.start_link(__MODULE__, opts, name: __MODULE__)

  @impl true
  def init(_opts) do
    children = [
      BezgelorWorld.Social.Presence,
      BezgelorWorld.Social.Moderation,
      BezgelorWorld.Social.Friends,
      BezgelorWorld.Social.Chat
    ]

    Supervisor.init(children, strategy: :one_for_one)
  end
end
