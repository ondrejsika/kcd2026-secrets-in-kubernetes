resource "vault_mount" "kv2-secret" {
  path = "secret"
  type = "kv-v2"
}
