output "id" {
  description = "The ID of the Application Insights API key."
  value       = azurerm_application_insights_api_key.api_key.id
}

output "api_key" {
  description = "The generated API key value. It is also stored in the Terraform state."
  value       = azurerm_application_insights_api_key.api_key.api_key
  sensitive   = true
}
