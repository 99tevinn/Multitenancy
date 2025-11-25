defmodule MultiTenantApp.Repo do
  use Ecto.Repo,
    otp_app: :multi_tenant_app,
    adapter: Ecto.Adapters.Postgres
end
