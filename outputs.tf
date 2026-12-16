output "databricks_workspace_root_dbfs_customer_managed_keys_id" {
  description = "Map of id values across all databricks_workspace_root_dbfs_customer_managed_keys, keyed the same as var.databricks_workspace_root_dbfs_customer_managed_keys except keys with no id are omitted"
  value       = { for k, v in azurerm_databricks_workspace_root_dbfs_customer_managed_key.databricks_workspace_root_dbfs_customer_managed_keys : k => v.id if v.id != null && length(v.id) > 0 }
}
output "databricks_workspace_root_dbfs_customer_managed_keys_key_vault_id" {
  description = "Map of key_vault_id values across all databricks_workspace_root_dbfs_customer_managed_keys, keyed the same as var.databricks_workspace_root_dbfs_customer_managed_keys except keys with no key_vault_id are omitted"
  value       = { for k, v in azurerm_databricks_workspace_root_dbfs_customer_managed_key.databricks_workspace_root_dbfs_customer_managed_keys : k => v.key_vault_id if v.key_vault_id != null && length(v.key_vault_id) > 0 }
}
output "databricks_workspace_root_dbfs_customer_managed_keys_key_vault_key_id" {
  description = "Map of key_vault_key_id values across all databricks_workspace_root_dbfs_customer_managed_keys, keyed the same as var.databricks_workspace_root_dbfs_customer_managed_keys except keys with no key_vault_key_id are omitted"
  value       = { for k, v in azurerm_databricks_workspace_root_dbfs_customer_managed_key.databricks_workspace_root_dbfs_customer_managed_keys : k => v.key_vault_key_id if v.key_vault_key_id != null && length(v.key_vault_key_id) > 0 }
}
output "databricks_workspace_root_dbfs_customer_managed_keys_workspace_id" {
  description = "Map of workspace_id values across all databricks_workspace_root_dbfs_customer_managed_keys, keyed the same as var.databricks_workspace_root_dbfs_customer_managed_keys except keys with no workspace_id are omitted"
  value       = { for k, v in azurerm_databricks_workspace_root_dbfs_customer_managed_key.databricks_workspace_root_dbfs_customer_managed_keys : k => v.workspace_id if v.workspace_id != null && length(v.workspace_id) > 0 }
}

