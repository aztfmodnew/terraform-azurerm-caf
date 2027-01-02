output "id" {
  description = "The ID of the Data Protection Resource Guard."
  value       = azurerm_data_protection_resource_guard.guard.id
}

output "name" {
  description = "The name of the Data Protection Resource Guard."
  value       = azurerm_data_protection_resource_guard.guard.name
}

output "vault_associations" {
  description = "Map of Backup Vault Resource Guard associations."
  value = {
    for k, v in azurerm_data_protection_backup_vault_resource_guard_association.association : k => {
      id = v.id
    }
  }
}
