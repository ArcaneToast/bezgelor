defmodule BezgelorPortalWeb.DuelComponents do
  @moduledoc """
  Duel history pieces shared by the admin Duels page, the admin character
  page and the player's character page (`BezgelorDb.Duels`).
  """
  use Phoenix.Component

  @doc "A character's record: wins, losses, cancelled."
  attr(:record, :map, required: true)

  def duel_record(assigns) do
    ~H"""
    <div class="stats shadow bg-base-200">
      <div class="stat">
        <div class="stat-title">Duels won</div>
        <div class="stat-value text-success" id="duel-wins">{@record.wins}</div>
      </div>
      <div class="stat">
        <div class="stat-title">Duels lost</div>
        <div class="stat-value text-error" id="duel-losses">{@record.losses}</div>
      </div>
      <div class="stat">
        <div class="stat-title">Cancelled</div>
        <div class="stat-value">{@record.cancelled}</div>
      </div>
    </div>
    """
  end

  @doc """
  Finished duels, newest first. `link_base` (e.g. "/admin/characters") links
  the names; nil shows plain names.
  """
  attr(:duels, :list, required: true)
  attr(:link_base, :string, default: nil)
  attr(:id, :string, default: "duel-history")

  def duel_history(assigns) do
    ~H"""
    <p :if={@duels == []} class="text-base-content/50">No duels yet</p>
    <div :if={@duels != []} class="overflow-x-auto">
      <table id={@id} class="table table-sm">
        <thead>
          <tr>
            <th>Ended</th>
            <th>Winner</th>
            <th>Loser</th>
            <th>Result</th>
            <th>Length</th>
          </tr>
        </thead>
        <tbody>
          <tr :for={d <- @duels}>
            <td class="whitespace-nowrap">{Calendar.strftime(d.ended_at, "%Y-%m-%d %H:%M")}</td>
            <%= if d.reason == "cancelled" do %>
              <td colspan="2">
                <.name id={d.challenger_id} name={d.challenger_name} link_base={@link_base} /> vs
                <.name id={d.opponent_id} name={d.opponent_name} link_base={@link_base} />
              </td>
            <% else %>
              <td><.name id={d.winner_id} name={name_of(d, d.winner_id)} link_base={@link_base} /></td>
              <td><.name id={d.loser_id} name={name_of(d, d.loser_id)} link_base={@link_base} /></td>
            <% end %>
            <td><span class={"badge badge-sm #{badge(d.reason)}"}>{result_text(d)}</span></td>
            <td>{div(d.duration_ms || 0, 1000)} s</td>
          </tr>
        </tbody>
      </table>
    </div>
    """
  end

  attr(:id, :integer, default: nil)
  attr(:name, :string, required: true)
  attr(:link_base, :string, default: nil)

  defp name(assigns) do
    ~H"""
    <a :if={@link_base && @id} href={"#{@link_base}/#{@id}"} class="link link-hover">{@name}</a>
    <span :if={!(@link_base && @id)}>{@name}</span>
    """
  end

  defp name_of(d, id) do
    cond do
      id != nil and id == d.challenger_id -> d.challenger_name
      id != nil and id == d.opponent_id -> d.opponent_name
      true -> "?"
    end
  end

  @doc "How a duel ended, in words."
  def result_text(%{reason: reason, cause: cause}) do
    case reason do
      "defeated" -> "Defeated"
      "left_area" -> "Left the area"
      "forfeit" -> "Forfeit"
      "forfeit_other" -> "Forfeit (#{cause})"
      "declined" -> "Declined"
      "cancelled" -> "Cancelled (#{cause})"
      other -> other
    end
  end

  defp badge("defeated"), do: "badge-success"
  defp badge("cancelled"), do: "badge-ghost"
  defp badge(_), do: "badge-warning"
end
