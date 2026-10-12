defmodule BezgelorWorld.Rewards.Login do
  @moduledoc """
  What the reward systems tell the client when the player is added to a map: the reward
  tracks and the daily login state (counting today's login day). Called from
  `BezgelorWorld.Account.Login.after_player_create/1`.

  The track list needs only reads, but the daily login counts the day (a write), so a failure
  in either is logged and skipped rather than failing the world entry.
  """

  alias BezgelorWorld.Rewards.{DailyLogin, Tracks}

  require Logger

  @doc "Packets sent after ServerPlayerCreate: the reward tracks and the daily login update."
  @spec packets(map()) :: [struct()]
  def packets(%{id: character_id, account_id: account_id}) when is_integer(character_id) and is_integer(account_id) do
    ctx = %{account_id: account_id, character_id: character_id}

    safely("reward tracks", fn -> [Tracks.login_packet(ctx)] end) ++
      safely("daily login", fn -> [DailyLogin.world_entry(account_id, character_id)] end)
  end

  def packets(_character), do: []

  defp safely(what, fun) do
    fun.()
  rescue
    error ->
      Logger.error("[Rewards] #{what} at world entry failed: #{Exception.message(error)}")
      []
  end
end
