defmodule MiApp.Persona do
  use Ecto.Schema
  import Ecto.Changeset

  schema "personas" do
    field :nombre, :string
    field :apellido, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(persona, attrs) do
    persona
    |> cast(attrs, [:nombre, :apellido])
    |> validate_required([:nombre, :apellido])
  end
end
