defmodule BezgelorPortalWeb.ActivityComponents do
  @moduledoc """
  Public event and challenge views shared by the admin and player character
  pages: medal counts, the character's recent events, its challenges.
  """
  use Phoenix.Component

  @tiers %{0 => "No medal", 1 => "Bronze", 2 => "Silver", 3 => "Gold"}

  @doc "A reward tier's name."
  def tier_name(tier), do: Map.get(@tiers, tier, "-")

  @doc "A public event's name."
  def event_name(id), do: BezgelorData.PublicEvents.name(id)

  @doc "A challenge's name."
  def challenge_name(id) do
    with {:ok, c} <- BezgelorData.get_challenge(id),
         {:ok, text} when is_binary(text) and text != "" <- BezgelorData.get_text(c.localizedTextIdName) do
      text
    else
      _ -> "Challenge #{id}"
    end
  end

  attr :medals, :map, required: true
  attr :events, :list, required: true
  attr :challenges, :list, required: true

  @doc "Medals, recent events and challenges of a character."
  def activities(assigns) do
    ~H"""
    <div class="space-y-6">
      <div class="stats shadow bg-base-200" id="event-medals">
        <div class="stat">
          <div class="stat-title">Public events completed</div>
          <div class="stat-value">{@medals.completed}</div>
        </div>
        <div class="stat">
          <div class="stat-title">Gold</div>
          <div class="stat-value text-warning">{@medals.gold}</div>
        </div>
        <div class="stat">
          <div class="stat-title">Silver</div>
          <div class="stat-value">{@medals.silver}</div>
        </div>
        <div class="stat">
          <div class="stat-title">Bronze</div>
          <div class="stat-value">{@medals.bronze}</div>
        </div>
      </div>

      <div>
        <h3 class="font-semibold mb-2">Recent public events</h3>
        <p :if={@events == []} class="text-base-content/50">No public events yet</p>
        <table :if={@events != []} id="character-events" class="table table-sm">
          <thead>
            <tr><th>Event</th><th>Result</th><th>Medal</th><th>Contribution</th><th>Finished</th></tr>
          </thead>
          <tbody>
            <tr :for={e <- @events}>
              <td>{event_name(e.event_id)} <span class="text-xs text-base-content/50">({e.event_id})</span></td>
              <td>{e.result}</td>
              <td>{if e.result == "success", do: tier_name(e.tier), else: "-"}</td>
              <td>{e.contribution}</td>
              <td class="text-xs">{Calendar.strftime(e.finished_at, "%Y-%m-%d %H:%M")}</td>
            </tr>
          </tbody>
        </table>
      </div>

      <div>
        <h3 class="font-semibold mb-2">Challenges</h3>
        <p :if={@challenges == []} class="text-base-content/50">No challenges unlocked yet</p>
        <table :if={@challenges != []} id="character-challenges" class="table table-sm">
          <thead>
            <tr><th>Challenge</th><th>Completed</th><th>Failed</th><th>Best</th><th>Points</th><th>Cooldown until</th></tr>
          </thead>
          <tbody>
            <tr :for={c <- @challenges}>
              <td>{challenge_name(c.challenge_id)} <span class="text-xs text-base-content/50">({c.challenge_id})</span></td>
              <td>{c.completion_count}</td>
              <td>{c.failure_count}</td>
              <td>{tier_name(c.best_tier)}</td>
              <td>{c.reward_points}</td>
              <td class="text-xs">
                {if c.cooldown_until && DateTime.compare(c.cooldown_until, DateTime.utc_now()) == :gt,
                  do: Calendar.strftime(c.cooldown_until, "%H:%M:%S"),
                  else: "-"}
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
    """
  end
end
