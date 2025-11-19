defmodule MiApp.Repo.Migrations.CreateTipos do
  use Ecto.Migration

  def change do
    create table(:tipos) do
      add :cargo, :string

      timestamps(type: :utc_datetime)
    end
  end
end
