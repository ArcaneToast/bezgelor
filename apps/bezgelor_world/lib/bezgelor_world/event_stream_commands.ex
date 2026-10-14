defmodule BezgelorWorld.EventStreamCommands do
  @moduledoc """
  `/c events` GM chat commands (the event stream's debug tier, F12):

      /c events debug on [hours]          record yourself (default 24 h)
      /c events debug off
      /c events debug <name> on [hours]   record another character
      /c events debug <name> off
      /c events debug global on [hours]   record everyone
      /c events debug global off
      /c events status                    what is on, buffer statistics

  Every toggle is written to the audit log (`events.debug_on`,
  `events.debug_off`, mirrored on the stream as `admin.action`), like the
  portal's toggle.
  """

  alias Bezgelor.Events
  alias Bezgelor.Events.Debug

  @doc "Run `/c events <args>` for the GM's session; returns the reply text."
  @spec run([String.t()], map()) :: String.t()
  def run(["debug", "global", onoff | rest], session), do: toggle(:global, "everyone", onoff, rest, session)

  def run(["debug", onoff | rest], session) when onoff in ["on", "off"] do
    case session[:character_id] do
      cid when is_integer(cid) -> toggle({:character, cid}, "you", onoff, rest, session)
      _ -> "No character."
    end
  end

  def run(["debug", name, onoff | rest], session) when onoff in ["on", "off"] do
    case BezgelorDb.Characters.get_character_by_name(name) do
      %{id: cid, name: n} -> toggle({:character, cid}, n, onoff, rest, session)
      _ -> "No character named #{name}."
    end
  end

  def run(["status" | _], _session) do
    %{global: global, characters: chars} = Debug.list()
    s = Events.stats()

    "Debug: global #{if global, do: "on", else: "off"}, characters #{inspect(Enum.map(chars, &elem(&1, 0)))}. " <>
      "Stream: #{s.written} written, #{s.pending} pending, #{s.dropped} dropped, #{s.failed} lost."
  end

  def run(_args, _session),
    do: "Usage: /c events debug on|off [hours] | /c events debug <name> on|off [hours] | /c events debug global on|off | /c events status"

  defp toggle(target, who, "on", rest, session) do
    hours =
      case rest do
        [h | _] ->
          case Float.parse(h) do
            {n, _} when n > 0 -> n
            _ -> Debug.default_hours()
          end

        [] ->
          Debug.default_hours()
      end

    case Debug.enable(target, hours: hours, by: session[:account_id], reason: "GM command") do
      {:ok, _} ->
        audit(session, "events.debug_on", target, %{hours: hours})
        "Debug recording on for #{who} for #{hours} h."

      {:error, reason} ->
        "Could not switch debug recording on: #{inspect(reason)}"
    end
  end

  defp toggle(target, who, "off", _rest, session) do
    Debug.disable(target)
    audit(session, "events.debug_off", target, %{})
    "Debug recording off for #{who}."
  end

  defp toggle(_target, _who, _onoff, _rest, _session), do: run([], %{})

  defp audit(session, action, target, details) do
    if account_id = session[:account_id] do
      {type, id} =
        case target do
          :global -> {"server", nil}
          {:character, cid} -> {"character", cid}
        end

      BezgelorDb.Authorization.log_action(%{id: account_id}, action, type, id, Map.put(details, :via, "gm_command"))
    end
  rescue
    _ -> :ok
  end
end
