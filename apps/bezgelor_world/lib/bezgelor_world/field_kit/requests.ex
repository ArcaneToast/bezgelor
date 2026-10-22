defmodule BezgelorWorld.FieldKit.Requests do
  @moduledoc """
  The Field Kit's requests (docs/design/field-kit.md), answered in the player's connection process.

  Every request stands for a typed command and runs the same action with the same permission
  check and audit log (`BezgelorWorld.Handler.ClientChatHandler.authorize/5` with the command's
  words, `via: :field_kit`):

  | op | typed command | needs |
  |---|---|---|
  | `hello` | (none: what this server offers) | everyone |
  | `bug.context` | what `/c bug` offers to pick from | everyone |
  | `bug.submit` | `/c bug` | everyone |
  | `bug.status` | `/c bug status` | everyone |
  | `why` | `/c why [text]` | everyone |
  | `quest.info` | `/c quest info <id>` | characters.view |
  | `quest.list` | `/c quest list` | characters.view |
  | `quest.action` | `/c quest add\\|prep\\|complete\\|finish\\|reset <id>` | quests.modify |
  | `quest.setup` | `/c quest setup <id> [reset] [level [n]] [prep\\|add] [go\\|next]` | quests.modify and each step's own |
  | `tp.quest`, `tp.next`, `tp.npc` | `/c tp quest <id>`, `/c tp next [id]`, `/c tp npc <id>` | characters.teleport |
  | `character.level`, `character.xp` | `/c character level <n>`, `/c character xp <n>` | characters.modify_level |
  | `death.revive`, `death.kill` | `/c death revive`, `/c death kill` | characters.revive, characters.kill |
  | `target.kill` | `/c loot pinata kill` | loot.pinata |

  `handle/2` returns `{messages, packets, state}`: the JSON messages for the addon in order (step
  pushes first, the reply last) and any other packets (a teleport), to send after them.
  """

  alias BezgelorWorld.BugReport.{Categories, Chat, Context, Conversation, Reports}
  alias BezgelorWorld.Death.Commands, as: DeathCommands
  alias BezgelorWorld.FieldKit.Protocol
  alias BezgelorWorld.Handler.{BugReportHandler, ClientChatHandler}
  alias BezgelorWorld.Loot.Commands, as: LootCommands
  alias BezgelorWorld.{GmActions, QuestSetup, QuestShortcuts, TeleportShortcuts}

  require Logger

  # The command words each op stands for, to check what a player may do (`hello`).
  @ops %{
    "hello" => [],
    "bug.context" => ["bug"],
    "bug.submit" => ["bug"],
    "bug.status" => ["bug", "status"],
    "why" => ["why"],
    "quest.info" => ["quest", "info"],
    "quest.list" => ["quest", "list"],
    "quest.action" => ["quest", "add"],
    "quest.setup" => ["quest", "setup"],
    "tp.quest" => ["teleport", "quest"],
    "tp.next" => ["teleport", "next"],
    "tp.npc" => ["teleport", "npc"],
    "character.level" => ["character", "level"],
    "character.xp" => ["character", "xp"],
    "death.revive" => ["death", "revive"],
    "death.kill" => ["death", "kill"],
    "target.kill" => ["loot", "pinata", "kill"]
  }

  @player_ops ~w(hello bug.context bug.submit bug.status why)
  @quest_actions Map.keys(QuestShortcuts.verbs())
  @travel %{"none" => :none, "giver" => :giver, "next" => :next}

  @doc "The ops this server answers."
  @spec ops() :: [String.t()]
  def ops, do: Map.keys(@ops)

  @doc "Answer a decoded request (`BezgelorWorld.FieldKit.Protocol.decode/1`)."
  @spec handle(Protocol.request(), map()) :: {[binary()], list(), map()}
  def handle(%{id: id, op: op, args: args}, state) do
    if Map.has_key?(@ops, op) do
      {outcome, pushes, packets, state} = run(op, args, state)
      {pushes ++ [reply(id, outcome)], packets, state}
    else
      {[
         Protocol.error(id, "unknown_op", "This server does not know #{inspect(op)}.", %{
           ops: ops()
         })
       ], [], state}
    end
  rescue
    error ->
      Logger.warning("[FieldKit] #{op} failed: #{Exception.message(error)}")

      {[Protocol.error(id, "failed", "The server could not do that. It has been logged.")], [],
       state}
  end

  defp reply(id, {:ok, data, lines}), do: Protocol.ok(id, data, lines)
  defp reply(id, {:error, code, message, extra}), do: Protocol.error(id, code, message, extra)

  # -- the ops --------------------------------------------------------------------------------
  # Each returns {outcome, pushes, packets, state}; outcome {:ok, data, lines} or
  # {:error, code, message, extra}.

  defp run("hello", args, state) do
    allowed = Map.new(@ops, fn {op, words} -> {op, words == [] or allowed?(words, state)} end)
    gm? = Enum.any?(allowed, fn {op, ok?} -> ok? and op not in @player_ops end)

    Logger.info(
      "[FieldKit] #{state.session_data[:character_name]} connected: addon #{inspect(args["version"])}" <>
        if(gm?, do: " (tester tools)", else: "")
    )

    data = %{
      server: "Bezgelor",
      protocol: hd(Protocol.versions()),
      versions: Protocol.versions(),
      character: state.session_data[:character_name],
      ops: allowed,
      gm: gm?,
      bug: %{
        areas: for({id, label} <- Categories.areas(), do: %{id: id, label: label}),
        issues: for({id, label} <- Conversation.issues(), do: %{id: id, label: label}),
        max_description: Conversation.max_description()
      },
      limits: %{max_request_bytes: Protocol.max_request_bytes()}
    }

    {{:ok, data, []}, [], [], state}
  end

  defp run("bug.context", _args, state) do
    session = state.session_data

    data = %{
      quests: Context.current_quests(session[:character_id]),
      abilities: Context.recent_abilities(session[:character_id]),
      target: target(Context.current_target(session))
    }

    {{:ok, data, []}, [], [], state}
  end

  defp run("bug.submit", args, state) do
    guarded(["bug"], state, fn -> bug_submit(args, state) end)
  end

  defp run("bug.status", _args, state) do
    guarded(["bug", "status"], state, fn ->
      session = state.session_data
      {{:ok, %{reports: Chat.recent(session)}, Chat.status_lines(session)}, [], [], state}
    end)
  end

  defp run("why", args, state) do
    with {:ok, about} <- string(args, "about", "", 200) do
      guarded(["why"], state, fn ->
        {lines, session} = BezgelorWorld.Why.Chat.run(about, state.session_data)
        {{:ok, %{}, lines}, [], [], %{state | session_data: session}}
      end)
    else
      error -> no_state(error, state)
    end
  end

  defp run("quest.info", args, state) do
    with {:ok, id} <- quest_id(args) do
      guarded(["quest", "info", "#{id}"], state, fn ->
        case QuestShortcuts.info(id, state.session_data) do
          nil -> {not_found(id), [], [], state}
          info -> {{:ok, info, QuestShortcuts.info_lines(info)}, [], [], state}
        end
      end)
    else
      error -> no_state(error, state)
    end
  end

  defp run("quest.list", _args, state) do
    guarded(["quest", "list"], state, fn ->
      case QuestShortcuts.perform(:list, state.session_data) do
        {:ok, {:list, quests} = reply} ->
          quests =
            for q <- quests, do: %{id: q.id, title: Context.quest_title(q.id), state: q.state}

          {{:ok, %{quests: quests}, QuestShortcuts.describe(reply)}, [], [], state}

        {:error, :not_in_world} ->
          {not_in_world(), [], [], state}
      end
    end)
  end

  defp run("quest.action", args, state) do
    with {:ok, id} <- quest_id(args),
         {:ok, action} <- one_of(args, "action", @quest_actions) do
      guarded(["quest", action, "#{id}"], state, fn ->
        case QuestShortcuts.perform({QuestShortcuts.verbs()[action], id}, state.session_data) do
          {:ok, {:error, reason} = reply} ->
            {failed(QuestShortcuts.describe(reply), %{reason: reason}), [], [], state}

          {:ok, reply} ->
            {{:ok, %{quest_id: id, result: elem(reply, 0)}, QuestShortcuts.describe(reply)}, [],
             [], state}

          {:error, :not_in_world} ->
            {not_in_world(), [], [], state}
        end
      end)
    else
      error -> no_state(error, state)
    end
  end

  defp run("quest.setup", args, state) do
    with {:ok, plan} <- setup_plan(args) do
      guarded(["quest", "setup", "#{plan.quest_id}"], state, fn ->
        case ClientChatHandler.setup_denied(plan, :field_kit, state) do
          nil -> quest_setup(plan, state)
          key -> {forbidden(key), [], [], state}
        end
      end)
    else
      error -> no_state(error, state)
    end
  end

  defp run("tp.quest", args, state) do
    with {:ok, id} <- quest_id(args) do
      guarded(["teleport", "quest", "#{id}"], state, fn ->
        travel(TeleportShortcuts.to_quest(id, state.session_data), state)
      end)
    else
      error -> no_state(error, state)
    end
  end

  defp run("tp.next", args, state) do
    with {:ok, id} <- optional_int(args, "quest_id") do
      guarded(["teleport", "next" | if(id, do: ["#{id}"], else: [])], state, fn ->
        travel(TeleportShortcuts.to_next(id, state.session_data), state)
      end)
    else
      error -> no_state(error, state)
    end
  end

  defp run("tp.npc", args, state) do
    with {:ok, id} <- int(args, "creature_id", 1, 0xFFFFFFFF) do
      guarded(["teleport", "npc", "#{id}"], state, fn ->
        travel(TeleportShortcuts.to_npc(id, state.session_data), state)
      end)
    else
      error -> no_state(error, state)
    end
  end

  defp run("character.level", args, state) do
    with {:ok, level} <- int(args, "level", 1, 50) do
      guarded(["character", "level", "#{level}"], state, fn ->
        case GmActions.set_level(state.session_data, level) do
          {:ok, n} ->
            {{:ok, %{level: n}, ["Raising your level to #{n}."]}, [], [], state}

          {:error, :not_in_world} ->
            {not_in_world(), [], [], state}

          {:error, :invalid_level} ->
            {bad_request("level is not a level I can give."), [], [], state}
        end
      end)
    else
      error -> no_state(error, state)
    end
  end

  defp run("character.xp", args, state) do
    with {:ok, amount} <- int(args, "amount", 1, 100_000_000) do
      guarded(["character", "xp", "#{amount}"], state, fn ->
        case GmActions.grant_xp(state.session_data, amount) do
          {:ok, n} -> {{:ok, %{amount: n}, ["Granted #{n} experience."]}, [], [], state}
          {:error, :not_in_world} -> {not_in_world(), [], [], state}
        end
      end)
    else
      error -> no_state(error, state)
    end
  end

  defp run("death." <> action, _args, state) when action in ["revive", "kill"] do
    guarded(["death", action], state, fn ->
      lines =
        case DeathCommands.perform(
               state.session_data,
               if(action == "kill", do: :kill, else: :revive)
             ) do
          {:ok, :revived} -> {:ok, ["You wake up (GM)."]}
          {:ok, :killed} -> {:ok, ["You died (GM). The death dialog shows the rules in force."]}
          {:error, :not_in_world} -> :not_in_world
          {:error, reason} -> {:error, reason, DeathCommands.reason_text(reason)}
        end

      outcome =
        case lines do
          {:ok, lines} -> {:ok, %{}, lines}
          :not_in_world -> not_in_world()
          {:error, reason, text} -> failed([String.capitalize(text) <> "."], %{reason: reason})
        end

      {outcome, [], [], state}
    end)
  end

  defp run("target.kill", _args, state) do
    guarded(["loot", "pinata", "kill"], state, fn ->
      outcome =
        case GmActions.zone(state.session_data) do
          {:ok, zone, guid} ->
            case LootCommands.kill_target(zone, guid, state.session_data[:account_id]) do
              :ok ->
                {:ok, %{}, ["Your target was killed; its loot drops as on any kill."]}

              {:error, :no_target} ->
                {:error, "no_target", "Target a creature first.", %{}}

              {:error, other} ->
                failed(["Could not kill the target: #{inspect(other)}"], %{})
            end

          :error ->
            not_in_world()
        end

      {outcome, [], [], state}
    end)
  end

  defp run(op, _args, state),
    do: {{:error, "unknown_op", "Unknown op #{op}.", %{}}, [], [], state}

  # -- bug reports ----------------------------------------------------------------------------

  defp bug_submit(args, state) do
    session = state.session_data
    areas = for {id, _} <- Categories.areas(), do: Atom.to_string(id)
    issues = for {id, _} <- Conversation.issues(), do: Atom.to_string(id)

    with {:ok, area} <- one_of(args, "area", areas),
         {:ok, issue} <- optional_one_of(args, "issue", issues),
         {:ok, quest_id} <- optional_int(args, "quest_id"),
         {:ok, unit_id} <- optional_int(args, "unit_id"),
         {:ok, ability_id} <- optional_int(args, "ability_id"),
         {:ok, description} <- string(args, "description", "", Conversation.max_description()) do
      attrs = %{
        source: "field_kit",
        area: String.to_existing_atom(area),
        issue: issue && String.to_existing_atom(issue),
        quest_id: quest_id,
        target_creature_id: BugReportHandler.unit_creature_id(session, unit_id),
        ability_id: ability_id,
        description: description
      }

      outcome =
        case Reports.file(session, attrs) do
          {:ok, report} ->
            {:ok,
             %{
               report_id: report.id,
               status: report.status,
               status_text: Chat.status_text(report.status)
             },
             [
               "Thank you! Your report (number #{report.id}) was sent to the developers.",
               "We will send you a mail when we have looked at it."
             ]}

          {:error, reason} when reason in [:too_soon, :rate_limited] ->
            {:error, "rate_limited", Chat.refusal(reason),
             %{retry_after: Reports.retry_after(session[:account_id])}}

          {:error, :empty} ->
            bad_request(Chat.refusal(:empty))

          {:error, :too_long} ->
            {:error, "too_long", Chat.refusal(:too_long), %{max: Conversation.max_description()}}

          {:error, reason} ->
            failed([Chat.refusal(reason)], %{reason: reason})
        end

      {outcome, [], [], state}
    else
      {:error, _, _, _} = error -> {error, [], [], state}
    end
  end

  defp target(nil), do: nil

  defp target(t) do
    %{
      guid: t[:guid],
      name: t[:name],
      creature_id: t[:creature_id],
      level: t[:level],
      dead: t[:dead]
    }
  end

  # -- quest setup ----------------------------------------------------------------------------

  defp setup_plan(args) do
    with {:ok, id} <- quest_id(args),
         {:ok, reset} <- bool(args, "reset"),
         {:ok, prep} <- bool(args, "prep"),
         {:ok, add} <- bool(args, "add"),
         {:ok, travel} <- optional_one_of(args, "travel", Map.keys(@travel)),
         {:ok, level} <- setup_level(args["level"]) do
      plan = %QuestSetup{
        quest_id: id,
        reset: reset,
        prep: prep,
        add: add,
        level: level,
        travel: Map.get(@travel, travel || "none")
      }

      if QuestSetup.steps(plan) == [],
        do: bad_request("Choose at least one step: reset, level, prep, add or travel."),
        else: {:ok, plan}
    end
  end

  defp setup_level(nil), do: {:ok, nil}
  defp setup_level(false), do: {:ok, nil}
  defp setup_level("min"), do: {:ok, :min}
  defp setup_level(true), do: {:ok, :min}
  defp setup_level(n) when is_integer(n) and n >= 1 and n <= 50, do: {:ok, n}
  defp setup_level(_), do: bad_request("level must be a level from 1 to 50, \"min\" or null.")

  defp quest_setup(plan, state) do
    {results, packets, state} = QuestSetup.run(plan, state)

    steps =
      for r <- results do
        %{
          step: r.step,
          label: QuestSetup.label(r.step),
          status: r.status,
          lines: r.lines,
          data: r.data
        }
      end

    pushes =
      for step <- steps, do: Protocol.push("setup.step", Map.put(step, :quest_id, plan.quest_id))

    ok? = Enum.all?(results, &(&1.status == :done))

    outcome =
      if ok?,
        do: {:ok, %{quest_id: plan.quest_id, steps: steps}, QuestSetup.lines(results)},
        else:
          {:error, "failed", "A step failed; the steps after it were skipped.",
           %{quest_id: plan.quest_id, steps: steps}}

    {outcome, pushes, packets, state}
  end

  # -- travel ---------------------------------------------------------------------------------

  defp travel({:go, location, text, session}, state) do
    state = %{state | session_data: session}

    case GmActions.teleport(state, location) do
      {:ok, packets, state} ->
        {{:ok, %{world_id: location.world_id}, [text]}, [], packets, state}

      {:error, reason, packets, state} ->
        line =
          GmActions.teleport_refusal(reason, location) || "The teleport was refused (#{reason})."

        {failed([line], %{reason: reason}), [], packets, state}
    end
  end

  defp travel({:say, lines, session}, state),
    do: {failed(lines, %{reason: :no_place}), [], [], %{state | session_data: session}}

  # -- permission -----------------------------------------------------------------------------

  defp guarded(words, state, fun) do
    case ClientChatHandler.authorize(words, nil, :field_kit, state, fun) do
      {:ok, result} -> result
      {:denied, key} -> {forbidden(key), [], [], state}
    end
  end

  defp allowed?(words, state),
    do: not match?({:denied, _}, ClientChatHandler.access(words, state))

  # A validation error from a `with` becomes the op's result.
  defp no_state({:error, _, _, _} = error, state), do: {error, [], [], state}
  defp no_state(result, _state), do: result

  # -- outcomes and argument checks -----------------------------------------------------------

  defp forbidden(key),
    do:
      {:error, "forbidden", "You don't have permission to do that (it needs #{key}).",
       %{permission: key}}

  defp not_in_world, do: {:error, "not_in_world", "You can only do this in the world.", %{}}
  defp not_found(id), do: {:error, "not_found", "No quest has the id #{id}.", %{}}
  defp bad_request(message), do: {:error, "bad_request", message, %{}}

  defp failed([first | _] = lines, extra),
    do: {:error, "failed", first, Map.put(extra, :lines, lines)}

  defp failed([], extra), do: {:error, "failed", "That did not work.", extra}

  defp quest_id(args), do: int(args, "quest_id", 1, 0xFFFFFF)

  defp int(args, key, min, max) do
    case args[key] do
      n when is_integer(n) and n >= min and n <= max -> {:ok, n}
      _ -> bad_request("#{key} must be a whole number from #{min} to #{max}.")
    end
  end

  defp optional_int(args, key) do
    case args[key] do
      nil -> {:ok, nil}
      0 -> {:ok, nil}
      n when is_integer(n) and n > 0 and n <= 0xFFFFFFFFFFFFFFFF -> {:ok, n}
      _ -> bad_request("#{key} must be a whole number, or left out.")
    end
  end

  defp bool(args, key) do
    case args[key] do
      nil -> {:ok, false}
      b when is_boolean(b) -> {:ok, b}
      _ -> bad_request("#{key} must be true or false.")
    end
  end

  defp string(args, key, default, max) do
    case Map.get(args, key, default) do
      s when is_binary(s) ->
        if String.length(s) <= max,
          do: {:ok, s},
          else: {:error, "too_long", "#{key} may be at most #{max} characters.", %{max: max}}

      _ ->
        bad_request("#{key} must be text.")
    end
  end

  defp one_of(args, key, values) do
    if args[key] in values,
      do: {:ok, args[key]},
      else:
        {:error, "bad_request", "#{key} must be one of #{Enum.join(values, ", ")}.",
         %{values: values}}
  end

  defp optional_one_of(args, key, values) do
    if args[key] == nil, do: {:ok, nil}, else: one_of(args, key, values)
  end
end
