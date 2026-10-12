defmodule Bezgelor.Events.Ip do
  @moduledoc """
  IP addresses in the event stream (user decision 4): a salted hash kept
  forever, so a storm from one address can be followed across months, and the
  raw address for 30 days for investigations (`Bezgelor.Events.Retention`
  scrubs it).

  The hash is the first 16 bytes of HMAC-SHA256(salt, address bytes), as 32
  hex characters. The salt is secret and stable:

  1. `config :bezgelor_events, :ip_salt` (`EVENTS_IP_SALT` in
     `config/runtime.exs`), else
  2. a random salt generated once and kept in the `event_settings` table, else
  3. (no database yet) a per-boot random salt, with a warning: hashes from
     that boot cannot be matched with later ones.

  Changing the salt breaks the link between old and new hashes, by design.
  """

  require Logger

  @key {__MODULE__, :salt}

  @doc "Load the salt (application start). Idempotent."
  @spec init(keyword()) :: :ok
  def init(opts \\ []) do
    salt =
      Keyword.get(opts, :salt) || Application.get_env(:bezgelor_events, :ip_salt) || stored_salt(opts) ||
        boot_salt()

    :persistent_term.put(@key, salt)
    :ok
  end

  @doc "Parse an address (tuple, charlist or string) to a tuple, or nil."
  @spec parse(term()) :: :inet.ip_address() | nil
  def parse({_, _, _, _} = ip), do: ip
  def parse({_, _, _, _, _, _, _, _} = ip), do: ip
  def parse(%Postgrex.INET{address: ip}), do: ip
  def parse(ip) when is_list(ip), do: ip |> to_string() |> parse()

  def parse(ip) when is_binary(ip) do
    case :inet.parse_address(String.to_charlist(ip)) do
      {:ok, tuple} -> tuple
      _ -> nil
    end
  end

  def parse(_), do: nil

  @doc "The salted hash of an address (any form `parse/1` takes), or nil."
  @spec hash(term()) :: String.t() | nil
  def hash(ip) do
    case parse(ip) do
      nil ->
        nil

      tuple ->
        bytes = tuple |> :inet.ntoa() |> to_string()

        :crypto.mac(:hmac, :sha256, salt(), bytes)
        |> binary_part(0, 16)
        |> Base.encode16(case: :lower)
    end
  end

  @doc """
  The salted hash of any string (same salt and form as IPs), for an
  identifier that must be matchable but not readable: the email of a login
  for an unknown account.
  """
  @spec hash_value(String.t()) :: String.t()
  def hash_value(value) when is_binary(value) do
    :crypto.mac(:hmac, :sha256, salt(), String.downcase(value))
    |> binary_part(0, 16)
    |> Base.encode16(case: :lower)
  end

  defp salt do
    case :persistent_term.get(@key, nil) do
      nil ->
        init()
        :persistent_term.get(@key)

      salt ->
        salt
    end
  end

  defp stored_salt(opts) do
    if Keyword.get(opts, :persist, Application.get_env(:bezgelor_events, :persist, true)) do
      Bezgelor.Events.Settings.get_or_create("ip_salt", fn ->
        :crypto.strong_rand_bytes(32) |> Base.encode64()
      end)
    end
  rescue
    error ->
      Logger.warning("[Events] could not load the IP salt from event_settings: #{Exception.message(error)}")
      nil
  catch
    :exit, _ -> nil
  end

  defp boot_salt do
    Logger.warning("[Events] no stable IP salt (config :bezgelor_events, :ip_salt or event_settings); using a per-boot one")
    :crypto.strong_rand_bytes(32) |> Base.encode64()
  end
end
