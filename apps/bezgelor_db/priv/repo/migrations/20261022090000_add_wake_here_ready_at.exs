defmodule BezgelorDb.Repo.Migrations.AddWakeHereReadyAt do
  use Ecto.Migration

  # The death flow (BezgelorWorld.Death): when the character's Wake Here
  # cooldown ends, so that logging out or changing zone does not reset it.
  # Null means Wake Here is ready.
  def change do
    alter table(:characters) do
      add :wake_here_ready_at, :utc_datetime
    end
  end
end
