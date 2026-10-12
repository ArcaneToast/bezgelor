defmodule BezgelorWorld.Housing.Invites do
  @moduledoc """
  Pending neighbour invites, realm-wide (`BezgelorWorld.Housing.Neighbours`):
  one per invited character, which ClientHousingNeighbourInviteResponse (one
  bit, no identity) answers. An invite runs out after
  `Neighbours.invite_timeout_ms/0` and the inviter is told. In memory only: a
  server restart forgets pending invites, as the client's own does on relog.
  """

  use GenServer

  require Logger

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: __MODULE__)

  @doc "Store an invite for `target_id` (`{:error, :pending}` when one is already waiting)."
  @spec put(integer(), map()) :: :ok | {:error, :pending}
  def put(target_id, invite), do: call({:put, target_id, invite}, {:error, :unavailable})

  @doc "Take (and forget) `target_id`'s pending invite, or nil."
  @spec take(integer()) :: map() | nil
  def take(target_id), do: call({:take, target_id}, nil)

  @doc "`target_id`'s pending invite without taking it, or nil."
  @spec peek(integer()) :: map() | nil
  def peek(target_id), do: call({:peek, target_id}, nil)

  defp call(msg, default) do
    GenServer.call(__MODULE__, msg)
  catch
    :exit, _ -> default
  end

  @impl true
  def init(_opts) do
    Logger.metadata(service: :housing_invites)
    {:ok, %{}}
  end

  @impl true
  def handle_call({:put, target_id, invite}, _from, state) do
    if Map.has_key?(state, target_id) do
      {:reply, {:error, :pending}, state}
    else
      token = make_ref()

      Process.send_after(
        self(),
        {:expire, target_id, token},
        BezgelorWorld.Housing.Neighbours.invite_timeout_ms()
      )

      {:reply, :ok, Map.put(state, target_id, Map.put(invite, :token, token))}
    end
  end

  def handle_call({:take, target_id}, _from, state) do
    {invite, state} = Map.pop(state, target_id)
    {:reply, invite, state}
  end

  def handle_call({:peek, target_id}, _from, state),
    do: {:reply, Map.get(state, target_id), state}

  @impl true
  def handle_info({:expire, target_id, token}, state) do
    case Map.get(state, target_id) do
      %{token: ^token} = invite ->
        Task.start(fn -> BezgelorWorld.Housing.Neighbours.timed_out(target_id, invite) end)
        {:noreply, Map.delete(state, target_id)}

      _ ->
        {:noreply, state}
    end
  end

  def handle_info(_msg, state), do: {:noreply, state}
end
