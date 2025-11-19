defmodule MiApp.Repo.Migrations.CreatePersonas do
  use Ecto.Migration

  def change do
    create table(:personas) do
      add :nombre, :string
      add :apellido, :string

      timestamps(type: :utc_datetime)
    end
  end
end
