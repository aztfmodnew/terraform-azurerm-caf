output "id" {
  description = "The ID of the Container App Job."
  value       = azurerm_container_app_job.job.id
}

output "name" {
  description = "The name of the Container App Job."
  value       = azurerm_container_app_job.job.name
}

output "outbound_ip_addresses" {
  description = "The outbound IP addresses of the Container App Job."
  value       = azurerm_container_app_job.job.outbound_ip_addresses
}

output "event_stream_endpoint" {
  description = "The endpoint for the Container App Job event stream."
  value       = azurerm_container_app_job.job.event_stream_endpoint
}

output "identity" {
  description = "The managed identity block of the Container App Job."
  value       = azurerm_container_app_job.job.identity
}
