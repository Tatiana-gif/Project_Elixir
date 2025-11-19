defmodule MiApp.Repo.Migrations.CreateUsuarios do
  use Ecto.Migration

  def change do
    create table(:usuarios) do
      add :usuario, :string
      add :password, :string
      add :id_persona, references(:personas, on_delete: :nothing)
      add :id_tipo, references(:tipos, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:usuarios, [:id_persona])
    create index(:usuarios, [:id_tipo])
  end
end
