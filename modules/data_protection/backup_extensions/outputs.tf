output "customer_managed_key_id" {
  description = "The ID of the Backup Vault Customer Managed Key association, if configured."
  value       = try(azurerm_data_protection_backup_vault_customer_managed_key.cmk[0].id, null)
}

output "kubernetes_cluster_policies" {
  description = "Map of AKS Backup Policies."
  value       = { for k, v in azurerm_data_protection_backup_policy_kubernetes_cluster.aks : k => { id = v.id, name = v.name } }
}

output "kubernetes_cluster_instances" {
  description = "Map of AKS Backup Instances."
  value       = { for k, v in azurerm_data_protection_backup_instance_kubernetes_cluster.aks : k => { id = v.id, name = v.name } }
}

output "postgresql_flexible_server_policies" {
  description = "Map of PostgreSQL Flexible Server Backup Policies."
  value       = { for k, v in azurerm_data_protection_backup_policy_postgresql_flexible_server.pg : k => { id = v.id, name = v.name } }
}

output "postgresql_flexible_server_instances" {
  description = "Map of PostgreSQL Flexible Server Backup Instances."
  value       = { for k, v in azurerm_data_protection_backup_instance_postgresql_flexible_server.pg : k => { id = v.id, name = v.name } }
}

output "mysql_flexible_server_policies" {
  description = "Map of MySQL Flexible Server Backup Policies."
  value       = { for k, v in azurerm_data_protection_backup_policy_mysql_flexible_server.mysql : k => { id = v.id, name = v.name } }
}

output "mysql_flexible_server_instances" {
  description = "Map of MySQL Flexible Server Backup Instances."
  value       = { for k, v in azurerm_data_protection_backup_instance_mysql_flexible_server.mysql : k => { id = v.id, name = v.name } }
}

output "cosmosdb_account_policies" {
  description = "Map of Cosmos DB Account Backup Policies."
  value       = { for k, v in azurerm_data_protection_backup_policy_cosmosdb_account.cosmos : k => { id = v.id, name = v.name } }
}

output "cosmosdb_account_instances" {
  description = "Map of Cosmos DB Account Backup Instances."
  value       = { for k, v in azurerm_data_protection_backup_instance_cosmosdb_account.cosmos : k => { id = v.id, name = v.name } }
}

output "data_lake_storage_policies" {
  description = "Map of ADLS Gen2 Backup Policies."
  value       = { for k, v in azurerm_data_protection_backup_policy_data_lake_storage.adls : k => { id = v.id, name = v.name } }
}

output "data_lake_storage_instances" {
  description = "Map of ADLS Gen2 Backup Instances."
  value       = { for k, v in azurerm_data_protection_backup_instance_data_lake_storage.adls : k => { id = v.id, name = v.name } }
}
