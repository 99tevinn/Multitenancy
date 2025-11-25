defmodule MultiTenantApp.Tenants.Manager do
  alias MultiTenantApp.Repo
  alias MultiTenantApp.Tenants.Tenant
  @migrations_path "priv/repo/migrations"

  @doc """
  Create a new tenant with a database schema, run migrations, and store it in the public.tenants table.

  Returns {:ok, tenant} on success or {:error, reason} on failure.
  """
  def create_tenant(attrs) do
    # Insert tenant
    tenant =
      %Tenant{}
      |> Tenant.changeset(attrs)
      |> Repo.insert!()

    # Create schema outside of transaction
    create_schema!(tenant.prefix)

    # Run migrations now that schema exists
    run_migrations!(tenant.prefix)

    {:ok, tenant}
  end

  def update_tenant(%Tenant{} = tenant, attrs) do
    tenant
    |> Tenant.changeset(attrs)
    |> Repo.update()
  end

  def delete_tenant(%Tenant{} = tenant) do
    Repo.delete(tenant)
  end

  defp create_schema!(prefix) do
    # Use string interpolation here is safe as we control prefix values
    sql = "CREATE SCHEMA IF NOT EXISTS #{prefix};"
    Repo.query!(sql)
  end

  defp run_migrations!(prefix) do
    Ecto.Migrator.run(Repo, @migrations_path, :up, all: true, prefix: prefix)
  end

  @doc """
  Returns a list of all tenants.
  """
  def list_tenants, do: Repo.all(Tenant)

  @doc """
  Get tenant by subdomain.
  """
  def get_by_subdomain(subdomain), do: Repo.get_by(Tenant, subdomain: subdomain)

  @doc """
  Run migrations for all tenants in the tenants table.
  Useful when adding a new migration and you want it applied to every tenant.
  """
  def migrate_all_tenants do
    list_tenants()
    |> Enum.each(&run_migrations!(&1.prefix))
  end
end
