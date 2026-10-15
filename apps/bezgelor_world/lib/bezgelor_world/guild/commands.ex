defmodule BezgelorWorld.Guild.Commands do
  @moduledoc """
  GM chat commands for guilds (not in NexusForever); they let the tester
  skip the registrar's level, fee and travel, and fill the bank and the
  influence the game would take hours to earn. Run by
  `BezgelorWorld.Handler.ClientChatHandler`; every command is a GM command.

      /c guild                              the player's guilds
      /c guild create <name>                a guild (no level, fee or registrar)
      /c guild circle <name>                a circle
      /c guild influence <n>                add (or take, negative) influence of my guild
      /c guild money <n>                    add (or take) credits in my guild's bank
      /c guild give <tab 1-5> <itemId> [n]  put items in my guild's bank
      /c guild perk <perkId>                unlock a perk for free
      /c guild forcerename                  flag my guild: the leader is asked for a new name
      /c guild disband                      dissolve my guild
      /c guild leader <name>                make a member the leader

  Each returns a text that the chat handler shows as a System line.
  """

  alias BezgelorWorld.Guild.{Bank, Manager, Permissions, Types}
  alias BezgelorWorld.Social.Presence

  @standard %{
    background: %{id: 4, ramps: [0, 0, 0]},
    foreground: %{id: 5, ramps: [0, 0, 0]},
    scan_lines: %{id: 6, ramps: [0, 0, 0]}
  }

  @spec run([String.t()], integer() | nil) :: String.t()
  def run(_args, nil), do: "No character."

  def run([], cid) do
    case Manager.guild_ids(cid) do
      [] ->
        "You are in no guild."

      ids ->
        ids
        |> Enum.map(&Manager.guild/1)
        |> Enum.reject(&is_nil/1)
        |> Enum.map_join("; ", fn g ->
          "#{g.name} (#{Types.name(g.type)} #{g.id}, #{length(g.members)} members)"
        end)
    end
  end

  def run(["create" | name], cid), do: create(1, Enum.join(name, " "), cid)
  def run(["circle" | name], cid), do: create(2, Enum.join(name, " "), cid)

  def run(["influence", n], cid), do: with_guild(cid, fn g -> influence(g, n) end)
  def run(["money", n], cid), do: with_guild(cid, fn g -> money(g, n) end)
  def run(["give", tab, item | rest], cid), do: with_guild(cid, fn g -> give(g, tab, item, rest) end)
  def run(["perk", perk], cid), do: with_guild(cid, fn g -> perk(g, perk, cid) end)
  def run(["forcerename"], cid), do: with_guild(cid, fn g -> reply(Manager.admin_force_rename(g.id, "gm"), "Flagged for a rename.") end)
  def run(["disband"], cid), do: with_guild(cid, fn g -> reply(Manager.admin_disband(g.id, "gm"), "Disbanded #{g.name}.") end)

  def run(["leader", name], cid) do
    with_guild(cid, fn g ->
      case Presence.get_by_name(name) do
        %{character_id: member} -> reply(Manager.admin_set_leader(g.id, member, "gm"), "#{name} leads #{g.name}.")
        nil -> "#{name} is not online."
      end
    end)
  end

  def run(_args, _cid),
    do:
      "Usage: /c guild [create <name> | circle <name> | influence <n> | money <n> | give <tab> <item> [n] | " <>
        "perk <id> | forcerename | disband | leader <name>]"

  defp create(_type, "", _cid), do: "Give the guild a name."

  defp create(type, name, cid) do
    Manager.register(cid, %{
      type: type,
      name: name,
      master_title: "Guild Master",
      council_title: "Council",
      member_title: "Member",
      standard: @standard,
      alternate_cost: false,
      fee: 0
    })

    "Registering #{name}..."
  end

  # My guild of type 1 (perks, influence, the bank), or the first one.
  defp with_guild(cid, fun) do
    guild = Manager.guild_of_type(cid, 1) || (cid |> Manager.guild_ids() |> List.first() |> then(&(&1 && Manager.guild(&1))))
    if guild, do: fun.(guild), else: "You are in no guild."
  end

  defp influence(guild, n) do
    case Integer.parse(n) do
      {amount, ""} -> reply(Manager.admin_influence(guild.id, amount, "gm"), "Influence changed by #{amount}.")
      _ -> "Usage: /c guild influence <n>"
    end
  end

  defp money(guild, n) do
    case Integer.parse(n) do
      {amount, ""} -> reply(Bank.admin(guild.id, {:money, amount}, "gm"), "Bank credits changed by #{amount} copper.")
      _ -> "Usage: /c guild money <n>"
    end
  end

  defp give(guild, tab, item, rest) do
    with {tab, ""} <- Integer.parse(tab),
         {item, ""} <- Integer.parse(item),
         {count, ""} <- Integer.parse(List.first(rest) || "1") do
      reply(Bank.admin(guild.id, {:give, tab - 1, item, count}, "gm"), "Put #{count} x item #{item} in tab #{tab}.")
    else
      _ -> "Usage: /c guild give <tab 1-5> <itemId> [count]"
    end
  end

  defp perk(guild, perk, _cid) do
    case Integer.parse(perk) do
      {id, ""} -> reply(Manager.admin_perk(guild.id, id, "gm"), "Unlocked perk #{id}.")
      _ -> "Usage: /c guild perk <perkId>"
    end
  end

  defp reply(:ok, text), do: text
  defp reply({:error, reason}, _text), do: "Refused: #{reason}"
  defp reply(_other, text), do: text

  @doc false
  def permissions, do: Permissions
end
