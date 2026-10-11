defmodule BezgelorWorld.Matching.Roles do
  @moduledoc """
  Combat roles for the group finder, pure.

  A role set is a bitmask (NexusForever `Role`): Tank 1, Healer 2, DPS 4. What
  a class may queue as is hard coded in the client's Lua
  (`MatchMakingLib.GetEligibleRoles`): Warrior, Engineer and Stalker tank or
  deal damage; Esper, Medic and Spellslinger heal or deal damage.

  A team of five holds at most one tank, one healer and three damage dealers
  (NexusForever `MatchingRoleEnforcer`: `MaxTank` 1, `MaxHealer` 1, `MaxDps`
  3). `enforce/2` finds an assignment of one role to every member within those
  limits, or says there is none. NexusForever finds it by recursively
  removing roles from the members' sets; here it is an exhaustive search over
  the (at most five) members, which is simpler to read and to test and gives
  the same answer.
  """

  import Bitwise

  @tank 0x1
  @healer 0x2
  @dps 0x4
  @all @tank ||| @healer ||| @dps

  # Character class ids (Class.tbl): Warrior 1, Engineer 2, Esper 3, Medic 4,
  # Stalker 5, Spellslinger 7.
  @class_roles %{
    1 => @tank ||| @dps,
    2 => @tank ||| @dps,
    5 => @tank ||| @dps,
    3 => @healer ||| @dps,
    4 => @healer ||| @dps,
    7 => @healer ||| @dps
  }

  @max %{@tank => 1, @healer => 1, @dps => 3}

  @doc "Role bit constants."
  def tank, do: @tank
  def healer, do: @healer
  def dps, do: @dps
  def all, do: @all

  @doc "The roles a class may queue as (a bitmask); 0 for an unknown class."
  @spec eligible(non_neg_integer() | nil) :: non_neg_integer()
  def eligible(class), do: Map.get(@class_roles, class, 0)

  @doc "The role names in a bitmask, in tank, healer, dps order."
  @spec names(non_neg_integer()) :: [:tank | :healer | :dps]
  def names(mask) do
    for {bit, name} <- [{@tank, :tank}, {@healer, :healer}, {@dps, :dps}], (mask &&& bit) != 0, do: name
  end

  @doc "A bitmask from role names."
  @spec mask([atom()]) :: non_neg_integer()
  def mask(names) do
    Enum.reduce(names, 0, fn
      :tank, acc -> acc ||| @tank
      :healer, acc -> acc ||| @healer
      :dps, acc -> acc ||| @dps
      _, acc -> acc
    end)
  end

  @doc "A request's roles limited to what the class may be."
  @spec limit_to_class(non_neg_integer(), non_neg_integer() | nil) :: non_neg_integer()
  def limit_to_class(roles, class), do: roles &&& eligible(class)

  @doc """
  Assign one role to each member: `members` is `[{key, role_mask}]`. Returns
  `{:ok, %{key => role_bit}}` or `:error` when no assignment keeps within one
  tank, one healer and three damage dealers (`max` overrides the limits).

  A member with an empty mask can't be assigned. When several assignments
  exist the one that gives the earlier members their first listed role
  (tank before healer before dps) wins, so the result is deterministic.
  """
  @spec enforce([{term(), non_neg_integer()}], map()) :: {:ok, %{term() => non_neg_integer()}} | :error
  def enforce(members, max \\ @max) do
    case assign(members, %{@tank => 0, @healer => 0, @dps => 0}, [], max) do
      nil -> :error
      assignment -> {:ok, Map.new(assignment)}
    end
  end

  @doc "Can these members be a team? (`enforce/2` as a boolean.)"
  @spec feasible?([{term(), non_neg_integer()}], map()) :: boolean()
  def feasible?(members, max \\ @max), do: match?({:ok, _}, enforce(members, max))

  defp assign([], _counts, acc, _max), do: Enum.reverse(acc)

  defp assign([{key, mask} | rest], counts, acc, max) do
    Enum.find_value([@tank, @healer, @dps], fn bit ->
      if (mask &&& bit) != 0 and Map.fetch!(counts, bit) < Map.fetch!(max, bit) do
        assign(rest, Map.update!(counts, bit, &(&1 + 1)), [{key, bit} | acc], max)
      end
    end)
  end

  @doc """
  Which roles a team still lacks to be a full composition, for the
  looking-for-replacements request: `{open_roles_mask, free_slots}` given the
  members' assigned roles and the team size.
  """
  @spec open(%{term() => non_neg_integer()}, pos_integer(), map()) :: {non_neg_integer(), non_neg_integer()}
  def open(assigned, team_size, max \\ @max) do
    counts = Enum.frequencies(Map.values(assigned))

    mask =
      Enum.reduce([@tank, @healer, @dps], 0, fn bit, acc ->
        if Map.get(counts, bit, 0) < Map.fetch!(max, bit), do: acc ||| bit, else: acc
      end)

    {mask, max(team_size - map_size(assigned), 0)}
  end
end
