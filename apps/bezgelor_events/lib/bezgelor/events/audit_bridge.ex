defmodule Bezgelor.Events.AuditBridge do
  @moduledoc """
  Admin actions in the stream (`admin.action`), mirroring the audit log.

  `BezgelorDb.Authorization.log_action/6` is the one place every portal
  admin action is recorded, but bezgelor_db sits below this app and cannot
  call `emit/2`. It fires `[:bezgelor, :admin, :audit]` after the insert;
  this handler turns it into `emit(:admin_action, ...)` in the same process.
  The audit log stays the authoritative record (with its own retention and
  details); the stream row carries the action, the target and the admin.
  """

  @handler "bezgelor-events-audit-bridge"

  @doc "Attach the handler (application start)."
  @spec attach() :: :ok
  def attach do
    :telemetry.detach(@handler)
    :ok = :telemetry.attach(@handler, [:bezgelor, :admin, :audit], &__MODULE__.handle/4, nil)
  end

  @doc false
  def handle(_event, _measurements, meta, _config) do
    target_character = if meta[:target_type] == "character", do: meta[:target_id]

    Bezgelor.Events.emit(:admin_action, %{
      account_id: meta[:admin_account_id],
      character_id: nil,
      participant_character_ids: List.wrap(target_character),
      action: meta[:action],
      target_type: meta[:target_type],
      target_id: meta[:target_id]
    })
  end
end
