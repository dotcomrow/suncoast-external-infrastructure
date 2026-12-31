resource "vault_kv_secret_v2" "directus_db_tunnel_host" {
  mount = "secret"
  name  = "directus_db_tunnel_host"

  data_json = jsonencode({
    value                   = local.db_host
    host                    = local.db_host
    directus_db_tunnel_host = local.db_host
  })
}

resource "vault_kv_secret_v2" "directus_db_ssh_tunnel_host" {
  mount = "secret"
  name  = "directus_db_ssh_tunnel_host"

  data_json = jsonencode({
    value                       = local.db_host
    host                        = local.db_host
    directus_db_ssh_tunnel_host = local.db_host
  })
}

variable "oracle_postgresql_ssh_host_public_key" {
  description = "Verified Ed25519 host public key for the Oracle PostgreSQL VM, in OpenSSH type and base64 format."
  type        = string
  default     = null

  validation {
    condition = var.oracle_postgresql_ssh_host_public_key == null ? true : can(regex(
      "^ssh-ed25519 [A-Za-z0-9+/]+={0,2}$",
      trimspace(var.oracle_postgresql_ssh_host_public_key)
    ))
    error_message = "Provide the trusted SSH Ed25519 host public key as ssh-ed25519 followed by its base64 key, without a comment."
  }
}

resource "vault_kv_secret_v2" "directus_db_ssh_known_hosts" {
  count = var.oracle_postgresql_ssh_host_public_key == null ? 0 : 1
  mount = "secret"
  name  = "directus_db_ssh_known_hosts"

  data_json = jsonencode({
    value = format("%s %s", local.db_host, trimspace(var.oracle_postgresql_ssh_host_public_key))
  })
}
