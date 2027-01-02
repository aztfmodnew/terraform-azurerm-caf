output "id" {
  description = "The ID of the Data Collection Endpoint."
  value       = azurerm_monitor_data_collection_endpoint.dce.id
}

output "name" {
  description = "The name of the Data Collection Endpoint."
  value       = azurerm_monitor_data_collection_endpoint.dce.name
}

output "immutable_id" {
  description = "The immutable ID of the Data Collection Endpoint."
  value       = azurerm_monitor_data_collection_endpoint.dce.immutable_id
}

output "configuration_access_endpoint" {
  description = "The endpoint used for accessing configuration."
  value       = azurerm_monitor_data_collection_endpoint.dce.configuration_access_endpoint
}

output "logs_ingestion_endpoint" {
  description = "The endpoint used for ingesting logs."
  value       = azurerm_monitor_data_collection_endpoint.dce.logs_ingestion_endpoint
}

output "metrics_ingestion_endpoint" {
  description = "The endpoint used for ingesting metrics."
  value       = azurerm_monitor_data_collection_endpoint.dce.metrics_ingestion_endpoint
}
