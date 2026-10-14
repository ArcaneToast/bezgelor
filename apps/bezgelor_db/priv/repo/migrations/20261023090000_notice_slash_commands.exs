defmodule BezgelorDb.Repo.Migrations.NoticeSlashCommands do
  @moduledoc """
  The starting bug reminder names the `/c bug` command instead of `!bug`: players now type
  commands with the client's own `/c` (`!` in chat keeps working, but pressing `!` outside the
  chat box fires an action bar slot). Only the seeded text is changed; a notice an admin has
  already rewritten is left alone. Research: docs/research/2026-10-14-slash-commands.md.
  """
  use Ecto.Migration

  @old_title "Found a bug? Type !bug in chat"
  @old_body "Type !bug in chat and answer a few short questions. We see where you are, your quest and " <>
              "your target, and we write back when it is fixed."
  @new_title "Found a bug? Type /c bug in chat"
  @new_body "Type /c bug in chat and answer a few short questions. We see where you are, your quest and " <>
              "your target, and we write back when it is fixed."

  def up, do: swap(@old_title, @old_body, @new_title, @new_body, 1)
  def down, do: swap(@new_title, @new_body, @old_title, @old_body, -1)

  defp swap(from_title, from_body, to_title, to_body, version_step) do
    execute(fn ->
      repo().query!(
        """
        UPDATE notices
        SET title = $3, body = $4, version = GREATEST(version + $5, 1), updated_at = now()
        WHERE kind = 'reminder' AND title = $1 AND body = $2
        """,
        [from_title, from_body, to_title, to_body, version_step]
      )
    end)
  end
end
