defmodule BezgelorWorld.Handler.ActivityHandler do
  @moduledoc """
  The public event and challenge client messages, forwarded to the player's
  zone instance (`BezgelorWorld.Zone.ActivityHooks`): ClientPublicEventVote
  (NexusForever `ClientPublicEventVoteHandler`), ClientPublicEventRequestScoreboard
  (NexusForever has no handler) and ClientChallengeChoice (no NexusForever
  handler). One module per message (handlers aren't told their opcode),
  registered in `BezgelorWorld.HandlerRegistration`.
  """

  alias BezgelorProtocol.Packets.World.{ClientChallengeChoice, ClientPublicEvent}
  alias BezgelorWorld.Zone.Instance

  require Logger

  @doc false
  def dispatch(tag, kind, read, state) do
    with {:ok, message} <- read.(),
         world_id when not is_nil(world_id) <- state.session_data[:world_id],
         guid when not is_nil(guid) <- state.session_data[:entity_guid] do
      Logger.debug("[#{tag}] #{kind} from #{guid}: #{inspect(message)}")
      Instance.activity({world_id, state.session_data[:instance_id] || 1}, guid, {kind, message})
      {:ok, state}
    else
      {:error, reason} ->
        Logger.warning("[#{tag}] Could not parse #{kind}: #{inspect(reason)}")
        {:ok, state}

      _ ->
        Logger.debug("[#{tag}] #{kind} while not in the world")
        {:ok, state}
    end
  end

  defmodule Vote do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.ActivityHandler

    @impl true
    def handle(payload, state),
      do: ActivityHandler.dispatch("PublicEvent", :vote, fn -> ClientPublicEvent.read(:client_public_event_vote, payload) end, state)
  end

  defmodule Scoreboard do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.ActivityHandler

    @impl true
    def handle(payload, state),
      do:
        ActivityHandler.dispatch(
          "PublicEvent",
          :scoreboard,
          fn -> ClientPublicEvent.read(:client_public_event_request_scoreboard, payload) end,
          state
        )
  end

  defmodule ChallengeChoice do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.ActivityHandler

    @impl true
    def handle(payload, state),
      do: ActivityHandler.dispatch("Challenge", :challenge, fn -> ClientChallengeChoice.read(payload) end, state)
  end
end
