defmodule BezgelorWorld.Telemetry.LogLevels do
  @moduledoc """
  Log levels per subsystem, changeable while the server runs (foundation F9).

  A *subsystem* is a named set of module namespaces (`subsystems/0`): the
  spell system, the zone loop, mail, packet logging and so on. Setting its
  level calls `Logger.put_module_level/2` for every loaded module of those
  namespaces, so `Logger.debug` calls of the spell code appear while the rest
  of the server stays at the global level. `:default` removes the override.

  The `[Feature]` tags in the messages are not a filter key (a filter on
  message text would cost every log call); module namespaces are, and each
  feature owns its namespace.

  Defaults applied at boot: `config :bezgelor_world, :log_levels, packets:
  :info` (the dev default: per-packet debug lines are off, flip them on from
  the portal's Logging page when chasing a protocol problem). Changes made at
  runtime last until the node restarts; the portal writes each one to the
  admin audit log, and this module logs it as a warning-free `[Logging]` info
  line.
  """

  require Logger

  @levels [:debug, :info, :notice, :warning, :error]

  @apps [
    :bezgelor_world,
    :bezgelor_protocol,
    :bezgelor_core,
    :bezgelor_db,
    :bezgelor_data,
    :bezgelor_auth,
    :bezgelor_realm,
    :bezgelor_portal,
    :bezgelor_api
  ]

  # id, label, namespaces, namespaces excluded (a module belongs to the first
  # subsystem whose include matches and exclude does not).
  @subsystems [
    %{
      id: :packets,
      label: "Packet logging",
      description: "Every packet sent and received on a connection (debug is very noisy)",
      include: ["BezgelorProtocol.Connection", "BezgelorProtocol.Handler.UnknownHandler"],
      exclude: []
    },
    %{
      id: :handlers,
      label: "Packet handlers",
      description: "Client message handlers",
      include: ["BezgelorProtocol.Handler", "BezgelorWorld.Handler"],
      exclude: ["BezgelorProtocol.Handler.UnknownHandler"]
    },
    %{
      id: :zone,
      label: "Zone loop",
      description: "Zone instances, creatures, combat, auras, mounts, pets",
      include: ["BezgelorWorld.Zone"],
      exclude: [
        "BezgelorWorld.Zone.Loot",
        "BezgelorWorld.Zone.Duel",
        "BezgelorWorld.Zone.Script",
        "BezgelorWorld.Zone.PlayerQuests",
        "BezgelorWorld.Zone.InstanceHooks"
      ]
    },
    %{
      id: :instances,
      label: "Instances",
      description: "Instanced maps: entry, map locks, lockouts, resets, unloading (F4)",
      include: ["BezgelorWorld.Instances", "BezgelorWorld.Zone.InstanceHooks"],
      exclude: []
    },
    %{
      id: :spells,
      label: "Spells",
      description: "Casting, effects, auras",
      include: ["BezgelorWorld.Spell"],
      exclude: []
    },
    %{
      id: :scripts,
      label: "Scripts",
      description: "Zone scripting layer",
      include: ["BezgelorWorld.Script", "BezgelorWorld.Scripts", "BezgelorWorld.Zone.Script", "BezgelorWorld.Zone.Scripts"],
      exclude: []
    },
    %{
      id: :loot,
      label: "Loot",
      description: "Drops, rolls, pinatas",
      include: ["BezgelorWorld.Loot", "BezgelorWorld.Zone.Loot"],
      exclude: []
    },
    %{
      id: :mail,
      label: "Mail",
      description: "Mail service and handlers",
      include: ["BezgelorWorld.Mail"],
      exclude: []
    },
    %{
      id: :social,
      label: "Social and chat",
      description: "Friends, whispers, channels, moderation",
      include: ["BezgelorWorld.Social"],
      exclude: []
    },
    %{
      id: :progress,
      label: "Progression",
      description: "Achievements, titles, reputation",
      include: ["BezgelorWorld.Progress"],
      exclude: []
    },
    %{
      id: :quests,
      label: "Quests",
      description: "Quest state and objectives",
      include: ["BezgelorWorld.Quest", "BezgelorWorld.Zone.PlayerQuests"],
      exclude: []
    },
    %{
      id: :groups,
      label: "Groups",
      description: "Parties and raids",
      include: ["BezgelorWorld.Group"],
      exclude: []
    },
    %{
      id: :duels,
      label: "Duels",
      description: "Duel state machine",
      include: ["BezgelorWorld.Duel", "BezgelorWorld.Zone.Duel"],
      exclude: []
    },
    %{
      id: :auth,
      label: "Auth and realm servers",
      description: "STS login and realm selection",
      include: ["BezgelorAuth", "BezgelorRealm"],
      exclude: []
    },
    %{
      id: :database,
      label: "Database",
      description: "Contexts and schemas",
      include: ["BezgelorDb"],
      exclude: []
    },
    %{
      id: :data,
      label: "Game data",
      description: "Static data store (very chatty at debug on boot)",
      include: ["BezgelorData"],
      exclude: []
    },
    %{
      id: :portal,
      label: "Portal",
      description: "Web portal and admin pages",
      include: ["BezgelorPortal", "BezgelorPortalWeb"],
      exclude: []
    }
  ]

  @doc "The levels a subsystem can be set to (besides `:default`)."
  @spec levels() :: [atom()]
  def levels, do: @levels

  @doc "The subsystems: `%{id, label, description, include, exclude}`."
  @spec subsystems() :: [map()]
  def subsystems, do: @subsystems

  @doc "A subsystem by id, or `nil`."
  @spec subsystem(atom() | String.t()) :: map() | nil
  def subsystem(id) when is_binary(id) do
    Enum.find(@subsystems, &(Atom.to_string(&1.id) == id))
  end

  def subsystem(id), do: Enum.find(@subsystems, &(&1.id == id))

  @doc "The modules of the applications that belong to a subsystem."
  @spec modules(map() | atom()) :: [module()]
  def modules(%{} = subsystem) do
    all_modules()
    |> Enum.filter(&member?(subsystem, &1))
  end

  def modules(id), do: modules(subsystem(id))

  @doc "Whether `module` belongs to the subsystem (its name starts with one of the namespaces)."
  @spec member?(map(), module()) :: boolean()
  def member?(subsystem, module) do
    name = Atom.to_string(module) |> String.replace_prefix("Elixir.", "")
    matches?(subsystem.include, name) and not matches?(subsystem.exclude, name)
  end

  # "BezgelorWorld.Zone.Duel" also covers DuelHooks and Duels.
  defp matches?(namespaces, name), do: Enum.any?(namespaces, &String.starts_with?(name, &1))

  @doc """
  Set a subsystem's level (`:default` removes the override). Returns
  `{:ok, module_count}` or `{:error, reason}`.
  """
  @spec set(atom() | String.t(), atom() | String.t()) :: {:ok, non_neg_integer()} | {:error, term()}
  def set(id, level) do
    level = to_level(level)

    with %{} = sub <- subsystem(id) || {:error, :unknown_subsystem},
         true <- level == :default or level in @levels or {:error, :unknown_level} do
      modules = modules(sub)

      if level == :default,
        do: Logger.delete_module_level(modules),
        else: Logger.put_module_level(modules, level)

      Logger.info("[Logging] #{sub.id} level set to #{level} (#{length(modules)} modules)")

      :telemetry.execute([:bezgelor, :logging, :level_set], %{count: 1, modules: length(modules)}, %{
        subsystem: sub.id,
        level: level
      })

      {:ok, length(modules)}
    end
  end

  @doc """
  The current level of each subsystem: its override level, `:default` when
  none of its modules has one, `:mixed` when they differ.
  """
  @spec current() :: %{atom() => atom()}
  def current do
    overrides = Map.new(:logger.get_module_level())

    Map.new(@subsystems, fn sub ->
      levels =
        sub
        |> modules()
        |> Enum.map(&Map.get(overrides, &1, :default))
        |> Enum.uniq()

      level =
        case levels do
          [] -> :default
          [one] -> one
          _ -> :mixed
        end

      {sub.id, level}
    end)
  end

  @doc "The global level (`Logger.level/0`) and its setter."
  @spec global() :: atom()
  def global, do: Logger.level()

  @spec set_global(atom() | String.t()) :: :ok | {:error, :unknown_level}
  def set_global(level) do
    level = to_level(level)

    if level in @levels do
      Logger.configure(level: level)
      Logger.info("[Logging] global level set to #{level}")
      :telemetry.execute([:bezgelor, :logging, :level_set], %{count: 1, modules: 0}, %{subsystem: :global, level: level})
      :ok
    else
      {:error, :unknown_level}
    end
  end

  @doc """
  Apply `config :bezgelor_world, :log_levels` (a keyword list of subsystem id to
  level). Called when the telemetry supervisor starts.
  """
  @spec apply_defaults() :: :ok
  def apply_defaults do
    for {id, level} <- Application.get_env(:bezgelor_world, :log_levels, []) do
      case set(id, level) do
        {:ok, _} -> :ok
        {:error, reason} -> Logger.warning("[Logging] default level #{inspect(id)}=#{inspect(level)} ignored: #{inspect(reason)}")
      end
    end

    :ok
  end

  defp to_level(level) when is_binary(level) do
    case Enum.find([:default | @levels], &(Atom.to_string(&1) == level)) do
      nil -> :unknown
      atom -> atom
    end
  end

  defp to_level(level) when is_atom(level), do: level

  defp all_modules do
    Enum.flat_map(@apps, fn app ->
      case :application.get_key(app, :modules) do
        {:ok, modules} -> modules
        _ -> []
      end
    end)
  end
end
