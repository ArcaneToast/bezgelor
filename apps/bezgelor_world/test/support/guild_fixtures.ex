defmodule BezgelorWorld.GuildFixtures do
  @moduledoc """
  Guild state for the pure tests of `BezgelorWorld.Guild.Core`: characters,
  a guild map as `Guild.Store` builds it, and helpers to read the effects a
  core function returns.
  """

  alias BezgelorWorld.Guild.{Core, Permissions}

  @now ~U[2026-10-13 12:00:00.000000Z]

  def now, do: @now

  @doc "Facts about characters 1..n (Dominion, level 20, names Char1..)."
  def chars(n \\ 6) do
    for id <- 1..n, into: %{} do
      {id, %{name: "Char#{id}", sex: 0, class: 1, path: 0, level: 20, faction: 166, last_online: nil}}
    end
  end

  @doc "A guild map with the default ranks; `members` is `%{character_id => rank}`."
  def guild(id \\ 7, opts \\ []) do
    type = Keyword.get(opts, :type, 1)
    members = Keyword.get(opts, :members, %{1 => 0, 2 => 1, 3 => 9})

    ranks =
      Permissions.default_ranks(type, "Leader", "Council", "Member")
      |> Map.new(fn r ->
        {r.index,
         %{
           name: r.name,
           permissions: r.permissions,
           bank_permissions: r.bank_permissions,
           money_limit: r.money_withdrawal_limit,
           repair_limit: r.repair_limit
         }}
      end)

    %{
      id: id,
      type: type,
      name: Keyword.get(opts, :name, "Tank Commanders"),
      flags: Keyword.get(opts, :flags, 0),
      leader_id: members |> Enum.find_value(fn {cid, rank} -> if rank == 0, do: cid end),
      created_at: DateTime.add(@now, -86_400 * 3, :second),
      ranks: ranks,
      members:
        Map.new(members, fn {cid, rank} ->
          {cid, %{rank: rank, note: "", plot: -1, recruitment: 0, joined_at: @now, withdraw: nil}}
        end),
      motd: "",
      info: "",
      standard: %{background: 4, foreground: 5, scan_lines: 6},
      influence: Keyword.get(opts, :influence, 0),
      bonus_influence: 0,
      bonus_day: nil,
      money: 0,
      war_coins: 0,
      bank_tab_names: [],
      perks: Keyword.get(opts, :perks, %{}),
      achievements: Keyword.get(opts, :achievements, %{}),
      classification: 0,
      recruit_description: "",
      recruit_min_level: 0,
      recruit_demands: [],
      pvp: {0, 0, 0, 0},
      election: nil,
      last_vote_at: nil
    }
  end

  @doc "A core state with one guild (default members: 1 leader, 2 council, 3 member) and 6 characters."
  def state(opts \\ []) do
    guild = guild(Keyword.get(opts, :id, 7), opts)

    Core.new()
    |> Core.put_chars(Keyword.get(opts, :chars, chars()))
    |> Core.add_guild(guild)
  end

  @doc "The guild map after an operation."
  def guild_in(state, id \\ 7), do: Core.guild(state, id)

  @doc "Effects of one kind: `sent(effects, 2)` is the packets sent to character 2."
  def sent(effects, cid), do: for({:send, ^cid, packet} <- effects, do: packet)

  @doc "Packets broadcast to a guild."
  def broadcast(effects, gid \\ 7), do: for({:guild, ^gid, packet} <- effects, do: packet)

  @doc "The GuildResult atoms among packets."
  def results(packets) do
    for %BezgelorProtocol.Packets.World.Guild.Messages.Result{result: code} <- packets,
        do: BezgelorWorld.Guild.Result.atom(code)
  end

  @doc "Persistence operations of an effect list."
  def ops(effects), do: for({:persist, op} <- effects, do: op)

  @doc "Log events (`{:event, gid, attrs}`) of an effect list."
  def events(effects), do: for({:event, _gid, attrs} <- effects, do: attrs)
end
