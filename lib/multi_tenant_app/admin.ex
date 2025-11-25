defmodule MultiTenantApp.Admin do
  alias MultiTenantApp.Tenants.Manager

  def create_new_tenant(name, subdomain) do
    prefix = "t_" <> String.replace(subdomain, "-", "_")
    Manager.create_tenant(%{name: name, subdomain: subdomain, prefix: prefix})
  end
end
