variable "key_vault" {
  description = "creating key vault"
  type = map(object({
    kv_name = string
    location = string
    rg_name  = string
    enabled_for_disk_encryption = optional(bool)
    soft_delete_retention_days  = optional(number)
    purge_protection_enabled    = optional(bool)
    sku_name                    = optional(string)

  }))
}
