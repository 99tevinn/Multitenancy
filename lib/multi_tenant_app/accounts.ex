defmodule MultiTenantApp.Accounts do
  alias MultiTenantApp.Repo
  alias MultiTenantApp.Accounts.User

  # list users for tenant prefix
  def list_users(prefix) do
    Repo.all(User, prefix: prefix)
  end

  def get_user!(id, prefix) do
    Repo.get!(User, id, prefix: prefix)
  end

  def create_user(attrs, prefix) do
    %User{}
    |> User.changeset(attrs)
    |> Repo.insert(prefix: prefix)
  end

  def update_user(%User{} = user, attrs, prefix) do
    user
    |> User.changeset(attrs)
    |> Repo.update(prefix: prefix)
  end

  def delete_user(%User{} = user, prefix) do
    Repo.delete(user, prefix: prefix)
  end
end
