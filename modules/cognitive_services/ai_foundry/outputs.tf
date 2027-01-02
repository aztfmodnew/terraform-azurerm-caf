output "id" {
  description = "The ID of the AI Foundry Hub."
  value       = azurerm_ai_foundry.hub.id
}

output "name" {
  description = "The name of the AI Foundry Hub."
  value       = azurerm_ai_foundry.hub.name
}

output "discovery_url" {
  description = "The discovery URL of the AI Foundry Hub."
  value       = azurerm_ai_foundry.hub.discovery_url
}

output "workspace_id" {
  description = "The immutable workspace ID of the AI Foundry Hub."
  value       = azurerm_ai_foundry.hub.workspace_id
}

output "projects" {
  description = "Map of created AI Foundry Projects."
  value = {
    for k, v in azurerm_ai_foundry_project.project : k => {
      id         = v.id
      name       = v.name
      project_id = v.project_id
    }
  }
}

output "identity" {
  description = "The managed identity block of the AI Foundry Hub."
  value       = azurerm_ai_foundry.hub.identity
}

output "rbac_id" {
  description = "The principal ID of the AI Foundry Hub system-assigned identity for CAF role_mapping."
  value       = try(azurerm_ai_foundry.hub.identity[0].principal_id, null)
}
