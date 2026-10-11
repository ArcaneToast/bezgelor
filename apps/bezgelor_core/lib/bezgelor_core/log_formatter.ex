defmodule BezgelorCore.LogFormatter do
  @moduledoc """
  Custom log formatter that only shows the metadata separator when metadata exists.

  Format: `$time [$level] $message` or `$time [$level] $message | metadata` when user context exists.

  The context is, in this order and only the parts that are set: the account
  email, the character name, the connection id, then `zone=<zone_id>/<instance_id>`
  for a zone process, `svc=<name>` for a realm-wide service and `script=<name>`
  while a zone script hook runs. `config :logger, :default_formatter, metadata:`
  must list the keys (`:account`, `:char`, `:conn_id`, `:zone_id`, `:instance_id`,
  `:service`, `:script`); see `config/config.exs`.

  For machine-readable output use `BezgelorCore.LogFormatter.JSON`.
  """

  @doc """
  Format a log message with conditional metadata separator.
  """
  def format(level, message, timestamp, metadata) do
    time = format_time(timestamp)
    message = IO.chardata_to_string(message)
    level_str = to_string(level)

    # Only include metadata we care about (user context)
    user_metadata = format_metadata(metadata)

    if user_metadata == "" do
      "#{time} [#{level_str}] #{message}\n"
    else
      "#{time} [#{level_str}] #{message} | #{user_metadata}\n"
    end
  rescue
    _ -> "#{inspect(timestamp)} [#{level}] #{message} #{inspect(metadata)}\n"
  end

  defp format_time({date, {hour, minute, second, millisecond}}) do
    {year, month, day} = date

    :io_lib.format("~4..0B-~2..0B-~2..0B ~2..0B:~2..0B:~2..0B.~3..0B", [
      year,
      month,
      day,
      hour,
      minute,
      second,
      millisecond
    ])
    |> IO.iodata_to_binary()
  end

  defp format_metadata(metadata) do
    # User context first (values only), then the process context (labelled).
    user =
      [:account, :char, :conn_id]
      |> Enum.map(fn key -> Keyword.get(metadata, key) end)
      |> Enum.reject(&is_nil/1)
      |> Enum.map(&to_string/1)

    process =
      [zone(metadata), labelled("svc", metadata[:service]), labelled("script", metadata[:script])]
      |> Enum.reject(&is_nil/1)

    Enum.join(user ++ process, ", ")
  end

  defp zone(metadata) do
    case {metadata[:zone_id], metadata[:instance_id]} do
      {nil, _} -> nil
      {zone, nil} -> "zone=#{zone}"
      {zone, instance} -> "zone=#{zone}/#{instance}"
    end
  end

  defp labelled(_label, nil), do: nil
  defp labelled(label, value), do: "#{label}=#{value}"
end
