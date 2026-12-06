output "id" {
  description = "The ID of the Application Insights analytics item."
  value       = azurerm_application_insights_analytics_item.analytics_item.id
}

output "time_created" {
  description = "The time at which the analytics item was created."
  value       = azurerm_application_insights_analytics_item.analytics_item.time_created
}

output "time_modified" {
  description = "The time at which the analytics item was last modified."
  value       = azurerm_application_insights_analytics_item.analytics_item.time_modified
}

output "version" {
  description = "The version of the analytics item."
  value       = azurerm_application_insights_analytics_item.analytics_item.version
}
