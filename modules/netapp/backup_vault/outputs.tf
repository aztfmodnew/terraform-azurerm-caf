output "id" {
  description = "The ID of the NetApp Backup Vault."
  value       = azurerm_netapp_backup_vault.backup_vault.id
}

output "name" {
  description = "The name of the NetApp Backup Vault."
  value       = azurerm_netapp_backup_vault.backup_vault.name
}
