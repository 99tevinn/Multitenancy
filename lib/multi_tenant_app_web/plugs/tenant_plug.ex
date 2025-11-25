defmodule MultiTenantAppWeb.Plugs.TenantPlug do
  import Plug.Conn
  alias MultiTenantApp.Tenants.Manager
  alias MultiTenantApp.TenantContext

  def init(opts), do: opts

  def call(conn, _opts) do
    tenant_subdomain = conn.params["tenant"]
    tenant = Manager.get_by_subdomain(tenant_subdomain)

    case tenant do
      %{} = t ->
        TenantContext.put_prefix(t.prefix)
        assign(conn, :tenant, t)

      nil ->
        TenantContext.put_prefix("public")
        assign(conn, :tenant, nil)
    end
  end
end
