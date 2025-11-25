defmodule MultiTenantApp.MultiTenant do
  alias MultiTenantApp.Repo
  alias MultiTenantApp.Accounts.User

  # List all users for a tenant
  def all_users(tenant_prefix) do
    Repo.all(User, prefix: tenant_prefix)
  end

  # Add user to a tenant
  def add_user(tenant_prefix, attrs) do
    %User{}
    |> User.changeset(attrs)
    |> Repo.insert(prefix: tenant_prefix)
  end

  # Create a tenant schema dynamically
  def create_tenant_schema(tenant_prefix) do
    sql = "CREATE SCHEMA IF NOT EXISTS #{tenant_prefix};"
    Repo.query!(sql)
  end
end
