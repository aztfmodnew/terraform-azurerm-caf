output "id" {
  description = "The ID of the NetApp Backup Policy."
  value       = azurerm_netapp_backup_policy.backup_policy.id
}

output "name" {
  description = "The name of the NetApp Backup Policy."
  value       = azurerm_netapp_backup_policy.backup_policy.name
}
