defmodule MultiTenantApp.Repo.Migrations.CreateTenants do
  use Ecto.Migration

  def change do
    create table(:tenants) do
      add :name, :string
      add :subdomain, :string
      add :prefix, :string
      timestamps()
    end

    create unique_index(:tenants, [:subdomain])
    create unique_index(:tenants, [:prefix])
  end
end
