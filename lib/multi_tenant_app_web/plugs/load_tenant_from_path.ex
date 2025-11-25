defmodule MultiTenantAppWeb.Plugs.LoadTenantFromPath do
  import Plug.Conn
  alias MultiTenantApp.Tenants.Manager

  def init(opts), do: opts

  def call(%Plug.Conn{params: %{"tenant" => tenant}} = conn, _opts) do
    case Manager.get_by_subdomain(tenant) do
      nil ->
        conn
        |> send_resp(404, "Tenant not found")
        |> halt()

      _tenant ->
        assign(conn, :tenant, tenant)
    end
  end

  def call(conn, _opts) do
    conn
    |> send_resp(400, "Tenant missing in URL")
    |> halt()
  end
end
