output "id" {
  description = "The ID of the Event Grid Namespace."
  value       = azurerm_eventgrid_namespace.namespace.id
}

output "name" {
  description = "The name of the Event Grid Namespace."
  value       = azurerm_eventgrid_namespace.namespace.name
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
