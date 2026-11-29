defmodule BezgelorPortalWeb.ClientIp do
  @moduledoc """
  The address of the visitor behind a LiveView socket, for rate limits.

  The portal listens on loopback behind Caddy (deploy/caddy-site.tmpl), so the socket's peer is
  always the proxy and every visitor would share one address. Caddy sets `X-Forwarded-For` to the
  real client and overwrites any value the client sent, so when (and only when) the peer is
  loopback the first address of that header is the client. From any other peer the header is
  ignored, since anyone can send it.

  Without this, every visitor counted against one shared bucket: the registration limit of 5 per
  hour was 5 sign-ups per hour for the whole site.
  """

  @doc """
  The client's address as text, from the socket's `:peer_data` and `:x_headers` connect info.
  Returns `"unknown"` when neither gives an address.
  """
  @spec from_connect_info(map() | nil, [{String.t(), String.t()}] | nil) :: String.t()
  def from_connect_info(peer_data, x_headers) do
    peer = peer_address(peer_data)

    case peer do
      nil -> "unknown"
      address -> if loopback?(address), do: forwarded(x_headers) || format(address), else: format(address)
    end
  end

  defp peer_address(%{address: address}) when is_tuple(address), do: address
  defp peer_address(_), do: nil

  defp loopback?({127, _, _, _}), do: true
  defp loopback?({0, 0, 0, 0, 0, 0, 0, 1}), do: true
  defp loopback?(_), do: false

  # The first address in X-Forwarded-For, when it parses as an address.
  defp forwarded(x_headers) when is_list(x_headers) do
    with {_, value} <- Enum.find(x_headers, fn {name, _} -> String.downcase(name) == "x-forwarded-for" end),
         first = value |> String.split(",") |> hd() |> String.trim(),
         {:ok, address} <- :inet.parse_address(String.to_charlist(first)) do
      format(address)
    else
      _ -> nil
    end
  end

  defp forwarded(_), do: nil

  defp format(address), do: address |> :inet.ntoa() |> to_string()
end
