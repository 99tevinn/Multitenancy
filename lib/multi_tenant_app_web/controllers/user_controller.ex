defmodule MultiTenantAppWeb.UserController do
  use MultiTenantAppWeb, :controller

  alias MultiTenantApp.{Repo, Accounts.User}

  def index(conn, _params) do
    tenant = conn.assigns.tenant

    if tenant do
      users = Repo.all(User, prefix: tenant.prefix)
      json(conn, users)
    else
      conn
      |> send_resp(404, "Tenant not found")
    end
  end

  def create(conn, params) do
    tenant = conn.assigns.tenant
    changeset = User.changeset(%User{}, params)

    case Repo.insert(changeset, prefix: tenant) do
      {:ok, user} ->
        json(conn, user)

      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{errors: changeset})
    end
  end
end
