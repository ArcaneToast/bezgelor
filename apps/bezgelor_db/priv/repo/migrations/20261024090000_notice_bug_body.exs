defmodule BezgelorDb.Repo.Migrations.NoticeBugBody do
  @moduledoc """
  The starting bug reminder's body no longer repeats the command its title already gives: in
  chat a notice reads `Title: body`, which showed "Type /c bug in chat" twice. The title stays as
  it is, since the character select box shows titles alone. Only the seeded text is changed; a
  notice an admin has already rewritten is left alone.
  """
  use Ecto.Migration

  @title "Found a bug? Type /c bug in chat"
  @old_body "Type /c bug in chat and answer a few short questions. We see where you are, your quest and " <>
              "your target, and we write back when it is fixed."
  @new_body "You'll answer a few short questions. We see where you are, your quest and your target, and " <>
              "we write back when it is fixed."

  def up, do: swap(@old_body, @new_body, 1)
  def down, do: swap(@new_body, @old_body, -1)

  defp swap(from_body, to_body, version_step) do
    execute(fn ->
      repo().query!(
        """
        UPDATE notices
        SET body = $3, version = GREATEST(version + $4, 1), updated_at = now()
        WHERE kind = 'reminder' AND title = $1 AND body = $2
        """,
        [@title, from_body, to_body, version_step]
      )
    end)
  end
end
