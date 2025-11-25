defmodule MultiTenantApp.TenantContext do
  alias MultiTenantApp.Repo

  # Gets the prefix from the process dictionary.
  def current_prefix do
    Process.get(:tenant_prefix) || "public"
  end

  def put_prefix(prefix) do
    Process.put(:tenant_prefix, prefix)
  end

  # --- Helper wrappers ---

  def get(schema, id) do
    Repo.get(schema, id, prefix: current_prefix())
  end

  def get_by(schema, clauses) do
    Repo.get_by(schema, clauses, prefix: current_prefix())
  end

  def all(query) do
    Repo.all(query, prefix: current_prefix())
  end

  def insert(changeset) do
    Repo.insert(changeset, prefix: current_prefix())
  end

  def update(changeset) do
    Repo.update(changeset, prefix: current_prefix())
  end

  def delete(struct) do
    Repo.delete(struct, prefix: current_prefix())
  end
end
