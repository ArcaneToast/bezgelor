defmodule BezgelorWorld.GmGuard do
  @moduledoc """
  Boot check for `config :bezgelor_world, gm_commands_for_all: true`.

  With the switch on, every account may run every admin command
  (`BezgelorWorld.Handler.ClientChatHandler`). `config/dev.exs` turns it on for the development setup.
  Outside dev and test (`config :bezgelor_world, :config_env`, set from `config_env()` in
  `config/config.exs`) the world server refuses to start with it on, so a public server cannot run with
  everyone an administrator by accident. `BEZGELOR_ALLOW_GM_FOR_ALL=1` allows it for a private test
  server and logs a warning at boot. In dev the check logs one warning at boot.
  """
  require Logger

  @escape_var "BEZGELOR_ALLOW_GM_FOR_ALL"

  @doc "Runs the check from the application config and environment; raises when the server must not start."
  @spec enforce!() :: :ok
  def enforce! do
    env = Application.get_env(:bezgelor_world, :config_env, :prod)
    flag = Application.get_env(:bezgelor_world, :gm_commands_for_all, false) == true
    allow = System.get_env(@escape_var) in ["1", "true"]

    case check(env, flag, allow) do
      :ok -> :ok
      {:warn, msg} -> Logger.warning(msg)
      {:error, msg} -> raise msg
    end

    :ok
  end

  @doc "Decides what the boot does for an environment, the switch and the escape hatch."
  @spec check(atom(), boolean(), boolean()) ::
          :ok | {:warn, String.t()} | {:error, String.t()}
  def check(_env, false, _allow), do: :ok
  def check(:test, true, _allow), do: :ok

  # Development keeps the switch (config/dev.exs), but says so as a warning, once at boot, so a
  # server started with the dev config by mistake is noticed in its log.
  def check(:dev, true, _allow),
    do:
      {:warn,
       "gm_commands_for_all is on: every account can run every admin command, unchecked and " <>
         "unaudited. This is the development setup only (config/dev.exs); a release refuses to " <>
         "start with it."}

  def check(env, true, true),
    do:
      {:warn,
       "gm_commands_for_all is on in #{env} and #{@escape_var} is set: every account can run every " <>
         "admin command. Use this on a private test server only."}

  def check(env, true, false),
    do:
      {:error,
       "refusing to start: `config :bezgelor_world, gm_commands_for_all: true` is on in #{env}, which makes " <>
         "every account an administrator. Remove the setting (or set it to false) in your configuration. " <>
         "For a private test server only, set #{@escape_var}=1 to allow it."}
end
