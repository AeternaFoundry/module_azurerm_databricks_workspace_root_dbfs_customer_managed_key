variable "databricks_workspace_root_dbfs_customer_managed_keys" {
  description = <<EOT
Map of databricks_workspace_root_dbfs_customer_managed_keys, attributes below
Required:
    - key_vault_key_id
    - workspace_id
Optional:
    - key_vault_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    key_vault_key_id = string
    workspace_id     = string
    key_vault_id     = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.databricks_workspace_root_dbfs_customer_managed_keys : (
        can(regex("^(/[^/]+/[^/]+)+$", v.workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

