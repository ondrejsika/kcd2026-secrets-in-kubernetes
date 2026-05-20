resource "vault_kubernetes_auth_backend_role" "vault_backup" {
  backend                          = vault_auth_backend.kubernetes.path
  role_name                        = "vault-backup"
  bound_service_account_names      = ["vault-backup"]
  bound_service_account_namespaces = ["vault-backup"]
  token_policies = [
    vault_policy.raft_snapshot.name,
  ]
  token_ttl = 3600
}

resource "vault_policy" "raft_snapshot" {
  name   = "raft_snapshot_policy"
  policy = <<EOT
path "sys/storage/raft/snapshot" {
  capabilities = ["read"]
}
EOT
}
