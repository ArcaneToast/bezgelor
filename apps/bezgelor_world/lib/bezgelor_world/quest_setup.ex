defmodule BezgelorWorld.QuestSetup do
  @moduledoc """
  Set a character up to test one quest, in the order a tester needs the steps:

      reset -> level -> prep -> add -> travel (to the giver, or to the next step)

  `/c quest setup <quest> [reset] [level [n]] [prep|add] [go|next]` runs it from chat, and the Field
  Kit's quest setup (`BezgelorWorld.FieldKit.Requests`) from the addon. Each step is the action
  behind the command of the same name (`BezgelorWorld.QuestShortcuts.perform/3`,
  `BezgelorWorld.GmActions.set_level/2`, `BezgelorWorld.TeleportShortcuts`), so the result is the
  one the tester would get by typing them one after the other. Nothing is stored: the plan lives
  only in the request.

  `level` without a number is the quest's own minimum level. The level is only ever raised. A step
  that fails stops the setup; the steps after it are reported as skipped.

  Every step needs the permission of its command (`permissions/1`); the callers check them all
  before running anything.
  """

  alias BezgelorWorld.{GmActions, QuestShortcuts, TeleportShortcuts}

  defstruct quest_id: nil, reset: false, level: nil, prep: false, add: false, travel: :none

  @type travel :: :none | :giver | :next
  @type t :: %__MODULE__{
          quest_id: non_neg_integer() | nil,
          reset: boolean(),
          level: nil | :min | pos_integer(),
          prep: boolean(),
          add: boolean(),
          travel: travel()
        }

  @type step :: :reset | :level | :prep | :add | :travel
  @type result :: %{
          step: step(),
          status: :done | :failed | :skipped,
          lines: [String.t()],
          data: map()
        }

  @usage "Usage: /c quest setup <quest id or title> [reset] [level [n]] [prep|add] [go|next] " <>
           "(go: to its giver, next: to its next step)"

  @options ~w(reset level prep add go giver next)

  @doc "The usage line."
  def usage, do: @usage

  @doc """
  Read the words after `/c quest setup`: the quest (id or title words) comes first, the options after
  it in any order. `{:ok, quest_query, plan}` or `:error`.
  """
  @spec parse([String.t()]) :: {:ok, String.t(), t()} | :error
  def parse(words) do
    {quest, options} = Enum.split_while(words, &(String.downcase(&1) not in @options))

    with query when query != "" <- Enum.join(quest, " "),
         {:ok, plan} <- options(Enum.map(options, &String.downcase/1), %__MODULE__{}) do
      {:ok, query, plan}
    else
      _ -> :error
    end
  end

  defp options([], plan), do: {:ok, plan}
  defp options(["reset" | rest], plan), do: options(rest, %{plan | reset: true})
  defp options(["prep" | rest], plan), do: options(rest, %{plan | prep: true})
  defp options(["add" | rest], plan), do: options(rest, %{plan | add: true})

  defp options([go | rest], plan) when go in ["go", "giver"],
    do: options(rest, %{plan | travel: :giver})

  defp options(["next" | rest], plan), do: options(rest, %{plan | travel: :next})

  defp options(["level", n | rest], plan) do
    case Integer.parse(n) do
      {level, ""} when level >= 1 -> options(rest, %{plan | level: level})
      _ -> options([n | rest], %{plan | level: :min})
    end
  end

  defp options(["level"], plan), do: {:ok, %{plan | level: :min}}
  defp options(_, _plan), do: :error

  @doc "The steps a plan runs, in order."
  @spec steps(t()) :: [step()]
  def steps(%__MODULE__{} = plan) do
    [
      plan.reset && :reset,
      plan.level && :level,
      plan.prep && :prep,
      plan.add && :add,
      plan.travel != :none && :travel
    ]
    |> Enum.filter(& &1)
  end

  @doc """
  The command form (its words) each step stands for, for the permission check
  (`BezgelorWorld.CommandPermissions`): `[{step, words}]`.
  """
  @spec permissions(t()) :: [{step(), [String.t()]}]
  def permissions(%__MODULE__{} = plan) do
    for step <- steps(plan) do
      {step,
       case step do
         :reset -> ["quest", "reset"]
         :level -> ["character", "level"]
         :prep -> ["quest", "prep"]
         :add -> ["quest", "add"]
         :travel when plan.travel == :next -> ["teleport", "next"]
         :travel -> ["teleport", "quest"]
       end}
    end
  end

  @doc """
  Run the plan for the player whose connection state is `state`. Returns `{results, packets, state}`:
  one result per step in order, the packets to send (a teleport's, always the last step) and the
  new state. `opts`: `:zone` replaces the zone instance, `:snapshot` the zone snapshot of
  `/c tp next` (tests).
  """
  @spec run(t(), map(), keyword()) :: {[result()], list(), map()}
  def run(%__MODULE__{} = plan, state, opts \\ []) do
    {results, packets, state, _stopped} =
      Enum.reduce(steps(plan), {[], [], state, false}, fn step,
                                                          {results, packets, state, stopped} ->
        {result, more, state} =
          if stopped,
            do: {%{step: step, status: :skipped, lines: [], data: %{}}, [], state},
            else: step(step, plan, state, opts)

        {[result | results], packets ++ more, state, stopped or result.status == :failed}
      end)

    {Enum.reverse(results), packets, state}
  end

  defp step(:reset, plan, state, opts),
    do: quest_step(:reset, {:reset, plan.quest_id}, state, opts)

  defp step(:prep, plan, state, opts), do: quest_step(:prep, {:prep, plan.quest_id}, state, opts)
  defp step(:add, plan, state, opts), do: quest_step(:add, {:add, plan.quest_id}, state, opts)

  defp step(:level, plan, state, _opts) do
    level =
      case plan.level do
        :min -> min_level(plan.quest_id)
        n -> n
      end

    case GmActions.set_level(state.session_data, level) do
      {:ok, n} ->
        {done(:level, ["Raising your level to #{n} (it is never lowered)."], %{level: n}), [],
         state}

      {:error, :not_in_world} ->
        {failed(:level, ["You can only do this in the world."], %{reason: :not_in_world}), [],
         state}

      {:error, reason} ->
        {failed(:level, ["Level #{inspect(level)} is not a level I can give."], %{reason: reason}),
         [], state}
    end
  end

  defp step(:travel, plan, state, opts) do
    session = state.session_data

    going =
      case plan.travel do
        :next ->
          TeleportShortcuts.to_next(plan.quest_id, session, Keyword.take(opts, [:snapshot]))

        :giver ->
          TeleportShortcuts.to_quest(plan.quest_id, session)
      end

    case going do
      {:go, location, text, session} ->
        state = %{state | session_data: session}

        case GmActions.teleport(state, location) do
          {:ok, packets, state} ->
            {done(:travel, [text], %{world_id: location.world_id, to: plan.travel}), packets,
             state}

          {:error, reason, packets, state} ->
            line =
              GmActions.teleport_refusal(reason, location) ||
                "The teleport was refused (#{reason})."

            {failed(:travel, [line], %{reason: reason}), packets, state}
        end

      {:say, lines, session} ->
        {failed(:travel, lines, %{reason: :no_place}), [], %{state | session_data: session}}
    end
  end

  defp quest_step(step, request, state, opts) do
    case QuestShortcuts.perform(request, state.session_data, opts) do
      {:ok, {:error, reason} = reply} ->
        {failed(step, QuestShortcuts.describe(reply), %{reason: reason}), [], state}

      {:ok, reply} ->
        {done(step, QuestShortcuts.describe(reply), %{result: elem(reply, 0)}), [], state}

      {:error, :not_in_world} ->
        {failed(step, ["You can only do this in the world."], %{reason: :not_in_world}), [],
         state}
    end
  end

  @doc "The level a quest needs (at least 1), or 1 for an unknown quest."
  @spec min_level(non_neg_integer()) :: pos_integer()
  def min_level(quest_id) do
    case BezgelorWorld.Quest.Info.get(quest_id) do
      {:ok, info} -> max(BezgelorWorld.Quest.Info.field(info, :preq_level), 1)
      :error -> 1
    end
  end

  defp done(step, lines, data), do: %{step: step, status: :done, lines: lines, data: data}
  defp failed(step, lines, data), do: %{step: step, status: :failed, lines: lines, data: data}

  @doc "The chat lines for a finished setup."
  @spec lines([result()]) :: [String.t()]
  def lines([]), do: ["Nothing to do: add reset, level, prep, add, go or next. " <> @usage]

  def lines(results) do
    Enum.flat_map(results, fn
      %{status: :skipped, step: step} ->
        ["#{label(step)}: skipped."]

      %{status: :failed, step: step, lines: lines} ->
        Enum.map(lines, &"#{label(step)} failed: #{&1}")

      %{lines: lines} ->
        lines
    end)
  end

  @doc "A step's name for people."
  @spec label(step()) :: String.t()
  def label(:reset), do: "Reset"
  def label(:level), do: "Level"
  def label(:prep), do: "Prepare"
  def label(:add), do: "Add"
  def label(:travel), do: "Travel"
end
