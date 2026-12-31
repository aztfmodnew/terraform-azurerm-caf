output "id" {
  description = "The ID of the Search Service."
  value       = azurerm_search_service.search_service.id
}

output "name" {
  description = "The name of the Search Service."
  value       = azurerm_search_service.search_service.name
}

output "location" {
  description = "The Azure location of the Search Service."
  value       = azurerm_search_service.search_service.location
}

output "tags" {
  description = "The tags assigned to the Search Service."
  value       = azurerm_search_service.search_service.tags
}

output "endpoint" {
  description = "The endpoint used to connect to the Search Service."
  value       = azurerm_search_service.search_service.endpoint
}

output "identity" {
  description = "The Managed Service Identity block of the Search Service."
  value       = azurerm_search_service.search_service.identity
}

output "rbac_id" {
  description = "The SystemAssigned principal ID of the Search Service (if enabled)."
  value       = try(azurerm_search_service.search_service.identity[0].principal_id, null)
}

output "private_endpoints" {
  description = "Map of Private Endpoints created for the Search Service."
  value       = module.private_endpoint
}
