defmodule MultiTenantApp.TenantRepo do
  alias MultiTenantApp.Repo

  def all(queryable, prefix), do: Repo.all(queryable, prefix: prefix)
  def get(queryable, id, prefix), do: Repo.get(queryable, id, prefix: prefix)
  def insert(changeset, prefix), do: Repo.insert(changeset, prefix: prefix)
  def update(changeset, prefix), do: Repo.update(changeset, prefix: prefix)
  def delete(struct, prefix), do: Repo.delete(struct, prefix: prefix)
  # add others as needed...
end
