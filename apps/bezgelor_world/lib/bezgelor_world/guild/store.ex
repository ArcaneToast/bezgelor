defmodule BezgelorWorld.Guild.Store do
  @moduledoc """
  Between the database rows of `BezgelorDb.Guilds` and the guild maps
  `BezgelorWorld.Guild.Core` works on, and loading everything at start.
  """

  import Ecto.Query

  alias BezgelorDb.{Guilds, Repo}
  alias BezgelorDb.Schema.Character

  @doc "A guild map from a preloaded `Guild` row."
  @spec from_row(struct()) :: map()
  def from_row(row) do
    data = row.data || %BezgelorDb.Schema.GuildData{}

    %{
      id: row.id,
      type: row.type,
      name: row.name || row.original_name || "",
      flags: row.flags,
      leader_id: row.leader_id,
      created_at: row.inserted_at,
      ranks: Map.new(row.ranks, fn r -> {r.index, rank_from_row(r)} end),
      members: Map.new(row.members, fn m -> {m.character_id, member_from_row(m)} end),
      motd: data.motd,
      info: data.additional_info,
      standard: %{
        background: data.background_part_id,
        foreground: data.foreground_part_id,
        scan_lines: data.scan_lines_part_id
      },
      influence: data.influence,
      bonus_influence: data.bonus_influence,
      bonus_day: data.bonus_day,
      money: data.money,
      war_coins: data.war_coins,
      bank_tab_names: data.bank_tab_names,
      perks: Map.new(row.perks, fn p -> {p.perk_id, p.active_until} end),
      achievements:
        Map.new(row.achievements, fn a ->
          {a.achievement_id, %{data0: a.data0, data1: a.data1, completed_at: a.completed_at}}
        end),
      classification: data.classification,
      recruit_description: data.recruit_description,
      recruit_min_level: data.recruit_min_level,
      recruit_demands: data.recruit_demands,
      pvp: {data.pvp_wins, data.pvp_losses, data.pvp_draws, data.pvp_rating},
      election: nil,
      last_vote_at: nil
    }
  end

  defp rank_from_row(r) do
    %{
      name: r.name,
      permissions: r.permissions,
      bank_permissions: r.bank_permissions,
      money_limit: r.money_withdrawal_limit,
      repair_limit: r.repair_limit
    }
  end

  defp member_from_row(m) do
    %{
      rank: m.rank,
      note: m.note,
      plot: m.community_plot_reservation,
      recruitment: m.recruitment_availability,
      joined_at: m.joined_at,
      withdraw:
        if(m.withdraw_day,
          do: %{day: m.withdraw_day, money: m.money_withdrawn, tabs: m.tab_withdrawals, repair: m.repair_money},
          else: nil
        )
    }
  end

  @doc "The facts about characters the guilds show (name, sex, class, path, level, faction, last online)."
  @spec load_chars([integer()]) :: %{integer() => map()}
  def load_chars([]), do: %{}

  def load_chars(ids) do
    from(c in Character, where: c.id in ^ids)
    |> Repo.all()
    |> Map.new(fn c ->
      {c.id,
       %{
         name: c.name,
         sex: c.sex || 0,
         class: c.class || 1,
         path: c.active_path || 0,
         level: c.level || 1,
         faction: c.faction_id,
         last_online: to_datetime(c.last_online)
       }}
    end)
  end

  defp to_datetime(nil), do: nil
  defp to_datetime(%DateTime{} = dt), do: dt
  defp to_datetime(%NaiveDateTime{} = dt), do: DateTime.from_naive!(dt, "Etc/UTC")

  @doc """
  Everything at start: `{guilds, chars, affiliation}` for every living guild
  (`affiliation` is `%{character_id => guild_id}`).
  """
  @spec load() :: {[map()], %{integer() => map()}, %{integer() => integer()}}
  def load do
    guilds = Enum.map(Guilds.load_all(), &from_row/1)
    ids = guilds |> Enum.flat_map(&Map.keys(&1.members)) |> Enum.uniq()

    affiliation =
      if ids == [] do
        %{}
      else
        from(c in Character, where: c.id in ^ids and not is_nil(c.guild_affiliation), select: {c.id, c.guild_affiliation})
        |> Repo.all()
        |> Map.new()
      end

    {guilds, load_chars(ids), affiliation}
  end
end
