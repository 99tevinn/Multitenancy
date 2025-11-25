defmodule MultiTenantApp.Tenants.Tenant do
  use Ecto.Schema
  import Ecto.Changeset

  schema "tenants" do
    field :name, :string
    field :subdomain, :string
    field :prefix, :string
    timestamps()
  end

  def changeset(tenant, attrs) do
    tenant
    |> cast(attrs, [:name, :subdomain, :prefix])
    |> validate_required([:subdomain, :prefix])
    |> unique_constraint(:subdomain)
    |> unique_constraint(:prefix)
  end
end
