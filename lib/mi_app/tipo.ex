defmodule MiApp.Tipo do
  use Ecto.Schema
  import Ecto.Changeset

  schema "tipos" do
    field :cargo, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(tipo, attrs) do
    tipo
    |> cast(attrs, [:cargo])
    |> validate_required([:cargo])
  end
end
