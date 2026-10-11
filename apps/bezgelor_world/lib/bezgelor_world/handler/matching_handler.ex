defmodule BezgelorWorld.Handler.MatchingHandler do
  @moduledoc """
  The group finder's client messages (NexusForever `Handler/Matching`, 9
  handlers, plus the ones it has models for and no handler: the party queues,
  QueueLeaveAsGroup, replacements and votes): parsed with
  `BezgelorProtocol.Packets.World.ClientMatching` and handed to
  `BezgelorWorld.Matching`. One module per message (handlers aren't told their
  opcode), registered in `BezgelorWorld.HandlerRegistration`.
  """

  alias BezgelorProtocol.Packets.World.ClientMatching

  require Logger

  @doc false
  def dispatch(opcode, payload, state, fun) do
    case ClientMatching.read(opcode, payload) do
      {:ok, message} ->
        Logger.debug("[Matching] #{opcode} from #{state.session_data[:character_name]}: #{inspect(message)}")
        fun.(message)

      {:error, reason} ->
        Logger.warning("[Matching] could not parse #{opcode}: #{inspect(reason)}")
    end

    {:ok, state}
  end

  defmodule Queue do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_queue, payload, state, fn msg -> Matching.queue(state, msg, kind: :maps, party?: false) end)
    end
  end

  defmodule QueueParty do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_queue_party, payload, state, fn msg -> Matching.queue(state, msg, kind: :maps, party?: true) end)
    end
  end

  defmodule QueueRandom do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_queue_random, payload, state, fn msg -> Matching.queue(state, msg, kind: :random, party?: false) end)
    end
  end

  defmodule QueueRandomParty do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_queue_random_party, payload, state, fn msg -> Matching.queue(state, msg, kind: :random, party?: true) end)
    end
  end

  defmodule QueueLeave do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_queue_leave, payload, state, fn msg -> Matching.leave_queue(state, msg.match_type) end)
    end
  end

  defmodule QueueLeaveAsGroup do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_queue_leave_as_group, payload, state, fn msg -> Matching.leave_queue(state, msg.match_type) end)
    end
  end

  defmodule QueueLeaveAll do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_queue_leave_all, payload, state, fn _msg -> Matching.leave_queue(state, :all) end)
    end
  end

  defmodule RoleCheckResponse do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_role_check_response, payload, state, fn msg -> Matching.role_check_response(state, msg) end)
    end
  end

  defmodule ReadyResponse do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_match_ready_response, payload, state, fn msg -> Matching.ready_response(state, msg) end)
    end
  end

  defmodule TransferIntoMatch do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_transfer_into_match, payload, state, fn _msg -> Matching.transfer_into(state) end)
    end
  end

  defmodule MatchLeave do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_match_leave, payload, state, fn _msg -> Matching.leave_match(state) end)
    end
  end

  defmodule LookForReplacements do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_match_initiate_looking_for_replacements, payload, state, fn msg -> Matching.look_for_replacements(state, msg) end)
    end
  end

  defmodule StopLookingForReplacements do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_stop_looking_for_replacements, payload, state, fn _msg -> Matching.stop_looking(state) end)
    end
  end

  defmodule InitiateVoteKick do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_match_initiate_vote_to_kick, payload, state, fn msg -> Matching.vote_kick(state, msg) end)
    end
  end

  defmodule CastVoteKick do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_match_cast_vote_kick, payload, state, fn msg -> Matching.cast_vote_kick(state, msg) end)
    end
  end

  defmodule InitiateVoteDisband do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_match_initiate_vote_to_surrender, payload, state, fn _msg -> Matching.vote_disband(state) end)
    end
  end

  defmodule CastVoteDisband do
    @moduledoc false
    @behaviour BezgelorProtocol.Handler
    alias BezgelorWorld.Handler.MatchingHandler
    alias BezgelorWorld.Matching

    @impl true
    def handle(payload, state) do
      MatchingHandler.dispatch(:client_matching_match_cast_vote_surrender, payload, state, fn msg -> Matching.cast_vote_disband(state, msg) end)
    end
  end
end
