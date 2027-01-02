output "id" {
  description = "The ID of the Azure Monitor Workspace."
  value       = azurerm_monitor_workspace.workspace.id
}

output "name" {
  description = "The name of the Azure Monitor Workspace."
  value       = azurerm_monitor_workspace.workspace.name
}

output "query_endpoint" {
  description = "The query endpoint for the Azure Monitor Workspace."
  value       = azurerm_monitor_workspace.workspace.query_endpoint
}

output "default_data_collection_endpoint_id" {
  description = "The ID of the managed default Data Collection Endpoint created with the Azure Monitor Workspace."
  value       = azurerm_monitor_workspace.workspace.default_data_collection_endpoint_id
}

output "default_data_collection_rule_id" {
  description = "The ID of the managed default Data Collection Rule created with the Azure Monitor Workspace."
  value       = azurerm_monitor_workspace.workspace.default_data_collection_rule_id
}
