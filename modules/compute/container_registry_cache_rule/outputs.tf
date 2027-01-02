output "id" {
  description = "The ID of the Container Registry Cache Rule."
  value       = azurerm_container_registry_cache_rule.cache_rule.id
}

output "name" {
  description = "The name of the Container Registry Cache Rule."
  value       = azurerm_container_registry_cache_rule.cache_rule.name
}

output "credential_set_id" {
  description = "The ID of the inline Container Registry Credential Set, if created."
  value       = try(azurerm_container_registry_credential_set.credential_set[0].id, null)
}
