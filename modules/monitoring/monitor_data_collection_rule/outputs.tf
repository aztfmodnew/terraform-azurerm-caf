output "id" {
  description = "The ID of the Data Collection Rule."
  value       = azurerm_monitor_data_collection_rule.dcr.id
}

output "name" {
  description = "The name of the Data Collection Rule."
  value       = azurerm_monitor_data_collection_rule.dcr.name
}

output "immutable_id" {
  description = "The immutable ID of the Data Collection Rule."
  value       = azurerm_monitor_data_collection_rule.dcr.immutable_id
}

output "logs_ingestion_endpoint" {
  description = "The endpoint used for ingesting logs."
  value       = azurerm_monitor_data_collection_rule.dcr.logs_ingestion_endpoint
}

output "metrics_ingestion_endpoint" {
  description = "The endpoint used for ingesting metrics."
  value       = azurerm_monitor_data_collection_rule.dcr.metrics_ingestion_endpoint
}
