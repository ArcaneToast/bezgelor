defmodule BezgelorPortalWeb.ServerStatus do
  @moduledoc """
  The live server status for the website, from
  `BezgelorWorld.Portal.server_status/0`.

  The pages show what the world server reports and nothing more. When the
  world server cannot be reached the answer is `:unavailable`, which the pages
  show as "status unavailable"; it is never turned into "0 players online".
  """

  require Logger

  @type status :: %{
          online_players: non_neg_integer(),
          active_zones: non_neg_integer(),
          uptime_seconds: non_neg_integer()
        }

  @doc """
  The current status as `{:ok, status}`, or `:unavailable` when the world
  server does not answer. `fun` is the source (a test passes its own).
  """
  @spec fetch((-> map())) :: {:ok, status()} | :unavailable
  def fetch(fun \\ &BezgelorWorld.Portal.server_status/0) do
    case fun.() do
      %{online_players: n} = status when is_integer(n) -> {:ok, status}
      _ -> :unavailable
    end
  rescue
    error ->
      Logger.debug("[Portal] server status unavailable: #{Exception.message(error)}")
      :unavailable
  catch
    :exit, reason ->
      Logger.debug("[Portal] server status unavailable: #{inspect(reason)}")
      :unavailable
  end

  @doc "The status map for the navbar of the signed-in pages, or nil when unavailable."
  @spec navbar() :: status() | nil
  def navbar do
    case fetch() do
      {:ok, status} -> status
      :unavailable -> nil
    end
  end

  @doc "`1 player online` or `12 players online`."
  @spec players_label(non_neg_integer()) :: String.t()
  def players_label(1), do: "1 player online"
  def players_label(n), do: "#{n} players online"
end
