defmodule MiApp.Usuario do
  use Ecto.Schema
  import Ecto.Changeset

  schema "usuarios" do
    field :usuario, :string
    field :password, :string
    field :id_persona, :id
    field :id_tipo, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(usuario, attrs) do
    usuario
    |> cast(attrs, [:usuario, :password])
    |> validate_required([:usuario, :password])
  end
end
