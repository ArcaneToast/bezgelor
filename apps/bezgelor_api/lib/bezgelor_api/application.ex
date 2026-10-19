defmodule BezgelorApi.Application do
  @moduledoc """
  OTP Application for the REST API server.

  ## Overview

  The API server provides HTTP endpoints for:
  - Server status monitoring
  - Zone information
  - Player statistics

  Listens on port 4002 by default (port 4000 is used by the portal).

  ## Configuration

  Configure in `config/config.exs` or environment variables:

      config :bezgelor_api,
        port: 4002,
        # optional: the address to listen on (default: every interface)
        ip: {127, 0, 0, 1}

  In production `API_PORT` and `API_IP` set them (config/runtime.exs).
  """

  use Application

  require Logger

  @impl true
  def start(_type, _args) do
    port = Application.get_env(:bezgelor_api, :port, 4002)
    ip = Application.get_env(:bezgelor_api, :ip)
    start_server = Application.get_env(:bezgelor_api, :start_server, true)

    children =
      if start_server do
        Logger.info("Starting API Server on port #{port}")

        [
          {Plug.Cowboy,
           scheme: :http,
           plug: BezgelorApi.Router,
           options: [port: port] ++ if(ip, do: [ip: ip], else: [])}
        ]
      else
        Logger.info("API Server disabled (start_server: false)")
        []
      end

    opts = [strategy: :one_for_one, name: BezgelorApi.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
