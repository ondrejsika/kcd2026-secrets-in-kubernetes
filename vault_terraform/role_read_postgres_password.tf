resource "vault_kubernetes_auth_backend_role" "read_postgres_password" {
  backend                          = vault_auth_backend.kubernetes.path
  role_name                        = "read-postgres-password"
  bound_service_account_names      = ["default"]
  bound_service_account_namespaces = ["default", "example1", "postgres"]
  token_policies = [
    vault_policy.read_postgres_password.name,
  ]
  token_ttl = 3600
}

resource "vault_policy" "read_postgres_password" {
  name = "read_postgres_password"

  policy = <<EOT
path "secret/metadata/kubernetes/minikube/postgres" {
  capabilities = ["list", "read"]
}
path "secret/data/kubernetes/minikube/postgres" {
  capabilities = ["read", "list"]
}
EOT
}
