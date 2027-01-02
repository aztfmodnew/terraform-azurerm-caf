output "id" {
  description = "The ID of the Event Grid Namespace."
  value       = azurerm_eventgrid_namespace.namespace.id
}

output "name" {
  description = "The name of the Event Grid Namespace."
  value       = azurerm_eventgrid_namespace.namespace.name
}

output "identity" {
  description = "The managed identity block of the Event Grid Namespace."
  value       = azurerm_eventgrid_namespace.namespace.identity
}

output "rbac_id" {
  description = "The principal ID of the Event Grid Namespace system-assigned identity for CAF role_mapping."
  value       = try(azurerm_eventgrid_namespace.namespace.identity[0].principal_id, null)
}

output "topics" {
  description = "Map of created Event Grid Namespace Topics."
  value = {
    for k, v in azurerm_eventgrid_namespace_topic.topic : k => {
      id   = v.id
      name = v.name
    }
  }
}
